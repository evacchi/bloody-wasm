// Runtime for the arm64 backend: executable memory, entry and exit.
//
//   Blood ──bw_jit_run──▶ bw_jit_enter ──br──▶ native code ──exit──▶ back here
//
// Native code keeps return addresses in a shadow stack Blood owns, never on
// the hardware stack, so an exit loses nothing and a later run resumes it.
//
// Pinned registers, loaded from the context by bw_jit_enter:
//   x19 frame   x20 memory   x21 memory length   x22 globals
//   x23 slot limit   x24 call depth left   x25 shadow stack top
//   x26 exit address   x27 context

#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include <sys/mman.h>

#ifdef __APPLE__
#include <libkern/OSCacheControl.h>
#include <pthread.h>
#endif

// Context layout, in u64s; must match wasm.JIT_CTX_*.
enum { CTX_FRAME = 0, CTX_MEM = 1, CTX_MEM_LEN = 2, CTX_GLOBALS = 3, CTX_LIMIT = 4,
       CTX_DEPTH = 5, CTX_SHADOW = 6 };

#if defined(__aarch64__)

#ifdef __APPLE__
#define SYM(x) "_" #x
#else
#define SYM(x) #x
#endif

// bw_jit_enter(at, ctx): loads the pinned registers and jumps to `at`.
// Native code exits by branching to x26 with the exit code in w0, after
// storing x19, x24, x25 and its resume address in the context.
// bw_jit_done is the return address under the outermost native frame.
__asm__(
    ".text\n"
    ".p2align 2\n"
    ".globl " SYM(bw_jit_enter) "\n"
    SYM(bw_jit_enter) ":\n"
    "    stp x29, x30, [sp, #-96]!\n"
    "    mov x29, sp\n"
    "    stp x19, x20, [sp, #16]\n"
    "    stp x21, x22, [sp, #32]\n"
    "    stp x23, x24, [sp, #48]\n"
    "    stp x25, x26, [sp, #64]\n"
    "    str x27, [sp, #80]\n"
    "    mov x27, x1\n"
    "    ldp x19, x20, [x27, #0]\n"
    "    ldp x21, x22, [x27, #16]\n"
    "    ldp x23, x24, [x27, #32]\n"
    "    ldr x25, [x27, #48]\n"
    "    adr x26, 1f\n"
    "    br x0\n"
    "1:\n"
    "    ldp x19, x20, [sp, #16]\n"
    "    ldp x21, x22, [sp, #32]\n"
    "    ldp x23, x24, [sp, #48]\n"
    "    ldp x25, x26, [sp, #64]\n"
    "    ldr x27, [sp, #80]\n"
    "    ldp x29, x30, [sp], #96\n"
    "    ret\n"
    ".p2align 2\n"
    ".globl " SYM(bw_jit_done) "\n"
    SYM(bw_jit_done) ":\n"
    "    str x19, [x27, #0]\n"
    "    str x24, [x27, #40]\n"
    "    str x25, [x27, #48]\n"
    "    mov w0, #0\n"
    "    br x26\n");

uint32_t bw_jit_enter(uint64_t at, uint64_t *ctx);
void bw_jit_done(void);

uint32_t bw_jit_supported(void) { return 1; }

#else

static uint32_t bw_jit_enter(uint64_t at, uint64_t *ctx) { return 1; }
static void bw_jit_done(void) {}

uint32_t bw_jit_supported(void) { return 0; }

#endif

// Copies `words` into fresh executable memory; returns its address, or 0.
uint64_t bw_jit_install(const uint32_t *words, size_t n) {
    size_t size = n * sizeof(uint32_t);
    int flags = MAP_PRIVATE | MAP_ANON;
#ifdef __APPLE__
    flags |= MAP_JIT;
#endif
    void *p = mmap(0, size, PROT_READ | PROT_WRITE | PROT_EXEC, flags, -1, 0);
    if (p == MAP_FAILED) {
        return 0;
    }
#ifdef __APPLE__
    pthread_jit_write_protect_np(0);
    memcpy(p, words, size);
    pthread_jit_write_protect_np(1);
    sys_icache_invalidate(p, size);
#else
    memcpy(p, words, size);
    __builtin___clear_cache((char *)p, (char *)p + size);
#endif
    return (uint64_t)p;
}

// Runs native code from `at` and converts the context's frame and shadow
// stack top between indices (Blood's view) and addresses (native code's).
uint32_t bw_jit_run(uint64_t at, uint32_t start, uint64_t *slots, size_t n_slots,
                    uint8_t *mem, size_t mem_len, uint64_t *globals,
                    uint64_t *shadow, size_t n_shadow, uint64_t *ctx) {
    ctx[CTX_FRAME] = (uint64_t)(slots + ctx[CTX_FRAME]);
    ctx[CTX_MEM] = (uint64_t)mem;
    ctx[CTX_MEM_LEN] = mem_len;
    ctx[CTX_GLOBALS] = (uint64_t)globals;
    ctx[CTX_LIMIT] = (uint64_t)(slots + n_slots);
    ctx[CTX_SHADOW] = (uint64_t)(shadow + ctx[CTX_SHADOW]);
    if (start) {
        *(uint64_t *)ctx[CTX_SHADOW] = (uint64_t)&bw_jit_done;
        ctx[CTX_SHADOW] += sizeof(uint64_t);
    }

    uint32_t code = bw_jit_enter(at, ctx);

    ctx[CTX_FRAME] = (ctx[CTX_FRAME] - (uint64_t)slots) / sizeof(uint64_t);
    ctx[CTX_SHADOW] = (ctx[CTX_SHADOW] - (uint64_t)shadow) / sizeof(uint64_t);
    return code;
}
