# Phase 3: Dynamic analysis (base §5)

Part of **game-mod-reverse-engineering**. Numbers are sections of the base playbook (map in game-mod-core); "rule N" is a core rule.

## 5. Phase 3: Dynamic analysis

### 5.1 Running the game

You launch the game yourself; you do not need the user to do it.

- **Get it windowed first.** Look for a windowed option in settings, config files or command-line switches. If the game only supports exclusive fullscreen, a wrapper that forces windowed mode (dgVoodoo2, DxWnd, cnc-ddraw, depending on the graphics API) is worth setting up before any debugging, with the user's agreement: a breakpoint hit under exclusive fullscreen leaves a frozen, unusable desktop. Old games may also need compatibility settings to start at all on modern Windows; record exactly what was needed, because players will need the same.
- **Launch the executable, not the store.** Whenever the game allows it, start its own exe directly instead of going through Steam (`steam://rungameid/…`, `steam.exe -applaunch …`, a desktop shortcut) or another store launcher. This is about reliability, not about avoiding DRM: Steam sometimes drops or questions the command-line switches you pass, and it raises modal dialogs of its own (the account is playing a game on another computer and Steam asks whether to disconnect it, a cloud-save conflict, an update, a launch-option chooser, a confirmation for launch arguments). Those dialogs belong to the Steam client, not the game: you cannot reliably see or answer them, and an automated run waiting behind one just hangs.
  - **Find the real executable**: the install folder (`<library>\steamapps\common\<Game>`; the libraries are listed in `Steam\steamapps\libraryfolders.vdf`), skipping launcher stubs, crash reporters and anti-cheat bootstrappers. The exe Steam starts and the arguments it passes are in the game's launch configuration (SteamDB's page for the app lists it). Record the exe and any arguments it needs in `CLAUDE.md`.
  - **If the game relaunches itself through Steam** (the process exits at once and the game reappears via Steam), it calls Steamworks' `SteamAPI_RestartAppIfNecessary`. Steamworks' own development mechanism turns that off: a `steam_appid.txt` file next to the exe containing only the app ID (the number in `steamapps\appmanifest_<appid>.acf`). This bypasses nothing: the Steam client must still be running and logged in, and it still checks that the account owns the game. Record it in `CLAUDE.md`; it is a development convenience and is never part of the mod's release.
  - **Fall back to Steam only when the game will not run any other way** (it still refuses, or another launcher or protection layer requires the store). Before such a launch, tell the user, since they may need to answer a dialog. If a Steam dialog appears, stop and ask the user to deal with it; never click through a launcher dialog you cannot read, and never choose to disconnect a session on another computer yourself.
  - A direct launch also leaves out the Steam overlay and Steam Input's per-game controller configuration. When a test depends on either, launch through Steam with the user available.
  - The same applies to other stores. GOG builds usually run from their exe; Epic, EA app, Ubisoft Connect and Battle.net games often need their launcher, so try the exe first and fall back to the launcher with the user.
  - Players will still start the game through Steam or their store, so the shipped mod must work that way too (a proxy DLL or a mod loader does). Check it at each milestone with the user available (17.4).
- **Launch and track**: `Start-Process` on the exe, with the working directory set to the game folder (old games often assume it) and arguments passed directly, keep the PID, wait for the main window, kill by PID when finished. Give every automated run a timeout.
- **Screenshots are your eyes.** Capture the game window (PowerShell `System.Drawing` `CopyFromScreen`, or Python `mss`/`PIL.ImageGrab`) and read the image. This is how you learn what a sighted player sees on a screen, confirm the inventory, and check that what the mod says matches what is displayed. The user may not be able to check the screen for you; do not ask them to describe it.
- **Driving input**: synthesize input with `SendInput` (scancodes, not just virtual keys; DirectInput and raw-input games ignore posted window messages). Once Frida or your mod is inside, calling the game's own functions is more reliable than synthetic input.
- **Logs**: find the game's own log and crash dump locations. Launch once with every debug/log/console command-line switch you found in the strings.
- **Skip intro videos** in development launches if a command-line switch or config setting allows it.
- **Saves**: copy the save folder before experiments. Build a small library of saves that land directly on hard-to-reach screens (late game, rare events, failure states) so verification does not require hours of play. Ask the user to help produce them if playing blind through unmodded parts is impossible.

### 5.2 Finding things at runtime

The core loop of native reverse engineering: **make something happen in the game, catch the code that made it happen, read backwards from there.**

| Question | Technique |
|---|---|
| Which function draws/produces this text? | Hook the text APIs the game imports (or the glyph-blit routine found statically) with Frida, log the string plus a backtrace (`Thread.backtrace`). The frames just above the draw call are the UI code that owned the string. |
| Which function runs when I click this button / press this key? | Hook the input entry point (window procedure, DirectInput `GetDeviceState`/`GetDeviceData`, the engine's dispatcher), or break on it in the debugger, then step/trace forward. Alternatively log every call to every virtual method of the widget class (addresses from RTTI) and see which fire on the click. |
| Where is this number stored (money, health, a meter, the clock)? | Memory scan: search for the value, change it in game, narrow, repeat (5.4). Then a hardware **write** breakpoint on the address to find the code that updates it, and a **read** breakpoint to find the UI code that displays it. |
| What is the layout of this object? | From a known field address, find the object base (the accessing instruction's base register), dump a few hundred bytes across several instances and several moments, and diff. The first pointer in a C++ object is its vtable: match it against the RTTI export to learn the class. Record in `STRUCTS.md`. |
| How do I find this object again next launch? | Addresses change between runs (heap, ASLR). Find a **static root**: a global pointer in the exe's data section, reached by following "what accesses this" upward or by a pointer scan. Express everything as `module base + RVA`, then pointer chain, never as absolute addresses. |
| Which files does this screen load? | Frida hooks on `CreateFileW`/`ReadFile` (or ProcMon), correlated with what you just did in game. |
| Is this function what I think it is? | Call it. From Frida (`new NativeFunction(addr, ret, args, abi)`) on the game's main thread, with arguments captured from a real call. If the game does the thing, the hypothesis is confirmed. |
| The exe is packed; Ghidra shows nothing | Let it unpack itself in memory, dump the module from the running process, and analyze the dump. |
| [extender] What happens during a fight, a conversation, a trade? | Subscribe to every relevant extender event and log name plus arguments for the whole sequence. Those logs become the event surface in `PATCH_TARGETS.md`. |

### 5.3 Debuggers

- Attach by PID after the game reaches the screen of interest, rather than launching under the debugger, unless you need startup code. Check for anti-debug reactions once (does the game exit or misbehave when attached?); if it does, record it and rely on Frida or memory reads instead.
- **Software breakpoints** for "does this code run, with what arguments, called from where". **Hardware breakpoints** (four available) for "who reads/writes this address". Conditional and logging breakpoints (log and continue) keep the game playable while you collect data.
- For unattended use, write `cdb` command files or Frida scripts that log and continue, run the game for a bounded time, and read the log. Save them in `tools/` with a comment stating which build hash they are valid for.
- Timing-sensitive games (audio, network, watchdog timers) misbehave when paused. Prefer logging hooks over stopping breakpoints there.
- An access violation inside your hook looks like a game crash. Reproduce with the mod removed before blaming the game; enable crash dumps or run under `cdb -g -G` to get a stack.

### 5.4 RAM: scanning and watching

A scripted scan is a few dozen lines: enumerate committed, readable regions (`VirtualQueryEx`), read each, search for the encoded value, keep the hit list; after the value changes in game, re-read only the hits and filter. Things that defeat a naive scan:

- The value is stored as a different type than displayed (float or fixed-point for an integer-looking meter, scaled by 10 or 100, a 16-bit field, a percentage of a max stored elsewhere).
- The displayed value is a **copy** for the UI; the authoritative value lives in the simulation object. Writing to the copy does nothing; find both.
- The value is computed on the fly from others and stored nowhere.
- Use "changed / unchanged / increased / decreased" scans when you do not know the encoding.

**Writing memory** is for experiments (force a rare state to reach a screen, prove that an address is authoritative). The shipped mod should call game functions rather than poke values, so that the game's own validation, sounds and side effects run.

Record in `STRUCTS.md`, per structure: class name (RTTI or yours), how to reach an instance from a static root, field offsets with type, meaning, **evidence** (how you verified it) and the build hash it applies to.
