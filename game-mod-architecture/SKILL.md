---
name: game-mod-architecture
description: Mod layout, threading and hooking for game accessibility mods: BepInEx/Harmony patches by name, proxy DLLs, detours by verified RVA with a build gate, script-extender split mods. Use when scaffolding a mod or writing or fixing its hooks.
---

# Mod architecture, scaffold and hooking

> Part of the game-mod skills. Load **game-mod-core** first: it holds the rules, the permissions and the map of every section. Numbers such as 10.4 or "section 11" are sections of the base playbook (that map says which skill holds them); "rule N" is a core rule. Each section keeps its number in its heading, so a reference can be found with a search for `## 10.4` or `### 10.4`.

## 7. Phase 5: Mod architecture and scaffold

The architecture is the same for every engine; only the bottom layer (how code gets into the process and how it reaches game objects) changes.

```
<Game>Accessibility/
├── Core/              # Speech wrapper, input, config, keywords, buffers, focus helpers
├── Core/Buffers/      # AnnouncementBuffer, BufferManager, FocusReadout, buffer sets
├── Game/              # The ONLY layer that knows addresses/offsets/reflection names: typed accessors over game objects
├── Gameplay/          # State cache, readers for the game's domains, targeting/commands, review cursors (section 13)
├── Navigation/        # Tier B/C only: item collection, focus + hover sync, activation, input repeat
├── Audio/             # Cue engine: output stream, voices, spatial mapping, cue definitions (13.7); speech scheduler (13.8)
├── Screens/           # Per-screen handlers or coordinators (10.4)
├── Screens/Readers/   # One text extractor per UI domain
├── Patches/ (Hooks/)  # One file per hooked target: screen transitions, game events, input suppression
├── Help/              # Context-sensitive help + screen state tracker
├── Utilities/         # Text cleanup, localization, logging
├── SpeechHost/        # Only if the game is 32-bit: the x64 process that owns Prism (8.3)
└── tools/             # Frida scripts, Ghidra scripts, extractors, memory scanners used during RE. Not shipped.
```

Startup order, whatever the engine: logging, build check (9.2), online and anti-cheat check (rule 25), config, speech, audio engine and cue definitions, keyword dictionary, buffers, install hooks, create handlers, register help contexts. Expose `LogInfo/LogWarning/LogError` helpers usable from everywhere, writing to a file next to the mod.

**Threads.** Game data structures are not thread-safe, so the mod reads them and calls the game only on the game's main thread (in a per-frame or per-tick hook). Background threads are allowed for the speech pipe (8.3), the audio callback (13.7), file I/O, and a **snapshot worker**: once per frame or simulation tick the main thread copies what the mod needs into an immutable snapshot and hands it over a queue; a mod thread then derives events, cue parameters and speech from the snapshots without ever touching game memory. That keeps the game's tick fast, which matters most in real-time games. Whichever thread speaks owns Prism alone (8.1).

## 9. Hooking pattern

Universal rules, then the two mechanics.

- **Every hook body is fault-isolated.** An exception escaping a hook breaks the game function it is attached to.
- **Every hook installation logs success or failure.** After each launch, grep the log for failures. A hook that silently did not apply looks exactly like a feature that does not work.
- **Record each verified target in `PATCH_TARGETS.md`**: type and method (or RVA, signature bytes and calling convention), parameters, what the hook uses it for, the build it was verified on.
- **Order of execution**: when game function A synchronously calls hooked function B, B's post-hook runs *before* A's. If you need state "before A changed it", capture it on entry.
- **Async/coroutine/state-machine functions**: hooking the function catches the *kickoff*, not the completion. Know which one you are getting.
- Hooks do the minimum: capture data, set a flag or enqueue an event. Heavy work (text building, speech) happens in the per-frame update.

## Engine-specific files

| File | Sections | Read when |
|---|---|---|
| [references/managed.md](references/managed.md) | 7.1, 9.1 | [managed] Unity Mono, .NET, Java, or IL2CPP through a loader: the BepInEx csproj, deploy on build, persistent host objects, cached reflection, Harmony patching by name with `TryPatch` |
| [references/native.md](references/native.md) | 7.2, 9.2 | [native] An official extension point, a proxy DLL, an ASI loader or an injecting launcher; rules for native mod code (bitness, CRT, main thread, the `Game/` layer, pointer validation, crash handler); detours by verified RVA with byte signatures, the build gate, calling conventions |
| [references/extender.md](references/extender.md) | 7.3, 9.3 | [extender] Loading through a script extender; split-runtime mods (script half plus a native bridge that owns speech and audio) and their message channel; scripting events |

## Genre additions

The genre skills extend this topic. When the game fits a genre, read these too (the genre wins where it differs).

| Genre | Sections | Read |
|---|---|---|
| roguelike | 3 Mod architecture | [menus-and-ui.md](../game-mod-roguelike/references/menus-and-ui.md) |
| rpg | 7 Mod architecture; 8 Hooking pattern | [recon-and-architecture.md](../game-mod-rpg/references/recon-and-architecture.md) |
| shooter | 5 Mod architecture | [recon-and-architecture.md](../game-mod-shooter/references/recon-and-architecture.md) |
| fighting | 7 Mod architecture; 9 Hooking | [menus-and-ui.md](../game-mod-fighting/references/menus-and-ui.md) |
| racing | 7 Mod architecture; 9 Hooking | [menus-and-ui.md](../game-mod-racing/references/menus-and-ui.md) |

## Pitfalls (from base §18)

- Hook target guessed instead of read: silent no-op or crash.
- Post-hook order surprises when hooked functions call each other; capture earlier state on entry.
- Per-frame reflection or tree walks without caching.
- An extender or game patch changes an API and the mod fails silently instead of logging "not found".
- The script half ↔ native half channel stalls or reorders messages under load; speech lagging seconds behind the game.
- Absolute addresses instead of `module base + RVA`; offsets from one build used on another; no build gate.
- Wrong calling convention on a detour or a game-function pointer: stack corruption that crashes later, elsewhere.
- Reading game structures from a non-main thread.
- Mixing CRTs: freeing the game's memory with your `free`, passing `std::string` across the boundary.
- Work done in `DllMain` under the loader lock: deadlocks at startup.
- A proxy DLL that forwards some exports but not all: the game fails to start on a code path you did not test.
- Antivirus quarantining the proxy DLL or injector; test the release bundle on a clean Defender setup and document exclusions honestly if they are unavoidable.
