/* Stubs for Android 7 libmedia symbols referenced by the vendored MTK IMS
 * libraries but removed/renamed in Android 11. Only needed so dlopen succeeds;
 * the IMS native layer never calls the media paths in this bring-up probe. */
void _ZThn4_N7android11MediaSourceD0Ev(void) {}
void _ZN7android10DataSource23RegisterDefaultSniffersEv(void) {}
void *_ZN7android14FindAVCSPSInfoEPhjPNS_7SPSInfoE(void *p, unsigned int n, void *out) {
    (void)p; (void)n; (void)out;
    return 0;
}
void _ZN7android8HTTPBase23UnRegisterSocketUserTagEi(int fd) { (void)fd; }
void _ZThn4_N7android11MediaSourceD1Ev(void) {}
void _ZN7android16NuMediaExtractorC1Ev(void) {}
void _ZN7android8HTTPBase21RegisterSocketUserTagEijj(int fd, unsigned int a, unsigned int b) {
    (void)fd; (void)a; (void)b;
}
int _ZN7android5IsIDRERKNS_2spINS_7ABufferEEE(void *buf) { (void)buf; return 0; }
void _ZN7android16NuMediaExtractor11selectTrackEj(void *self, unsigned int idx) {
    (void)self; (void)idx;
}
void _ZN7android8MetaData8setInt32Eji(void *self, unsigned int tag, int value) {
    (void)self; (void)tag; (void)value;
}
