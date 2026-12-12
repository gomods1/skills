# Phase 2: Static extraction (base §4)

Part of **game-mod-reverse-engineering**. Numbers are sections of the base playbook (map in game-mod-core); "rule N" is a core rule.

## 4. Phase 2: Static extraction

Everything extracted goes into gitignored folders (`game/` for decompiled managed code, `re/` for Ghidra output, an export directory outside the repo for assets). It is copyrighted reference material, never compiled into or shipped with the mod.

### 4.1 [managed] Code: ILSpy

```bash
ilspycmd -p --nested-directories -r "<Game>_Data\Managed" -o game "<Game>_Data\Managed\Assembly-CSharp.dll"
```

Also decompile `Assembly-CSharp-firstpass.dll` and any game-specific assemblies (ignore `UnityEngine.*`, `System.*`, third-party libs unless you need them). What matters is that the result is greppable text on disk. For Java, use a decompiler such as CFR or Vineflower the same way.

**IL2CPP**: you get type and method *signatures* (Cpp2IL / Il2CppDumper) but not bodies. Treat the game as native with an excellent symbol file: signatures from the dump, behavior from Ghidra (with the dumper's Ghidra script applied) and from runtime observation. Harmony still works through the loader's interop layer (BepInEx 6, MelonLoader), but reflection over game objects goes through the generated wrapper types.

### 4.2 [Unity] Assets: AssetRipper

`S:\games\software\AssetRipper_win_x64\AssetRipper.GUI.Free.exe` starts a local web server and opens a browser UI. Load the game folder, then export all files to a directory outside the repo. Recent versions accept `--port <n>` and `--launch-browser false` and expose the same actions as HTTP form posts (`/LoadFolder`, `/Export/UnityProject`, each with a `path` field), which allows driving it headlessly. Verify this against the running instance; if it does not work, ask the user to click through the GUI once. It writes timestamped logs next to the exe.

Mine from the export: scene and screen prefab hierarchies (which component sits where, what serialized fields point at), localization tables, ScriptableObject/TextAsset definitions, input assets (default bindings), sprite/icon names used inline in text.

### 4.3 [native] Code: disassembly and decompilation

Work outward from things you can name toward things you cannot:

1. **Imports and exports.** The import table is the game's list of OS capabilities: which text, input, file, audio and window APIs it uses. Exports of the game's own DLLs are named entry points.
2. **Strings.** Extract all strings (ASCII and UTF-16) with addresses. Error messages, assert text with source paths, format strings, file names, UI string IDs, debug-console commands. Cross-reference each interesting string to the functions that use it: that names those functions.
3. **RTTI and vtables.** C++ games built with RTTI enabled carry their class names and inheritance hierarchy in the binary. Run an RTTI recovery script in Ghidra, export the class list and each vtable's function addresses. This is often the single biggest win: it turns "thousands of anonymous functions" into "the virtual methods of `SomeWindow`, `SomeObject`, `SomeManager`".
4. **Library identification.** Recognize statically linked libraries (the C runtime, zlib, a Lua VM, an audio middleware, MFC) via Ghidra's Function ID / signatures so you do not reverse engineer code that has public source.
5. **Name as you go.** Keep a `re/names.csv` (address, name, confidence, evidence) and a Ghidra script that applies it, so a fresh headless analysis regains all your naming. Export decompiled C for named functions to `re/decomp/` for grepping.
6. **Calling conventions.** On x86, note per function: `cdecl`, `stdcall`, `thiscall` (`this` in ECX), `fastcall`, or a compiler-specific register convention produced by link-time optimization. A hook with the wrong convention corrupts the stack a few calls later, far from the cause. x64 has one convention; enjoy it.

[extender] The extender's **source code**, if public, is the best symbol file you will get for the engine: component and struct layouts, function signatures, byte patterns for engine functions, enum names. Read it (respect its license: reading and referencing is fine; copying code into your mod depends on the license). Generate its IDE type stubs if it offers them and grep them.

Static analysis answers "what does this function do". It is slow at "which function handles X". For that, switch to section 5 and come back with an address.

### 4.4 Data files

- Identify each proprietary container by magic bytes and structure; check community documentation; write a **Python extractor in `tools/`** and verify it round-trips or at least extracts files that open correctly.
- Find: string tables per language (the mod needs the same strings the game shows), object/item/character definitions, UI layout files (XAML, prefabs, SWF, HTML; custom toolkits often describe screens in data: a free screen inventory, plus the names of bound view-model properties), scripts/bytecode, icon and sprite sheets with names, default key bindings for keyboard and controller.
- **Scene and cutscene material** for descriptions (rule 26, 13.9): pre-rendered videos, cutscene timelines and sequence files, backgrounds, event images (CGs), character sprites and portraits with their names, storyboards and key art, and the subtitle or dialogue timing of each scene. Open the images: they are what the descriptions are written from.
- Game logic stored as data (scripts, behavior trees, rule tables) should be dumped to readable text. It explains what the player-facing mechanics are and which exe primitives they call.

### 4.5 Build a map of the game

Locate and document in `CLAUDE.md` the following. Nearly every game has an equivalent of each; genre-specific additions are in section 13.

- The **main loop** and a per-frame function safe to hook for running mod code on the game's main thread.
- The **screen / UI manager**: the registry of screens or windows; their base class; how they open, close and stack; how the game decides which one receives input; where modal dialogs come from.
- The **UI widget model**: base widget class, how children are enumerated, where label text, enabled/visible/hovered/pressed state and screen rectangles are stored, how a click is dispatched to a handler.
- The **managers and global state**: save/profile, the simulation or match state, the player-controlled entity or entities, resources/currencies, time and game speed, the object/entity list.
- **State vs definition classes**: runtime instances versus templates/catalog entries. Find the name, description and stat accessors on each.
- The **event surface**: the functions through which things *happen* (damage, death, spawn, state change, need/meter thresholds, notifications, dialogue, item gained, turn/phase/day change).
- **Preview/simulation modes**: games that preview outcomes by running real logic with a flag set. Find that flag now; it is the source of phantom announcements later.
- The **tooltip / hover system**: how hover text is assembled. Usually the best source of explanations.
- The **notification / message system**: toasts, banners, hint lines and popups that appear on their own. These are what rule 20 says to read as they appear.
- The **cutscene and scene system**: how cutscenes, videos and scene changes start, their IDs, and where the current playback position or scene state can be read, so descriptions can be triggered and timed (13.9).
- The **options screen**: how its tabs and controls are built and how values are saved, so the mod can add a settings tab of its own (section 16).
- The **current language**: where the setting lives, which languages the game supports, and how the game reacts when it changes (section 14).
- The **selection, targeting and command flow**: how the player picks something and tells the game what to do with it, down to the function that takes (actor, action, target) with no mouse coordinates involved. That function is what the mod will call.
- The **camera and world-to-screen projection**, if there is a world view.
