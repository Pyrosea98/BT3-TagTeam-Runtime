/* Round 177: the graphics card's own memory in MB, 0 when it cannot be told. SDL's GPU interface does not say it; on
   Windows the display adapters' registry keys do (the largest is taken: a laptop's second chip shares the system's). */
#ifdef _WIN32
#include <windows.h>
#include <stdio.h>
int GsVram_Mb(void) {
    static int mb = -1;
    int i;
    if (mb >= 0) return mb;
    mb = 0;
    for (i = 0; i < 16; i++) {
        char key[128];
        HKEY h;
        unsigned long long v = 0;
        DWORD n = sizeof(v), type = 0;
        snprintf(key, sizeof(key), "SYSTEM\\CurrentControlSet\\Control\\Class\\{4d36e968-e325-11ce-bfc1-08002be10318}\\%04d", i);
        if (RegOpenKeyExA(HKEY_LOCAL_MACHINE, key, 0, KEY_READ, &h) != ERROR_SUCCESS) continue;
        if (RegQueryValueExA(h, "HardwareInformation.qwMemorySize", NULL, &type, (BYTE *)&v, &n) == ERROR_SUCCESS && (int)(v >> 20) > mb) mb = (int)(v >> 20);
        RegCloseKey(h);
    }
    return mb;
}
#else
int GsVram_Mb(void) { return 0; }
#endif
