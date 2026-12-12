# Toolbox (base §3)

Part of **game-mod-reverse-engineering**. Numbers are sections of the base playbook (map in game-mod-core); "rule N" is a core rule.

## 3. Toolbox

Check what is already installed before installing anything (`Get-Command`, `scoop list`, `winget list`). **Verify package IDs with `scoop search` / `winget search` at install time**; the IDs below were correct when this was written, not necessarily now. `scoop` needs `scoop bucket add extras` for most of these.

| Need | Tool | Install | Notes |
|---|---|---|---|
| Identify packer/compiler/bitness | Detect It Easy | `scoop install extras/detect-it-easy` or `winget install horsicq.DIE-engine` | Has a console version (`diec`). |
| Disassemble / decompile native code | Ghidra | `scoop install extras/ghidra` (needs a JDK; read its README for the required version) | **Use headless mode** (`support\analyzeHeadless.bat <projDir> <projName> -import <exe> -postScript <script>`): scripts export function lists, decompiled C, strings, xrefs and RTTI-recovered class names as text files into a gitignored `re/` folder you can grep. Re-run with `-process` instead of `-import` after the first analysis. |
| Second opinion / quick CLI disassembly | rizin | `scoop install rizin` | Fast for "what is at this address", imports, strings, sections. |
| Decompile .NET | ilspycmd | already installed (`dotnet tool`) | Section 4.1. |
| Unity assets | AssetRipper | `S:\games\software\AssetRipper_win_x64\AssetRipper.GUI.Free.exe` | Section 4.2. |
| Godot projects | GDRE Tools | `S:\games\software\GDRE_tools-*.zip` | Recovers project, scripts and scenes. |
| [Unreal] Object model | An SDK dumper for the engine version (for example Dumper-7) and/or UE4SS (live property viewer, Lua, object dumps) | check current releases | Class names, property offsets and function names for the whole object model. Only in offline modes, and only after the anti-cheat question (section 1). |
| [Unreal] Archives | A pak/IoStore extractor matching the engine version (for example FModel or a CLI equivalent) | check current releases | Data tables and string tables exported to JSON. Check whether the archives are encrypted; community AES keys are leads, never something to ship. |
| [extender] Extender console | The extender's own console / REPL | comes with the extender | The fastest instrument you will have: query entities, call scripting functions, subscribe to events live. Save useful snippets to `tools/console/`. |
| User-mode debugger (GUI) | x64dbg (`x32dbg.exe` for 32-bit targets, `x64dbg.exe` for 64-bit) | `scoop install extras/x64dbg` or `winget install x64dbg.x64dbg` | Best for interactive sessions *with the user*. Supports script files and a command line, so breakpoint setups can be saved. |
| User-mode debugger (scriptable) | `cdb` / WinDbg | `winget install Microsoft.WinDbg`; `cdb.exe` ships with the Windows SDK "Debugging Tools for Windows" feature | `cdb -p <pid> -cf commands.txt` runs a command file and logs to text: breakpoints with actions, stack traces, memory dumps, all unattended. Use the x86 cdb for 32-bit targets. |
| Dynamic instrumentation | Frida | `pip install frida-tools` | The workhorse for an agent: `frida -f game.exe -l script.js` or attach by PID. Hook any function by address or export from JavaScript, log arguments and return values, read and write memory, call game functions, all without compiling anything. `frida-trace -i "TextOut*" -i "CreateFile*"` answers "which APIs does it use" in one line. Prototype every native hook here before writing C++. Verify it can attach to the target's bitness. |
| Memory scanning (GUI) | Cheat Engine | installer at `S:\games\software\CheatEngine751P.exe` (**ask first**, section 1) | Value scans, "find out what accesses this address", pointer scans, structure dissect. GUI-only and hard to use with a screen reader, so prefer the scripted route below and keep this for sessions where it is the only thing that works. |
| Memory scanning (scripted) | Python + `pymem` (or raw `ReadProcessMemory` via `ctypes`), or Frida's `Memory.scan` | `pip install pymem` | A 64-bit Python can read a 32-bit process. Write scan, narrow, watch loops as scripts in `tools/` (section 5.4). |
| File/registry/API tracing | Process Monitor, API Monitor | `winget install Microsoft.Sysinternals.ProcessMonitor` | Which files does the game open on this screen? Where are saves and config? ProcMon needs admin (ask first); Frida file-API hooks are the no-admin substitute. |
| Hex editor / binary templates | ImHex, HxD | `scoop install extras/imhex`, `extras/hxd` | ImHex pattern language doubles as format documentation. For an agent, a Python `struct` parser committed to `tools/` is usually better. |
| Graphics debugging | RenderDoc (D3D11+/GL/Vulkan), apitrace (older APIs) | `winget install BaldurKarlsson.RenderDoc` | Only when text or UI exists nowhere but in draw calls. |
| Build native mod code | A toolchain that targets the **game's** bitness | Check `gcc -dumpmachine`, `rustup target list --installed`, or MSVC Build Tools | A MinGW x64 install cannot emit 32-bit DLLs unless it is a multilib build. Rust: `i686-pc-windows-msvc` / `x86_64-pc-windows-msvc`. Decide once, record in `CLAUDE.md`. |
| Hooking library [native] | MinHook, SafetyHook, Microsoft Detours | vendored into the repo | Section 9.2. |
| Audio output and synthesis | miniaudio (single header, public domain / MIT-0); optionally OpenAL Soft (LGPL, dynamic linking, built-in HRTF) or Steam Audio (Apache 2.0, HRTF binaural rendering); genny-reloaded (skill/CLI) to render the cue `.wav` files | vendored into the repo | Section 13.7. Check each license and version when integrating; ship the license texts. All compile for x86 and x64. |
| Audio inspection | Audacity, a Python script with `numpy` + `soundfile` | `winget install Audacity.Audacity`, `pip install numpy soundfile` | Render cues to WAV offline to check levels, clipping, clicks and spectra without listening. |
| Latency measurement | The event log with timestamps and a WASAPI loopback capture of the output | a Python script (for example with `soundcard` or `pyaudiowpatch`) | Time from a game event to the first sample of its cue (13.7). |
