/*
 * Crash report for the PC build: on a fatal signal, writes the signal and a backtrace (function names; the build
 * is linked without PIE and with its symbols) to the terminal and to bt3_crash.txt in the current directory, then
 * lets the default action happen. So a crash someone else hits can be diagnosed from one file.
 */
#ifdef _WIN32
/* Windows: the exception code, the faulting address and the return addresses on the stack. The program is linked
   at a fixed address (0x20000000), so the numbers can be looked up in bt3.exe.map of the same build. */
#include <windows.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h> /* round 115: atoi */
#include <signal.h>
extern const char *Port_DataSummary(void); /* plat_verify.c */

extern const char *volatile gPortStage; /* plat_mem.c: how far the start got */

/* The report is written with the system's own file calls and no C library (the crash may be inside it), from a
   VECTORED handler: those are called first, before the system checks the stack, so a crash on a stack the system
   does not like (the game runs on its own stack below 4 GB) is still reported. The handler only reports; what
   happens to the exception afterwards is unchanged. */
static HANDLE sCrashOut[2];
/* Round 115: during the auto battles a crash or a hang starts the game again (straight to the next fight, as the
   watchdog .bat does) and ends this copy at once (no system error window waiting all night). The report is kept in
   bt3_crash_history.txt. Four times in a row within 90 s of starting and it stops relaunching (something is broken). */
static DWORD sStartTick;
extern int Port_AutoBattleRelaunchArmed(void);
static void ab_keep_report(const char *why) {
    HANDLE in = CreateFileA("bt3_crash.txt", GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_WRITE, NULL, OPEN_EXISTING, 0, NULL);
    HANDLE out = CreateFileA("bt3_crash_history.txt", FILE_APPEND_DATA, FILE_SHARE_READ, NULL, OPEN_ALWAYS, FILE_ATTRIBUTE_NORMAL, NULL);
    char buf[4096], head[128]; DWORD n, w; SYSTEMTIME st;
    if (out == INVALID_HANDLE_VALUE) { if (in != INVALID_HANDLE_VALUE) CloseHandle(in); return; }
    GetLocalTime(&st);
    n = (DWORD)snprintf(head, sizeof(head), "\r\n===== %04d-%02d-%02d %02d:%02d:%02d auto battles: %s =====\r\n", st.wYear, st.wMonth, st.wDay, st.wHour, st.wMinute, st.wSecond, why);
    WriteFile(out, head, n, &w, NULL);
    if (in != INVALID_HANDLE_VALUE) { while (ReadFile(in, buf, sizeof(buf), &n, NULL) && n > 0) WriteFile(out, buf, n, &w, NULL); CloseHandle(in); }
    CloseHandle(out);
}
static void ab_relaunch(const char *why) {
    char quick[16], exe[MAX_PATH], dir[MAX_PATH]; int q = 0; STARTUPINFOA si; PROCESS_INFORMATION pi;
    if (!Port_AutoBattleRelaunchArmed()) return;
    if (GetEnvironmentVariableA("BT3_AB_QUICK", quick, sizeof(quick)) > 0) q = atoi(quick);
    q = ((DWORD)(GetTickCount() - sStartTick) < 90000u) ? q + 1 : 0;
    ab_keep_report(why);
    if (q >= 4) return; /* broken at start: leave it to the person */
    snprintf(quick, sizeof(quick), "%d", q);
    SetEnvironmentVariableA("BT3_AB_QUICK", quick);
    SetEnvironmentVariableA("BT3_AUTOBATTLE_RESUME", "1");
    if (!GetModuleFileNameA(NULL, exe, sizeof(exe)) || !GetCurrentDirectoryA(sizeof(dir), dir)) return;
    ZeroMemory(&si, sizeof(si)); si.cb = sizeof(si); ZeroMemory(&pi, sizeof(pi));
    if (CreateProcessA(exe, GetCommandLineA(), NULL, NULL, FALSE, 0, NULL, dir, &si, &pi)) {
        CloseHandle(pi.hThread); CloseHandle(pi.hProcess);
        TerminateProcess(GetCurrentProcess(), 3);
    }
}

static void crash_put(const char *s) {
    DWORD n = 0, done, k;
    while (s[n] != '\0') {
        n++;
    }
    for (k = 0; k < 2; k++) {
        if (sCrashOut[k] != NULL && sCrashOut[k] != INVALID_HANDLE_VALUE) {
            WriteFile(sCrashOut[k], s, n, &done, NULL);
        }
    }
}

static void crash_hex(unsigned long long v) {
    char b[20];
    int i;
    b[0] = '0'; b[1] = 'x';
    for (i = 0; i < 16; i++) {
        b[2 + i] = "0123456789ABCDEF"[(v >> (60 - i * 4)) & 15];
    }
    b[18] = '\0';
    crash_put(b);
}

/* " (in <module file> + offset)" for an address */
static void crash_where(void *addr) {
    HMODULE m = NULL;
    char name[MAX_PATH];
    if (GetModuleHandleExA(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS | GET_MODULE_HANDLE_EX_FLAG_UNCHANGED_REFCOUNT, (LPCSTR)addr, &m) && m != NULL &&
        GetModuleFileNameA(m, name, sizeof(name)) != 0) {
        crash_put(" (");
        crash_put(name);
        crash_put(" + ");
        crash_hex((unsigned long long)((char *)addr - (char *)m));
        crash_put(")");
    }
}

static LONG WINAPI on_crash(EXCEPTION_POINTERS *e) {
    static LONG once;
    DWORD code = e->ExceptionRecord->ExceptionCode;
    NT_TIB *tib = (NT_TIB *)NtCurrentTeb();
    void *frames[32];
    USHORT n, i;

    if ((code & 0xC0000000u) != 0xC0000000u || code == 0xE06D7363u) {
        return EXCEPTION_CONTINUE_SEARCH;
    }
    if (InterlockedExchange(&once, 1) != 0) {
        return EXCEPTION_CONTINUE_SEARCH;
    }
    sCrashOut[0] = GetStdHandle(STD_ERROR_HANDLE);
    sCrashOut[1] = CreateFileA("bt3_crash.txt", GENERIC_WRITE, FILE_SHARE_READ, NULL, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, NULL);
    crash_put("bt3: crashed: exception ");
    crash_hex(code);
    crash_put(" at ");
    crash_hex((unsigned long long)(uintptr_t)e->ExceptionRecord->ExceptionAddress);
    crash_where(e->ExceptionRecord->ExceptionAddress);
    if (code == EXCEPTION_ACCESS_VIOLATION && e->ExceptionRecord->NumberParameters >= 2) {
        crash_put(e->ExceptionRecord->ExceptionInformation[0] == 1 ? "\r\nwriting address " : e->ExceptionRecord->ExceptionInformation[0] == 8 ? "\r\nexecuting address " : "\r\nreading address ");
        crash_hex(e->ExceptionRecord->ExceptionInformation[1]);
    }
    crash_put("\r\nlast step reached: ");
    crash_put(gPortStage);
#ifdef __x86_64__
    crash_put("\r\nrsp "); crash_hex(e->ContextRecord->Rsp);
    crash_put(" rbp "); crash_hex(e->ContextRecord->Rbp);
    crash_put("\r\nrax "); crash_hex(e->ContextRecord->Rax);
    crash_put(" rbx "); crash_hex(e->ContextRecord->Rbx);
    crash_put(" rcx "); crash_hex(e->ContextRecord->Rcx);
    crash_put(" rdx "); crash_hex(e->ContextRecord->Rdx);
    crash_put("\r\nrsi "); crash_hex(e->ContextRecord->Rsi);
    crash_put(" rdi "); crash_hex(e->ContextRecord->Rdi);
    crash_put(" r8 "); crash_hex(e->ContextRecord->R8);
    crash_put(" r9 "); crash_hex(e->ContextRecord->R9);
#endif
    crash_put("\r\nthread stack as the system knows it: ");
    crash_hex((unsigned long long)(uintptr_t)tib->StackLimit);
    crash_put(" to ");
    crash_hex((unsigned long long)(uintptr_t)tib->StackBase);
    if (Port_DataSummary()[0] != '\0') { /* (plat_verify.c: not the original disc's data) */
        crash_put("\r\n");
        crash_put(Port_DataSummary());
    }
#if defined(__x86_64__)
    {char enabled[8];if(GetEnvironmentVariableA("BT3_CRASH_STACK",enabled,sizeof(enabled))>0){
        uint64_t words[128];SIZE_T got=0;uintptr_t sp=e->ContextRecord->Rsp,base=(uintptr_t)tib->StackBase;
        if(sp>=(uintptr_t)tib->StackLimit&&sp<base){SIZE_T n=base-sp;if(n>sizeof(words))n=sizeof(words);
            if(ReadProcessMemory(GetCurrentProcess(),(void*)sp,words,n,&got)){
                crash_put("\r\nnative stack candidates (bounded diagnostic, not an unwind):\r\n");
                for(SIZE_T q=0;q<got/8;q++)if(words[q]>=0x20000000ULL&&words[q]<0x21000000ULL){crash_hex(q*8);crash_put(" ");crash_hex(words[q]);crash_put("\r\n");}
            }
        }
    }}
#endif
    crash_put("\r\nbacktrace (innermost first; addresses in Tenkaichi3Decomp.exe are looked up in the build's map file):\r\n");
    n = RtlCaptureStackBackTrace(0, 32, frames, NULL);
    for (i = 0; i < n; i++) {
        crash_hex((unsigned long long)(uintptr_t)frames[i]);
        crash_where(frames[i]);
        crash_put("\r\n");
    }
    crash_put("bt3: the same report is in bt3_crash.txt\r\n");
    if (sCrashOut[1] != INVALID_HANDLE_VALUE) {
        CloseHandle(sCrashOut[1]);
    }
    ab_relaunch("crash"); /* round 115 */
    return EXCEPTION_CONTINUE_SEARCH;
}

static void on_sigabrt(int sig) {
    void *frames[32];
    USHORT n, i;
    (void)sig;
    sCrashOut[0] = GetStdHandle(STD_ERROR_HANDLE);
    sCrashOut[1] = CreateFileA("bt3_crash.txt", GENERIC_WRITE, FILE_SHARE_READ, NULL, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, NULL);
    crash_put("bt3: aborted (SIGABRT)\r\nlast step reached: ");
    crash_put(gPortStage);
    crash_put("\r\nbacktrace:\r\n");
    n = RtlCaptureStackBackTrace(0, 32, frames, NULL);
    for (i = 0; i < n; i++) {
        crash_hex((unsigned long long)(uintptr_t)frames[i]);
        crash_where(frames[i]);
        crash_put("\r\n");
    }
    if (sCrashOut[1] != INVALID_HANDLE_VALUE) {
        CloseHandle(sCrashOut[1]);
    }
}

/* Round 43: the hang watch. A fight hung once with no report (Appule vs Spice Boys vs Rasin: the log just stops).
   The game thread beats at every blank (Port_VBlank) and at every fight frame (Battle_Update); a thread of its
   own looks once a second. If the blanks stop for 15 s while a fight was running (a fight frame in the 5 s before
   they stopped), it suspends the game thread, writes where it stands (instruction pointer, the game's return
   addresses on its stack) to the terminal and to bt3_crash.txt, saves bt3_hang.dmp (dbghelp, when there is one)
   and lets the thread go on: one report a run, nothing closed. A pause or a menu keeps the blanks going. */
static volatile LONG sHangBeat, sHangFight;
static HANDLE sHangThread;
static DWORD hang_stack_words(HANDLE th, CONTEXT *ctx) {
    uint64_t words[512];
    SIZE_T got = 0, q;
    DWORD found = 0;
    (void)th;
#ifdef __x86_64__
    if (ReadProcessMemory(GetCurrentProcess(), (void *)(uintptr_t)ctx->Rsp, words, sizeof(words), &got)) {
        for (q = 0; q < got / 8 && found < 40; q++) {
            if (words[q] >= 0x20001000ULL && words[q] < 0x21000000ULL) {
                crash_hex(words[q]);
                crash_where((void *)(uintptr_t)words[q]);
                crash_put("\r\n");
                found++;
            }
        }
    }
#endif
    return found;
}
static void hang_report(void) {
    CONTEXT ctx;
    if (SuspendThread(sHangThread) == (DWORD)-1) return;
    ZeroMemory(&ctx, sizeof(ctx));
    ctx.ContextFlags = CONTEXT_FULL;
    sCrashOut[0] = GetStdHandle(STD_ERROR_HANDLE);
    sCrashOut[1] = CreateFileA("bt3_crash.txt", GENERIC_WRITE, FILE_SHARE_READ, NULL, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, NULL);
    crash_put("bt3: hung: the game thread made no progress for 15 s during a fight\r\nlast step reached: ");
    crash_put(gPortStage);
    if (GetThreadContext(sHangThread, &ctx)) {
#ifdef __x86_64__
        crash_put("\r\nstopped at "); crash_hex(ctx.Rip); crash_where((void *)(uintptr_t)ctx.Rip);
        crash_put("\r\nrsp "); crash_hex(ctx.Rsp);
#endif
        crash_put("\r\nreturn addresses on its stack (innermost first, look them up in the build's map file):\r\n");
        hang_stack_words(sHangThread, &ctx);
    }
    {
        typedef BOOL (WINAPI *MiniDumpFn)(HANDLE, DWORD, HANDLE, int, void *, void *, void *);
        HMODULE dbg = LoadLibraryA("dbghelp.dll");
        MiniDumpFn dump = dbg ? (MiniDumpFn)(void *)GetProcAddress(dbg, "MiniDumpWriteDump") : NULL;
        HANDLE f = dump ? CreateFileA("bt3_hang.dmp", GENERIC_WRITE, 0, NULL, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, NULL) : INVALID_HANDLE_VALUE;
        if (f != INVALID_HANDLE_VALUE) {
            crash_put(dump(GetCurrentProcess(), GetCurrentProcessId(), f, 0x0 /* MiniDumpNormal */, NULL, NULL, NULL) ? "memory dump: bt3_hang.dmp\r\n" : "memory dump: failed\r\n");
            CloseHandle(f);
        }
    }
    crash_put("bt3: the same report is in bt3_crash.txt (the game was left running)\r\n");
    if (sCrashOut[1] != INVALID_HANDLE_VALUE) CloseHandle(sCrashOut[1]);
    sCrashOut[1] = NULL;
    ResumeThread(sHangThread);
}
static DWORD WINAPI hang_watch(LPVOID unused) {
    LONG last = -1, lastFight = -1;
    int still = 0, sinceFight = 1000, said = 0;
    (void)unused;
    for (;;) {
        LONG b, f;
        Sleep(1000);
        b = sHangBeat; f = sHangFight;
        if (f != lastFight) { lastFight = f; sinceFight = 0; } else if (sinceFight < 1000) sinceFight++;
        if (b != last) { last = b; still = 0; continue; }
        still++;
        if (!said && still >= 15 && sinceFight <= still + 5) { said = 1; hang_report(); }
        if (still >= 90) ab_relaunch("hang (90 s frozen)"); /* round 115 */
    }
    return 0;
}
void Port_HangBeat(int fight) {
    if (fight) { InterlockedIncrement(&sHangFight); return; }
    InterlockedIncrement(&sHangBeat);
    if (sHangThread == NULL) {
        char off[8];
        if (GetEnvironmentVariableA("BT3_NO_HANG_WATCH", off, sizeof(off)) > 0) { sHangThread = INVALID_HANDLE_VALUE; return; }
        if (!DuplicateHandle(GetCurrentProcess(), GetCurrentThread(), GetCurrentProcess(), &sHangThread, 0, FALSE, DUPLICATE_SAME_ACCESS)) { sHangThread = INVALID_HANDLE_VALUE; return; }
        { HANDLE t = CreateThread(NULL, 64 * 1024, hang_watch, NULL, 0, NULL); if (t) CloseHandle(t); }
    }
}

/* Round 143: the launcher writes data/game.log for good (90 MB logged). At the start, over 64 MB, it is copied to
   game.log.old and begun again: the launcher holds the file open, so it cannot be renamed. */
static void trim_game_log(void) {
    HANDLE e = GetStdHandle(STD_ERROR_HANDLE), h;
    BY_HANDLE_FILE_INFORMATION a, b;
    int same;
    if (e == NULL || e == INVALID_HANDLE_VALUE || GetFileType(e) != FILE_TYPE_DISK || !GetFileInformationByHandle(e, &a)) return;
    if (!a.nFileSizeHigh && a.nFileSizeLow <= 64u * 1024u * 1024u) return;
    h = CreateFileA("data/game.log", 0, FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE, NULL, OPEN_EXISTING, 0, NULL);
    if (h == INVALID_HANDLE_VALUE) return;
    same = GetFileInformationByHandle(h, &b) && a.dwVolumeSerialNumber == b.dwVolumeSerialNumber && a.nFileIndexHigh == b.nFileIndexHigh && a.nFileIndexLow == b.nFileIndexLow;
    CloseHandle(h);
    if (!same || !CopyFileA("data/game.log", "data/game.log.old", FALSE)) return;
    SetFilePointer(e, 0, NULL, FILE_BEGIN);
    SetEndOfFile(e);
}

/* (priority 101: before the other start-up code of the port, which reads the game data and reserves memory) */
__attribute__((constructor(101))) static void crash_init(void) {
    ULONG sg = 16384;
    SetThreadStackGuarantee(&sg);
    /* The program is a window program (no console window of its own). Started from a terminal, its messages go
       to that terminal; started by the setup with a pipe, the pipe is kept. */
    if (GetStdHandle(STD_OUTPUT_HANDLE) == NULL && AttachConsole(ATTACH_PARENT_PROCESS)) {
        freopen("CONOUT$", "w", stdout);
        freopen("CONOUT$", "w", stderr);
    }
    /* Round 126: the copy started again by the auto battles inherits no output, so all it printed was lost. Its messages
       go on in data/game.log (over 64 MB, the old one is kept as game.log.old). A launcher's own redirection stays. */
    {char r[4]; HANDLE e = GetStdHandle(STD_ERROR_HANDLE);
     if (GetEnvironmentVariableA("BT3_AUTOBATTLE_RESUME", r, sizeof(r)) > 0 && (e == NULL || e == INVALID_HANDLE_VALUE || GetFileType(e) == FILE_TYPE_UNKNOWN)) {
        WIN32_FILE_ATTRIBUTE_DATA a; HANDLE h;
        if (GetFileAttributesExA("data/game.log", GetFileExInfoStandard, &a) && (a.nFileSizeHigh || a.nFileSizeLow > 64u * 1024u * 1024u))
            MoveFileExA("data/game.log", "data/game.log.old", MOVEFILE_REPLACE_EXISTING);
        if (freopen("data/game.log", "a", stderr) != NULL) {
            h = CreateFileA("data/game.log", FILE_APPEND_DATA, FILE_SHARE_READ | FILE_SHARE_WRITE, NULL, OPEN_ALWAYS, FILE_ATTRIBUTE_NORMAL, NULL);
            if (h != INVALID_HANDLE_VALUE) SetStdHandle(STD_ERROR_HANDLE, h); /* the crash report writes here too */
            fprintf(stderr, "bt3: auto battles: the game started again by itself\n");
        }
     }}
    trim_game_log();
    /* nothing held back in a buffer: what was printed before a crash is in the log */
    setvbuf(stdout, NULL, _IONBF, 0);
    setvbuf(stderr, NULL, _IONBF, 0);
    signal(SIGABRT, on_sigabrt);
    AddVectoredExceptionHandler(1, on_crash);
    sStartTick = GetTickCount();
    {char r[4];if(GetEnvironmentVariableA("BT3_AUTOBATTLE_RESUME",r,sizeof(r))>0)SetErrorMode(SEM_FAILCRITICALERRORS|SEM_NOGPFAULTERRORBOX);} /* round 115: no error window between auto battles */
}
#else
#include <execinfo.h>
#include <fcntl.h>
#include <signal.h>
#include <string.h>
#include <unistd.h>

extern const char *Port_DataSummary(void); /* plat_verify.c */

static void put(int fd, const char *s) {
    if (write(fd, s, strlen(s)) < 0) {
    }
}

#ifdef __APPLE__
/* macOS: the address that was reached, and the same as a game address (port_addr.h): a game address used without
   its conversion shows here as an address below 4 GB, which macOS never maps. */
#include "port_addr.h"
#include <sys/ucontext.h>
static void *sFault;
static ucontext_t *sCtx;
static void put_hex(int fd, unsigned long long v) {
    char b[19];
    int i;
    b[0] = '0';
    b[1] = 'x';
    for (i = 0; i < 16; i++) {
        b[2 + i] = "0123456789abcdef"[(v >> (60 - 4 * i)) & 15];
    }
    b[18] = '\0';
    put(fd, b);
}
#endif

static void on_crash(int sig) {
    void *frames[48];
    int n = backtrace(frames, 48), fd = open("bt3_crash.txt", O_WRONLY | O_CREAT | O_TRUNC, 0644), k;
    const char *name = sig == SIGSEGV ? "SIGSEGV (bad memory access)" : sig == SIGFPE ? "SIGFPE (arithmetic)" :
                       sig == SIGILL ? "SIGILL (bad instruction)" : sig == SIGBUS ? "SIGBUS" : "SIGABRT";

    for (k = 0; k < 2; k++) {
        int out = k == 0 ? 2 : fd;
        if (out < 0) {
            continue;
        }
        put(out, "bt3: crashed: ");
        put(out, name);
        if (Port_DataSummary()[0] != '\0') { /* (plat_verify.c: not the original disc's data) */
            put(out, "\n");
            put(out, Port_DataSummary());
        }
#ifdef __APPLE__
        put(out, "\naddress ");
        put_hex(out, (unsigned long long)(uintptr_t)sFault);
        put(out, " (game address ");
        put_hex(out, (unsigned long long)(uint32_t)((uintptr_t)sFault - PORT_WINDOW));
        put(out, ")");
        if (sCtx != NULL) { /* the registers when it happened: pc is the instruction (the backtrace starts above it) */
            int r;
            put(out, "\npc ");
            put_hex(out, sCtx->uc_mcontext->__ss.__pc);
            put(out, " lr ");
            put_hex(out, sCtx->uc_mcontext->__ss.__lr);
            put(out, " sp ");
            put_hex(out, sCtx->uc_mcontext->__ss.__sp);
            for (r = 0; r < 29; r++) {
                put(out, r % 4 == 0 ? "\n" : " ");
                put(out, "x");
                put(out, (const char[]){(char)('0' + r / 10), (char)('0' + r % 10), 0});
                put(out, " ");
                put_hex(out, sCtx->uc_mcontext->__ss.__x[r]);
            }
        }
#endif
        put(out, "\nbacktrace (innermost first):\n");
        backtrace_symbols_fd(frames, n, out);
    }
    if (fd >= 0) {
        close(fd);
        put(2, "bt3: the same report is in bt3_crash.txt\n");
    }
    signal(sig, SIG_DFL);
    raise(sig);
}

#ifdef __APPLE__
static void on_crash_info(int sig, siginfo_t *si, void *ctx) {
    sCtx = (ucontext_t *)ctx;
    sFault = si->si_addr;
    on_crash(sig);
}
#endif

void Port_HangBeat(int fight) { (void)fight; } /* round 43: the hang watch is Windows only */

__attribute__((constructor)) static void crash_init(void) {
    static const int sigs[] = {SIGSEGV, SIGFPE, SIGILL, SIGBUS, SIGABRT};
    unsigned i;

    for (i = 0; i < sizeof(sigs) / sizeof(sigs[0]); i++) {
#ifdef __APPLE__
        struct sigaction sa;
        memset(&sa, 0, sizeof(sa));
        sa.sa_sigaction = on_crash_info;
        sa.sa_flags = SA_SIGINFO;
        sigaction(sigs[i], &sa, NULL);
#else
        signal(sigs[i], on_crash);
#endif
    }
}
#endif
