/*
 * A7 (Android 7.1) compatibility shims for the MediaTek camera blobs.
 *
 * The MTK HAL and its helpers (libcam_utils, libcam.client, ...) were built
 * against the Android 7.1 libui/libcamera_client ABI:
 *   - they allocate android::GraphicBuffer objects using the A7 object size,
 *     so constructing an A11 GraphicBuffer in that memory corrupts the heap;
 *   - they use the 2-argument GraphicBuffer::lock (provided by libaosp_compat);
 *   - CameraParameters::KEY_SNAPSHOT_PICTURE_FLIP no longer exists in A11.
 *
 * Here the A7 constructor variants only fill the fields of the ABI-stable
 * ANativeWindowBuffer base (width/height/stride/format/usage/handle) and leave
 * the rest of the A7 object layout alone. Refcounting through the base
 * common.incRef/decRef callbacks is made a no-op (buffers leak instead of
 * being freed through the A11 destructor, which would read past the A7
 * object). Good enough to get the legacy HAL working.
 */

#include <stdint.h>
#include <string.h>

#include <string>

#include <cutils/native_handle.h>
#include <log/log.h>
#include <nativebase/nativebase.h>
#include <ui/GraphicBufferAllocator.h>
#include <ui/GraphicBufferMapper.h>
#include <ui/PixelFormat.h>
#include <ui/Rect.h>

using android::GraphicBufferAllocator;
using android::GraphicBufferMapper;
using android::Rect;
using android::status_t;

namespace {

constexpr uint32_t kA7NativeWindowBufferSize = 64;

void noop_incRef(android_native_base_t*) {}
void noop_decRef(android_native_base_t*) {}

void init_base(void* self, uint32_t inWidth, uint32_t inHeight, int inFormat,
               uint32_t inUsage, uint32_t inStride, const native_handle_t* inHandle) {
    ANativeWindowBuffer* buffer = reinterpret_cast<ANativeWindowBuffer*>(self);

    buffer->common.magic = ANDROID_NATIVE_BUFFER_MAGIC;
    buffer->common.version = kA7NativeWindowBufferSize;
    memset(buffer->common.reserved, 0, sizeof(buffer->common.reserved));
    buffer->common.incRef = noop_incRef;
    buffer->common.decRef = noop_decRef;

    buffer->width = inWidth;
    buffer->height = inHeight;
    buffer->stride = inStride;
    buffer->format = inFormat;
    buffer->usage_deprecated = inUsage;
    buffer->layerCount = 1;
    buffer->reserved[0] = nullptr;
    buffer->handle = inHandle;
    /* NOTE: deliberately do not touch the A11-only tail (uint64 usage,
     * reserved_proc) - the object is only kA7NativeWindowBufferSize bytes. */
}

}  // namespace

extern "C" {

/* A7: GraphicBuffer(uint32_t w, uint32_t h, int fmt, uint32_t usage,
 *                   uint32_t stride, native_handle_t* handle, bool keep) */
void shim_gb_ctor_handle(void* self, uint32_t inWidth, uint32_t inHeight, int inFormat,
                         uint32_t inUsage, uint32_t inStride, native_handle_t* inHandle,
                         bool keepOwnership)
        __asm__("_ZN7android13GraphicBufferC1EjjijjP13native_handleb");

void shim_gb_ctor_handle(void* self, uint32_t inWidth, uint32_t inHeight, int inFormat,
                         uint32_t inUsage, uint32_t inStride, native_handle_t* inHandle,
                         bool keepOwnership) {
    (void)keepOwnership;
    init_base(self, inWidth, inHeight, inFormat, inUsage, inStride, inHandle);
}

/* A7: GraphicBuffer(uint32_t w, uint32_t h, int fmt, uint32_t usage,
 *                   std::string requestorName) */
void shim_gb_ctor_alloc(void* self, uint32_t inWidth, uint32_t inHeight, int inFormat,
                        uint32_t inUsage, std::string requestorName)
        __asm__("_ZN7android13GraphicBufferC1EjjijNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEE");

void shim_gb_ctor_alloc(void* self, uint32_t inWidth, uint32_t inHeight, int inFormat,
                        uint32_t inUsage, std::string requestorName) {
    buffer_handle_t handle = nullptr;
    uint32_t stride = 0;
    status_t err = GraphicBufferAllocator::get().allocate(
            inWidth, inHeight, static_cast<android::PixelFormat>(inFormat), 1, inUsage, &handle,
            &stride, requestorName);
    if (err != 0) {
        ALOGE("shim_camera: allocate(%ux%u fmt=%d usage=0x%x) failed: %d", inWidth, inHeight,
              inFormat, inUsage, err);
        handle = nullptr;
        stride = inWidth;
    }
    init_base(self, inWidth, inHeight, inFormat, inUsage, stride, handle);
}

/* A7 GraphicBuffer::unlock() resolves to the A11 libui implementation, which
 * reads A11-only members past the end of the A7 object. Provide the A7 body. */
status_t shim_gb_unlock(void* self) __asm__("_ZN7android13GraphicBuffer6unlockEv");

status_t shim_gb_unlock(void* self) {
    ANativeWindowBuffer* buffer = reinterpret_cast<ANativeWindowBuffer*>(self);
    return GraphicBufferMapper::get().unlock(buffer->handle);
}

/* Removed from A11 CameraParameters. */
extern const char shim_key_snapshot_picture_flip[]
        __asm__("_ZN7android16CameraParameters25KEY_SNAPSHOT_PICTURE_FLIPE") =
                "snapshot-picture-flip";

}  // extern "C"
