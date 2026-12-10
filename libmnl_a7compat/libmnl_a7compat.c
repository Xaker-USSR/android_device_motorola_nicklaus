/*
 * A7 (Android 7) libmnl.so calls pthread_mutex_destroy twice on the same
 * mutex during its GNSS session teardown. A7 bionic tolerated this; Android 11
 * bionic FORTIFY-aborts the whole process ("pthread_mutex_destroy called on a
 * destroyed mutex"), which kills mnld on every GNSS stop. Treat an already
 * destroyed mutex (state 0xffff) as a successful destroy.
 */
#include <dlfcn.h>
#include <pthread.h>
#include <stdint.h>

typedef int (*pthread_mutex_destroy_fn)(pthread_mutex_t*);

static pthread_mutex_destroy_fn real_pthread_mutex_destroy;

int pthread_mutex_destroy(pthread_mutex_t* mutex) {
    pthread_mutex_destroy_fn fn =
            __atomic_load_n(&real_pthread_mutex_destroy, __ATOMIC_ACQUIRE);
    if (fn == NULL) {
        fn = (pthread_mutex_destroy_fn)dlsym(RTLD_NEXT, "pthread_mutex_destroy");
        if (fn == NULL) {
            return 0;
        }
        __atomic_store_n(&real_pthread_mutex_destroy, fn, __ATOMIC_RELEASE);
    }
    uint16_t state;
    __builtin_memcpy(&state, mutex, sizeof(state));
    if (state == 0xffff) {
        return 0;
    }
    return fn(mutex);
}
