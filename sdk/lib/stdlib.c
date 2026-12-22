#include "stdlib.h"

#ifndef LOCAL
#include "string.h"

// --- Bump allocator ---
// Heap starts after BSS. Linker script provides _heap_start.
extern char _heap_start;
static char *heap_ptr = &_heap_start;

static size_t align4(size_t n) {
    return (n + 3) & ~3;
}

void *malloc(size_t size) {
    if (size == 0) return (void *)0;
    size = align4(size);
    void *p = heap_ptr;
    heap_ptr += size;
    return p;
}

void *calloc(size_t nmemb, size_t size) {
    size_t total = nmemb * size;
    void *p = malloc(total);
    if (p) memset(p, 0, total);
    return p;
}

void free(void *ptr) {
    (void)ptr;
}

int abs(int x) {
    return x < 0 ? -x : x;
}

void exit(int status) {
    (void)status;
    // Jump to address 0 with rd=0 to trigger halt condition (jalr x0, x0, 0)
    asm volatile("jr zero");
    __builtin_unreachable();
}

static void swap_bytes(char *a, char *b, size_t size) {
    for (size_t i = 0; i < size; i++) {
        char tmp = a[i];
        a[i] = b[i];
        b[i] = tmp;
    }
}

void qsort(void *base, size_t nmemb, size_t size, int (*compar)(const void *, const void *)) {
    char *arr = (char *)base;
    for (size_t gap = nmemb / 2; gap > 0; gap /= 2) {
        for (size_t i = gap; i < nmemb; i++) {
            for (size_t j = i; j >= gap; j -= gap) {
                char *a = arr + (j - gap) * size;
                char *b = arr + j * size;
                if (compar(a, b) <= 0) break;
                swap_bytes(a, b, size);
            }
        }
    }
}

void *bsearch(const void *key, const void *base, size_t nmemb, size_t size, int (*compar)(const void *, const void *)) {
    const char *arr = (const char *)base;
    size_t lo = 0, hi = nmemb;
    while (lo < hi) {
        size_t mid = lo + (hi - lo) / 2;
        const void *elem = arr + mid * size;
        int cmp = compar(key, elem);
        if (cmp == 0) return (void *)elem;
        if (cmp < 0) hi = mid;
        else lo = mid + 1;
    }
    return (void *)0;
}

#endif
