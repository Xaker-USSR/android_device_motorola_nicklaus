#!/system/bin/sh
# The MTK A7 sensors HAL opens its alsps control attributes ("alsactive",
# "alsdelay", "alsbatch") as paths RELATIVE to the process cwd. The stock A7
# init supported the "chdir" service option; Android 11 init dropped it, so
# run the HAL from a wrapper that sets the working directory first.
cd /sys/class/misc/m_alsps_misc || exit 1
exec /vendor/bin/hw/android.hardware.sensors@1.0-service
