# [native] Getting into the process, detours (base §7.2, §9.2)

Part of **game-mod-architecture**. Numbers are sections of the base playbook (map in game-mod-core); "rule N" is a core rule.

## 7.2 [native] Getting into the process

In order of preference:

1. **An official extension point** (plugin folder, script mods, a documented DLL interface). Rare in old games; check anyway.
2. **Proxy DLL.** Pick a system DLL the game imports that is *not* on the OS KnownDLLs list (commonly one of `dinput8`, `dinput`, `ddraw`, `winmm`, `version`, `dsound`; read the import table, do not guess). Your DLL takes that name, sits next to the exe, forwards every export to the real one in the system directory, and starts the mod from `DllMain` (do almost nothing *in* `DllMain`: create a thread or, better, defer to the first hooked call on the main thread). Installation for the player is "copy files into the game folder", which is what you want. A community **ASI loader** is a ready-made version of this.
3. **A launcher** that starts the game suspended and injects the mod DLL. More moving parts, more antivirus false positives; use only when no proxy candidate exists.

Rules for native mod code:

- **Match the game's bitness and do not assume its C runtime.** Never pass CRT objects (`FILE*`, `std::string`, heap blocks to free) across the boundary between your DLL and the game; allocate and free game objects with the game's own allocator functions.
- **Run on the game's main thread.** Game data structures are not thread-safe. Hook a per-frame function (main loop tick, message pump, present/flip) and do all reading, navigation and game calls from there. Background threads only as listed under *Threads* above.
- **Isolate every address and offset in `Game/`.** The rest of the mod sees typed accessors (`Widget::Label()`, `World::Objects()`), never raw pointer arithmetic. When an offset turns out wrong, there is one place to fix.
- **Validate pointers at the boundary.** Null-check, vtable-check (is this pointer's first word one of the vtables I expect?) and, in debug builds, wrap reads in SEH or `IsBadReadPtr`-style probes. A wrong offset should produce a log line, not a crash.
- **Crash handler**: install an unhandled-exception filter that writes the faulting address, module-relative RVA and a minidump next to the mod log. Blind players cannot read a crash dialog's details to you.
- Prototype every hook in Frida first (5.2); port to compiled code once the target, signature and convention are confirmed.

## 9.2 [native] Detours by verified address

- **Build gate first.** At startup, hash the exe (and any game DLL you hook) and compare against the builds you support. On an unknown build: install **no** hooks, say "`<Mod>`: unsupported game version" through speech, log the hash, and let the game run unmodified. Hooking the right RVA in the wrong build is a guaranteed crash.
- **Targets are `module base + RVA`**, never absolute addresses. For resilience across minor builds, additionally store a **byte signature** (with wildcards over relocated operands) for each target; verify the bytes at the RVA match before hooking, and fall back to a signature scan if they do not.
- One `TryHook(name, rva, signature, detour, &original)` helper that checks, installs, and logs. Same fail-soft behavior as the managed pattern: a missing target disables one feature, not the mod.
- **Get the calling convention exactly right** (4.3). For x86 `thiscall` targets, write the detour as `fastcall` with a dummy second parameter (`this` in ECX, unused EDX), or use the hooking library's explicit convention support. Test each hook by logging its arguments against values you already know from the debugger.
- Prefer hooking **virtual methods via the function address**, not by overwriting vtable slots, unless you need per-class granularity; if you do patch a vtable, remember subclasses have their own copy.
- Calling game functions from the mod uses the same verified address table and typed function pointers declared once in `Game/`.
- Mid-function hooks and byte patches are a last resort; document the original bytes and why a function-level hook was not possible.
