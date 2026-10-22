#include <stdio.h>
#include <dlfcn.h>
typedef void* (*create_t)(unsigned, unsigned, int);
int main(void) {
    const char* paths[] = {"/vendor/lib/libaudiocomponentengine.so","/system/lib/libaudiocomponentengine.so",0};
    void* h = 0;
    for (int i=0; paths[i]; i++) {
        dlerror();
        h = dlopen(paths[i], RTLD_NOW);
        printf("dlopen %s -> %p (%s)\n", paths[i], h, h? "ok" : dlerror());
        if (h) break;
    }
    if (!h) return 1;
    create_t c = (create_t)dlsym(h, "createMtkAudioBitConverter");
    printf("dlsym createMtkAudioBitConverter -> %p (%s)\n", (void*)c, c? "ok" : dlerror());
    if (!c) return 2;
    for (int f=0; f<8; f++) {
        void* o = c(44100, 2, f);
        printf("create(44100,2,%d) -> %p\n", f, o);
    }
    return 0;
}
