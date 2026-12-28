// Runtime for the arm64 backend: executable memory and the entry stub.
//
//   Blood ──bw_jit_call──▶ bw_jit_enter (C ABI) ──blr──▶ native function
//
// The stub saves callee-saved registers and loads the pinned ones the
// generated code expects:
//   x19 frame   x20 memory   x21 memory length   x22 globals
//   x23 slot limit   x24 call depth left

#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include <sys/mman.h>

#ifdef __APPLE__
#include <libkern/OSCacheControl.h>
#include <pthread.h>
#endif

#if defined(__aarch64__)

#ifdef __APPLE__
#define SYM(x) "_" #x
#else
#define SYM(x) #x
#endif

__asm__(
    ".text\n"
    ".p2align 2\n"
    ".globl " SYM(bw_jit_enter) "\n"
    SYM(bw_jit_enter) ":\n"
    "    stp x29, x30, [sp, #-64]!\n"
    "    mov x29, sp\n"
    "    stp x19, x20, [sp, #16]\n"
    "    stp x21, x22, [sp, #32]\n"
    "    stp x23, x24, [sp, #48]\n"
    "    mov x19, x1\n"
    "    mov x20, x2\n"
    "    mov x21, x3\n"
    "    mov x22, x4\n"
    "    mov x23, x5\n"
    "    mov x24, x6\n"
    "    blr x0\n"
    "    ldp x19, x20, [sp, #16]\n"
    "    ldp x21, x22, [sp, #32]\n"
    "    ldp x23, x24, [sp, #48]\n"
    "    ldp x29, x30, [sp], #64\n"
    "    ret\n");

uint32_t bw_jit_enter(uint64_t fn, uint64_t *frame, uint8_t *mem, uint64_t mem_len,
                      uint64_t *globals, uint64_t *limit, uint64_t depth);

uint32_t bw_jit_supported(void) { return 1; }

#else

static uint32_t bw_jit_enter(uint64_t fn, uint64_t *frame, uint8_t *mem, uint64_t mem_len,
                             uint64_t *globals, uint64_t *limit, uint64_t depth) {
    return 1;
}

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

// Runs native function `fn` with its frame at `slots[fp]`.
uint32_t bw_jit_call(uint64_t fn, uint64_t *slots, size_t n_slots, uint64_t fp,
                     uint8_t *mem, size_t mem_len, uint64_t *globals, uint64_t depth) {
    return bw_jit_enter(fn, slots + fp, mem, mem_len, globals, slots + n_slots, depth);
}
