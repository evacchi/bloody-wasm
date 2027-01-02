// Runtime for the native backends: executable memory, entry and exit.
//
//   Blood ──bw_jit_run──▶ bw_jit_enter ──br──▶ native code ──exit──▶ back here
//
// Native code keeps return addresses in a shadow stack Blood owns, never on
// the hardware stack, so an exit loses nothing and a later run resumes it.
//
// arm64 pinned registers, loaded from the context by bw_jit_enter:
//   x19 frame   x20 memory   x21 memory end
//   x24 call depth left   x25 shadow stack top
//   x26 exit address   x27 context
// d8-d15 are saved too: SIMD code uses v8-v15 as scratch.
//
// x86-64 pins fewer; the rest stays in the context:
//   rbx frame   r12 memory   r14 shadow stack top   r15 context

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
       CTX_DEPTH = 5, CTX_SHADOW = 6, CTX_TABLE = 10, CTX_TABLE_LEN = 11, CTX_FUNCS = 12,
       CTX_HEAP = 13, CTX_TYPES = 14 };

#ifdef __APPLE__
#define SYM(x) "_" #x
#else
#define SYM(x) #x
#endif

// Architectures, as bw_jit_arch reports them; must match jit.ARCH_*.
enum { ARCH_NONE = 0, ARCH_ARM64 = 1, ARCH_X64 = 2 };

#if defined(__aarch64__)

// bw_jit_enter(at, ctx): loads the pinned registers and jumps to `at`.
// Native code exits by branching to x26 with the exit code in w0, after
// storing x19, x24, x25 and its resume address in the context.
// bw_jit_done is the return address under the outermost native frame.
__asm__(
    ".text\n"
    ".p2align 2\n"
    ".globl " SYM(bw_jit_enter) "\n"
    SYM(bw_jit_enter) ":\n"
    "    stp x29, x30, [sp, #-160]!\n"
    "    mov x29, sp\n"
    "    stp x19, x20, [sp, #16]\n"
    "    stp x21, x22, [sp, #32]\n"
    "    stp x23, x24, [sp, #48]\n"
    "    stp x25, x26, [sp, #64]\n"
    "    str x27, [sp, #80]\n"
    "    stp d8, d9, [sp, #96]\n"
    "    stp d10, d11, [sp, #112]\n"
    "    stp d12, d13, [sp, #128]\n"
    "    stp d14, d15, [sp, #144]\n"
    "    mov x27, x1\n"
    "    ldp x19, x20, [x27, #0]\n"
    "    ldr x21, [x27, #16]\n"
    "    ldr x24, [x27, #40]\n"
    "    ldr x25, [x27, #48]\n"
    "    add x21, x21, x20\n"
    "    adr x26, 1f\n"
    "    br x0\n"
    "1:\n"
    "    ldp x19, x20, [sp, #16]\n"
    "    ldp x21, x22, [sp, #32]\n"
    "    ldp x23, x24, [sp, #48]\n"
    "    ldp x25, x26, [sp, #64]\n"
    "    ldr x27, [sp, #80]\n"
    "    ldp d8, d9, [sp, #96]\n"
    "    ldp d10, d11, [sp, #112]\n"
    "    ldp d12, d13, [sp, #128]\n"
    "    ldp d14, d15, [sp, #144]\n"
    "    ldp x29, x30, [sp], #160\n"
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
uint32_t bw_jit_arch(void) { return ARCH_ARM64; }

#elif defined(__x86_64__)

// bw_jit_enter(at, ctx): saves the callee-saved registers, loads the pinned
// ones and calls `at`. Native code never touches the hardware stack, so it
// exits with `ret`, the exit code in eax, after storing rbx, r14 and its
// resume address (r10) in the context. bw_jit_done is the return address
// under the outermost native frame.
__asm__(
    ".text\n"
    ".p2align 4\n"
    ".globl " SYM(bw_jit_enter) "\n"
    SYM(bw_jit_enter) ":\n"
    "    push %rbp\n"
    "    push %rbx\n"
    "    push %r12\n"
    "    push %r13\n"
    "    push %r14\n"
    "    push %r15\n"
    "    mov %rsi, %r15\n"
    "    mov 0(%r15), %rbx\n"
    "    mov 8(%r15), %r12\n"
    "    mov 48(%r15), %r14\n"
    "    call *%rdi\n"
    "    pop %r15\n"
    "    pop %r14\n"
    "    pop %r13\n"
    "    pop %r12\n"
    "    pop %rbx\n"
    "    pop %rbp\n"
    "    ret\n"
    ".p2align 4\n"
    ".globl " SYM(bw_jit_done) "\n"
    SYM(bw_jit_done) ":\n"
    "    mov %rbx, 0(%r15)\n"
    "    mov %r14, 48(%r15)\n"
    "    xor %eax, %eax\n"
    "    ret\n");

uint32_t bw_jit_enter(uint64_t at, uint64_t *ctx);
void bw_jit_done(void);

uint32_t bw_jit_supported(void) { return 1; }
uint32_t bw_jit_arch(void) { return ARCH_X64; }

#else

static uint32_t bw_jit_enter(uint64_t at, uint64_t *ctx) { return 1; }
static void bw_jit_done(void) {}

uint32_t bw_jit_supported(void) { return 0; }
uint32_t bw_jit_arch(void) { return ARCH_NONE; }

#endif

// Copies `n` bytes of code into fresh executable memory; returns its
// address, or 0.
uint64_t bw_jit_install_bytes(const uint8_t *words, size_t size) {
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

uint64_t bw_jit_install(const uint32_t *words, size_t n) {
    return bw_jit_install_bytes((const uint8_t *)words, n * sizeof(uint32_t));
}

// The op index a call site stores in the 4 bytes before its return address.
uint32_t bw_jit_call_at(uint64_t ret) {
    uint32_t pc;
    memcpy(&pc, (const uint8_t *)ret - sizeof(pc), sizeof(pc));
    return pc;
}

// Points the context at the object heap and its types.
void bw_jit_set_heap(uint8_t *heap, const uint64_t *types, uint64_t *ctx) {
    ctx[CTX_HEAP] = (uint64_t)heap;
    ctx[CTX_TYPES] = (uint64_t)types;
}

// Runs native code from `at` and converts the context's frame and shadow
// stack top between indices (Blood's view) and addresses (native code's).
uint32_t bw_jit_run(uint64_t at, uint32_t start, uint64_t *slots, size_t n_slots,
                    uint8_t *mem, size_t mem_len, uint64_t *globals,
                    uint64_t *shadow, size_t n_shadow, const uint64_t *table,
                    size_t n_table, const uint64_t *funcs, uint64_t *ctx) {
    ctx[CTX_FRAME] = (uint64_t)(slots + ctx[CTX_FRAME]);
    ctx[CTX_MEM] = (uint64_t)mem;
    ctx[CTX_MEM_LEN] = mem_len;
    ctx[CTX_GLOBALS] = (uint64_t)globals;
    ctx[CTX_LIMIT] = (uint64_t)(slots + n_slots);
    ctx[CTX_SHADOW] = (uint64_t)(shadow + ctx[CTX_SHADOW]);
    ctx[CTX_TABLE] = (uint64_t)table;
    ctx[CTX_TABLE_LEN] = n_table;
    ctx[CTX_FUNCS] = (uint64_t)funcs;
    if (start) {
        *(uint64_t *)ctx[CTX_SHADOW] = (uint64_t)&bw_jit_done;
        ctx[CTX_SHADOW] += sizeof(uint64_t);
    }

    uint32_t code = bw_jit_enter(at, ctx);

    ctx[CTX_FRAME] = (ctx[CTX_FRAME] - (uint64_t)slots) / sizeof(uint64_t);
    ctx[CTX_SHADOW] = (ctx[CTX_SHADOW] - (uint64_t)shadow) / sizeof(uint64_t);
    return code;
}
