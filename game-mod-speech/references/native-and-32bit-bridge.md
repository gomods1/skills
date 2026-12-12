# [native] Direct use, and the bridge for 32-bit games (base §8.3)

Part of **game-mod-speech**. Numbers are sections of the base playbook (map in game-mod-core); "rule N" is a core rule.

## 8.3 [native] Direct use, and the bridge for 32-bit games

A 64-bit native mod includes `prism.h` and links or `LoadLibrary`s `prism.dll` directly. Convert the game's strings (often a legacy code page or UTF-16, *find out which*) to UTF-8 before the call.

A **32-bit game cannot load the x64 `prism.dll`.** Keep rule 3 anyway by moving Prism out of process:

- `SpeechHost.exe`: a small **x64** console-less program that owns Prism (the 8.1 wrapper lives here), listens on a named pipe (`\\.\pipe\<Mod>Speech-<gamePid>`), and reads newline-delimited UTF-8 messages: `say <0|1 interrupt> <text>`, `braille <text>`, `stop`, `quit`.
- The in-game 32-bit DLL starts the host (full path, next to the mod), connects, and sends from a background thread fed by a lock-free or mutex-guarded queue, so a slow or dead host can never stall the game's main thread.
- The host exits when the pipe closes or the game PID disappears (pass the PID on the command line and wait on the process handle). The mod restarts it, rate-limited, if it dies.
- Everything else in 8.1 (queueing, logging every line, recovery when the screen reader restarts) applies unchanged, inside the host.

If building Prism from source for x86 turns out to be practical, that replaces the bridge; check with the user before spending time there.
