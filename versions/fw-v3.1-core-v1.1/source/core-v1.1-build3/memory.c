/* Freestanding helpers emitted by GCC for structure assignment. */
#include <stddef.h>
__attribute__((used,externally_visible)) void *memcpy(void *destination,const void *source,size_t count) {
    unsigned char *d=destination;const unsigned char *s=source;
    while(count--)*d++=*s++;
    return destination;
}

void *memset(void *dst,int value,size_t n){
    unsigned char *p=dst;
    while(n--)*p++=value;
    return dst;
}
