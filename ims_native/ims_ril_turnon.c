/* EXPERIMENT (exp-ims-volte): send MTK RIL_REQUEST_TURN_ON_IMS (0x819)
 * to the vendor IMS RIL socket /dev/socket/rild-ims, mimicking the A7
 * ImsRILAdapter.turnOnIms().  Unlike our earlier direct call through
 * funcs->onRequest(), librilmtk's socket server creates proper A7-style
 * RILRequest tokens, so IMS_RIL_onRequestComplete() can complete safely.
 *
 * Run as `user radio` (the socket server enforces peer credentials).
 */
#define LOG_TAG "ims_ril_turnon"

#include <arpa/inet.h>
#include <errno.h>
#include <log/log.h>
#include <stdio.h>
#include <string.h>
#include <sys/socket.h>
#include <sys/un.h>
#include <unistd.h>

static void put_int(unsigned char *p, int v) {
    uint32_t n = htonl((uint32_t)v);
    memcpy(p, &n, 4);
}

int main(void) {
    ALOGI("starting (uid=%d)", getuid());

    /* Give the modem/SIM time to register before turning IMS on. */
    sleep(20);

    for (int attempt = 1; attempt <= 3; attempt++) {
        int fd = socket(AF_UNIX, SOCK_STREAM, 0);
        if (fd < 0) { ALOGE("socket failed: %s", strerror(errno)); return 1; }
        struct sockaddr_un addr;
        memset(&addr, 0, sizeof(addr));
        addr.sun_family = AF_UNIX;
        strlcpy(addr.sun_path, "/dev/socket/rild-ims", sizeof(addr.sun_path));
        if (connect(fd, (struct sockaddr *)&addr, sizeof(addr)) < 0) {
            ALOGE("connect failed: %s", strerror(errno));
            close(fd);
            sleep(10);
            continue;
        }

        /* request(4) + serial(4) + two ints(8) = 16 bytes payload after length */
        unsigned char msg[20];
        put_int(msg + 0, 16);       /* length prefix */
        put_int(msg + 4, 0x819);    /* RIL_REQUEST_TURN_ON_IMS */
        put_int(msg + 8, 1000 + attempt); /* serial */
        put_int(msg + 12, 1);       /* on */
        put_int(msg + 16, 1);       /* phone/slot */
        ssize_t w = write(fd, msg, sizeof(msg));
        if (w != (ssize_t)sizeof(msg)) {
            ALOGE("write failed: %s", strerror(errno));
            close(fd);
            sleep(10);
            continue;
        }
        ALOGI("sent TURN_ON_IMS 0x819 attempt=%d", attempt);

        unsigned char rsp[64];
        ssize_t n = read(fd, rsp, sizeof(rsp));
        ALOGI("response %zd bytes", n);
        if (n >= 12) {
            uint32_t code, serial, err;
            memcpy(&code, rsp + 4, 4);
            memcpy(&serial, rsp + 8, 4);
            memcpy(&err, rsp + 12, 4);
            ALOGI("resp code=%u serial=%u err=%u",
                  ntohl(code), ntohl(serial), ntohl(err));
        }
        close(fd);
        sleep(10);
    }
    ALOGI("done");
    return 0;
}
