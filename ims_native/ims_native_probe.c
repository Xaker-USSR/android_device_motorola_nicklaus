/* Minimal native IMS bring-up probe.
 * dlopens the vendored Android 7 MTK IMS libraries in dependency order and logs
 * failures. libmal.so has an INIT_ARRAY constructor, so dlopen alone may start
 * the MAL/IMS machinery; we keep the process alive so the linker state stays
 * valid. This is an experiment only - no Java/AIDL IMS service is involved. */
#define LOG_TAG "ims_native_probe"

#include <dlfcn.h>
#include <log/log.h>
#include <unistd.h>

int main(void) {
    static const char *const libs[] = {
        "libskia.so",
        "libmdfx.so",
        "libsink.so",
        "libsource.so",
        "libvcodec_cap.so",
        "libcomutils.so",
        "libblisrc.so",
        "libamrvt.so",
        "libvt_custom.so",
        "libvt_avsync.so",
        "libimsma_socketwrapper.so",
        "libimsma_rtp.so",
        "libmal.so",
        "libmal_imsmngr.so",
        "libimsma.so",
        "libmtk_vt_service.so",
        "volte_imsm.so",
        NULL,
    };

    ALOGI("native IMS probe starting");
    void *shim = dlopen("libaosp_ims_shim.so", RTLD_NOW | RTLD_GLOBAL);
    ALOGI("dlopen shim = %p err=%s", shim, shim ? "" : dlerror());

    for (int i = 0; libs[i] != NULL; i++) {
        void *handle = dlopen(libs[i], RTLD_NOW | RTLD_GLOBAL);
        if (handle == NULL) {
            ALOGE("dlopen %s FAILED: %s", libs[i], dlerror());
        } else {
            ALOGI("dlopen %s OK", libs[i]);
        }
    }
    ALOGI("native IMS probe dlopen pass done");
    /* NOTE: calling mal_dm_init() with no arguments crashes inside libmal
     * (it expects a context/struct pointer), so we do NOT call it directly.
     * The libmal constructor already starts MFIA; any further IMS PDN setup
     * appears to need the Java IMS service. Keep this probe alive only. */
    for (;;) {
        sleep(60);
    }
    return 0;
}
