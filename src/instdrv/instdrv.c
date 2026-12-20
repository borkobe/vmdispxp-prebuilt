#include <windows.h>
#include <newdev.h>
#include <stdio.h>
int main(int argc, char **argv) {
    BOOL reboot = FALSE;
    const char *hwid = "PCI\\VEN_1234&DEV_1111";
    const char *inf = (argc > 1) ? argv[1] : "D:\\DRV\\fvm3dx.inf";
    DWORD flags = INSTALLFLAG_FORCE;
    BOOL ok = UpdateDriverForPlugAndPlayDevicesA(NULL, hwid, inf, flags, &reboot);
    printf("UpdateDriver ok=%d err=0x%lx reboot=%d\n", (int)ok, (unsigned long)GetLastError(), (int)reboot);
    return ok ? 0 : 1;
}
