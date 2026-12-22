#ifndef STDLIB_H
#define STDLIB_H

#ifdef LOCAL
#include <stdlib.h>
#else

#include <stdint.h>
#include <stddef.h>

void *malloc(size_t size);
void *calloc(size_t nmemb, size_t size);
void free(void *ptr);
int abs(int x);
void exit(int status);

void qsort(void *base, size_t nmemb, size_t size, int (*compar)(const void *, const void *));
void *bsearch(const void *key, const void *base, size_t nmemb, size_t size, int (*compar)(const void *, const void *));

#endif
#endif
