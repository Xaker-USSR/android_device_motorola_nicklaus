/*
 * Passthrough service for the AOSP Bluetooth Audio 2.0 implementation.
 * Bluedroid (bluetooth@1.0-service) is a client of
 * IBluetoothAudioProvidersFactory; without this process AudioPolicyManager
 * cannot make the A2DP sink available (APM error=1) and media stays on
 * the speaker.
 */
#define LOG_TAG "android.hardware.bluetooth.audio@2.0-service"

#include <android/hardware/bluetooth/audio/2.0/IBluetoothAudioProvidersFactory.h>
#include <hidl/LegacySupport.h>

using android::hardware::bluetooth::audio::V2_0::IBluetoothAudioProvidersFactory;
using android::hardware::defaultPassthroughServiceImplementation;

int main() {
    return defaultPassthroughServiceImplementation<IBluetoothAudioProvidersFactory>();
}
