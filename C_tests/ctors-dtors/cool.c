#include <stdio.h>

__attribute__((constructor)) int init(){
    fprintf(stderr, "%s(): This is the librarie's \"constructor\"\n", __func__);
    return 0;
}

int leather_jacket(){
    fprintf(stderr, "I have a cool leather jacket\n");
    return 0;
}
