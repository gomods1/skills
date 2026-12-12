---
name: game-mod-reverse-engineering
description: Reverse engineering a PC game for an accessibility mod: reconnaissance, tools, decompiling, Ghidra, Frida, debuggers, RAM scans, launching the game from its exe. Use when starting on a game or finding where it keeps data or which function does something.
---

# Reverse engineering a game for an accessibility mod

> Part of the game-mod skills. Load **game-mod-core** first: it holds the rules, the permissions and the map of every section. Numbers such as 10.4 or "section 11" are sections of the base playbook (that map says which skill holds them); "rule N" is a core rule. Each section keeps its number in its heading, so a reference can be found with a search for `## 10.4` or `### 10.4`.

Phases 1 to 3 of the workflow (base sections 2 to 5). Answer the reconnaissance questions before anything else and record the answers in `CLAUDE.md`; extract everything that can be extracted statically; then observe the running game. Never guess a method signature, field name, struct offset, calling convention or enum value: read it or measure it (rule 1). Prefer scriptable, text-producing tools whose findings are committed to `tools/` (rule 11). The core loop of native reverse engineering: **make something happen in the game, catch the code that made it happen, read backwards from there** (5.2).

## Files

| File | Sections | Read when |
|---|---|---|
| [references/reconnaissance.md](references/reconnaissance.md) | 2 | Starting on any game: engine and runtime, executables, bitness, packing, exact build, debug leftovers, graphics API and windowing, UI framework, text rendering, input paths, navigation tier (A/B/C), mouse-only gates, data formats, scripting layer, script extenders, localization, the game's own accessibility, audio, community knowledge, mod loading options |
| [references/toolbox.md](references/toolbox.md) | 3 | Before installing or choosing a tool: Detect It Easy, Ghidra headless, rizin, ilspycmd, AssetRipper, GDRE Tools, Unreal dumpers and pak extractors, extender consoles, x64dbg, cdb, Frida, Cheat Engine, pymem, Process Monitor, ImHex, RenderDoc, toolchains, hooking libraries, audio libraries and inspection, latency measurement |
| [references/static-extraction.md](references/static-extraction.md) | 4 | Decompiling (ILSpy, IL2CPP dumps, Java), exporting Unity assets, native disassembly (imports, strings, RTTI, library IDs, `re/names.csv`, calling conventions), extender source, data files, and the map of the game (main loop, screen manager, widget model, managers, state vs definition classes, event surface, preview flag, tooltips, notifications, options screen, language, command flow, camera) |
| [references/dynamic-analysis.md](references/dynamic-analysis.md) | 5 | Running the game (windowed, from its exe rather than Steam, `steam_appid.txt`, screenshots, SendInput, logs, saves), finding things at runtime, debuggers, RAM scanning and `STRUCTS.md` |

## Genre additions

The genre skills extend this topic. When the game fits a genre, read these too (the genre wins where it differs).

| Genre | Sections | Read |
|---|---|---|
| roguelike | 1 Static extraction | [menus-and-ui.md](../game-mod-roguelike/references/menus-and-ui.md) |
| rpg | 2 Reconnaissance; 3 Toolbox; 4 Static extraction; 5 Dynamic analysis | [recon-and-architecture.md](../game-mod-rpg/references/recon-and-architecture.md) |
| shooter | 2 Reconnaissance; 3 Static extraction | [recon-and-architecture.md](../game-mod-shooter/references/recon-and-architecture.md) |
| fighting | 2 Reconnaissance; 3 Toolbox; 4 Static extraction; 5 Dynamic analysis | [recon-and-re.md](../game-mod-fighting/references/recon-and-re.md) |
| racing | 2 Reconnaissance; 3 Toolbox | [recon-and-tools.md](../game-mod-racing/references/recon-and-tools.md) |
| racing | 4 Static extraction; 5 Dynamic analysis | [static-and-dynamic.md](../game-mod-racing/references/static-and-dynamic.md) |

## Pitfalls (from base §18)

- Trusting a community struct layout or format doc without verifying it against this build.
- Finding the UI's *copy* of a value and taking it for the authoritative one.
- Breakpoint hit in exclusive fullscreen: frozen desktop.
- Analyzing a packed exe on disk instead of the unpacked image in memory.
- Debugger or Frida left attached, or the game left running, after the task.
- Launching through Steam in the dev loop: command-line switches dropped or questioned, and a launch stuck behind a Steam dialog (account in use on another computer, cloud conflict, update) that the agent cannot see or answer. Start the exe directly (5.1).
- Findings that live only in a GUI tool's session instead of in `tools/`, `re/names.csv`, `STRUCTS.md` and `PATCH_TARGETS.md`.
