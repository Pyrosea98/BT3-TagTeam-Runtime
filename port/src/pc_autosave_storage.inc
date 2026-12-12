/* Windows PC system-save storage. Console/replay libmc callers keep their ABI. */
#include <windows.h>
#include <SDL3/SDL_atomic.h>
#include <SDL3/SDL_timer.h>

#define PC_PROFILE_SIZE 0x4000
#define PC_PROFILE_NAME "BASLUS-21678DBZT3"

PORT_HOST static SDL_AtomicInt sPcSaveView, sPcSaveErrorTime;
PORT_HOST static int sExpectedProfile = -1;
PORT_HOST static unsigned char sPcProfileBytes[PC_PROFILE_SIZE];

void Port_PcSaveSetView(int state) {
    if (state == 3 || state == 4 || state == 6) SDL_SetAtomicInt(&sPcSaveErrorTime, (int)SDL_GetTicks());
    SDL_SetAtomicInt(&sPcSaveView, state);
}

int Port_PcSaveView(void) {
    int state = SDL_GetAtomicInt(&sPcSaveView);
    if ((state == 3 || state == 4 || state == 6) &&
        (Uint32)SDL_GetTicks() - (Uint32)SDL_GetAtomicInt(&sPcSaveErrorTime) >= (state == 6 ? 1680u : 8500u))
        return 0;
    return state;
}

static int pc_profile_dir(char path[MAX_PATH], int create) {
    const char *root = getenv("BT3_SAVES");
    if (!root || !*root) root = "saves";
    if (strlen(root) + sizeof("/card1/" PC_PROFILE_NAME "/" PC_PROFILE_NAME) > MAX_PATH)
        return 0;
    if (create) mkdir(root, 0755);
    snprintf(path, MAX_PATH, "%s/card1", root);
    if (create) mkdir(path, 0755);
    snprintf(path, MAX_PATH, "%s/card1/" PC_PROFILE_NAME, root);
    if (create && mkdir(path, 0755) != 0 &&
        (GetFileAttributesA(path) == INVALID_FILE_ATTRIBUTES ||
         !(GetFileAttributesA(path) & FILE_ATTRIBUTE_DIRECTORY)))
        return 0;
    return 1;
}

/* 1 = exact block, 0 = no profile, -1 = inaccessible or malformed. */
static int pc_profile_read(const char *path, unsigned char *out) {
    HANDLE file = CreateFileA(path, GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_DELETE,
                              NULL, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, NULL);
    if (file == INVALID_HANDLE_VALUE) {
        DWORD error = GetLastError();
        return error == ERROR_PATH_NOT_FOUND || error == ERROR_FILE_NOT_FOUND ? 0 : -1;
    }
    LARGE_INTEGER size;
    DWORD got = 0;
    int ok = GetFileSizeEx(file, &size) && size.QuadPart == PC_PROFILE_SIZE &&
             ReadFile(file, out, PC_PROFILE_SIZE, &got, NULL) && got == PC_PROFILE_SIZE;
    if (!CloseHandle(file)) ok = 0;
    return ok ? 1 : -1;
}

int Port_PcSaveRead(void *out) {
    char dir[MAX_PATH], path[MAX_PATH];
    if (!pc_profile_dir(dir, 0)) return -1;
    snprintf(path, sizeof(path), "%s/" PC_PROFILE_NAME, dir);
    sExpectedProfile = pc_profile_read(path, sPcProfileBytes);
    if (sExpectedProfile == 1) memcpy(out, sPcProfileBytes, PC_PROFILE_SIZE);
    return sExpectedProfile;
}

/* The old path stays readable until the whole new image has reached the filesystem.
 * A private candidate instance checks that another writer has not replaced its baseline. */
int Port_PcSaveCommit(const void *data) {
    char dir[MAX_PATH], path[MAX_PATH], transaction[MAX_PATH], lockPath[MAX_PATH];
    if (sExpectedProfile < 0 || !pc_profile_dir(dir, 1)) return 0;
    snprintf(path, sizeof(path), "%s/" PC_PROFILE_NAME, dir);
    snprintf(transaction, sizeof(transaction), "%s/pc-save.tmp", dir);
    snprintf(lockPath, sizeof(lockPath), "%s/pc-save.lock", dir);
    HANDLE lock = CreateFileA(lockPath, GENERIC_READ | GENERIC_WRITE, 0, NULL, OPEN_ALWAYS,
                              FILE_ATTRIBUTE_TEMPORARY | FILE_FLAG_DELETE_ON_CLOSE, NULL);
    if (lock == INVALID_HANDLE_VALUE) return 0;

    unsigned char current[PC_PROFILE_SIZE];
    int status = pc_profile_read(path, current);
    int expected = status == sExpectedProfile &&
                   (status == 0 || memcmp(current, sPcProfileBytes, sizeof(current)) == 0);
    int ok = 0;
    if (expected) {
        HANDLE file = CreateFileA(transaction, GENERIC_WRITE, 0, NULL, CREATE_ALWAYS,
                                  FILE_ATTRIBUTE_NORMAL, NULL);
        if (file != INVALID_HANDLE_VALUE) {
            DWORD wrote = 0;
            int complete = WriteFile(file, data, PC_PROFILE_SIZE, &wrote, NULL) &&
                           wrote == PC_PROFILE_SIZE && FlushFileBuffers(file);
            if (!CloseHandle(file)) complete = 0;
            if (complete) {
                DWORD flags = MOVEFILE_WRITE_THROUGH;
                if (status == 1) flags |= MOVEFILE_REPLACE_EXISTING;
                ok = MoveFileExA(transaction, path, flags) != 0;
            }
            if (!ok) DeleteFileA(transaction);
        }
    }
    CloseHandle(lock);
    if (ok) {
        memcpy(sPcProfileBytes, data, PC_PROFILE_SIZE);
        sExpectedProfile = 1;
    }
    return ok;
}



