---
name: game-mod-core
description: Core rules, permissions, workflow and skill map for screen reader accessibility mods that make PC games playable by blind players. Use first for any work on a game accessibility mod (new, ongoing or release), before other game-mod-* skills; it says which ones to load.
---

# Game accessibility mods: core

A playbook for an AI coding agent building a **screen reader accessibility mod for a PC game**: any genre, any engine, including old native games with no modding support at all, where the work starts with reverse engineering the executable. It is distilled from shipped mods of this kind, but it deliberately contains **no game-specific facts**. Every class, function, address, struct offset, file format, screen, keyword and key binding for the target game must be discovered by you, from the game itself. Names in the code samples (`SomeScreen`, `ItemUI`, `GetTitle`) are placeholders, not predictions.

The goal is not "the mod speaks some text". The goal is: **a blind player can start the game, play it to its natural conclusion (or indefinitely, if it has none), and use every screen in between without sighted help.**

Sections marked **[managed]** apply to games whose code runs on a managed runtime you can decompile (Unity Mono, XNA/MonoGame/.NET, Java). Sections marked **[native]** apply to games compiled to machine code (custom C/C++ engines, Unreal, IL2CPP, most games older than about 2010). Sections marked **[extender]** apply to games where a community script extender or script hook (a DLL that exposes the engine to Lua, Python, C# or similar) exists and does most of the reverse engineering for you. Unmarked sections apply to everything. When an example uses Unity or Harmony names, it is an example of the *pattern*; translate the mechanics, keep the architecture.

## How the game-mod skills fit together

These skills hold the playbook that used to live in `START_HERE.md` and the `template_*.md` genre files in `C:\Users\Nitropc\code\mods\starting_points`. Those files stay there because older projects' `CLAUDE.md` point at them; the skills are the maintained version. Load this skill for any work on a mod, then load only what the task needs:

| Skill | Base sections | Load when |
|---|---|---|
| game-mod-core (this) | 0 rules, 1 permissions, 6 screen inventory, 18 project-wide pitfalls, 19 definition of done | Always, first |
| game-mod-reverse-engineering | 2 reconnaissance, 3 toolbox, 4 static extraction, 5 dynamic analysis | Starting on a game; finding where something lives; launching, debugging or scanning the game |
| game-mod-architecture | 7 architecture and scaffold, 9 hooking | Scaffolding; loaders, injection, Harmony, detours, script extenders |
| game-mod-speech | 8 speech (Prism), 13.8 speech timing in real time | Anything the mod speaks |
| game-mod-ui-navigation | 10 focus, text extraction, keyboard navigation layer | Menus and screens: reading them, navigating them by keyboard |
| game-mod-review-buffers | 11 concise focus and review buffers | What is said on focus versus on demand; Ctrl+arrow buffers |
| game-mod-input | 12 keys, suppression, gamepad | Hotkeys, key conflicts, controllers |
| game-mod-localization | 14 text pipeline, keywords, localization | Cleaning text; the mod's strings in every language |
| game-mod-settings-help | 15 help, 16 configuration | Mod settings, the options tab, F1 help |
| game-mod-gameplay | 13 (13.1 to 13.5) gameplay patterns | The playing part of the game |
| game-mod-narration | 13.9 scene and cinematic description, 13.6 cinematic narration | The game has cutscenes, videos, story scenes or set pieces (rule 26); narrating actions |
| game-mod-audio-cues | 13.7 audio cues | Any sound cue, spatial audio, the audio glossary |
| game-mod-playtesting | 17 test and debug loop, playtesting | Testing in the running game; `PLAYTEST.md` |

Genre skills, when one fits the game:

| Genre skill | For |
|---|---|
| game-mod-roguelike | Roguelikes and deckbuilders: runs, card or turn-based battles, maps of nodes, rewards and meta progression |
| game-mod-rpg | Role-playing games: exploration of a 2.5D or 3D world, dialogue, party and character building, inventory, turn-based or real-time-with-pause combat |
| game-mod-shooter | Real-time 3D action: shooting, driving, on-foot exploration, open worlds with missions |
| game-mod-fighting | Versus fighting games, boxing and MMA simulations |
| game-mod-racing | Racing games: circuit, arcade, kart, rally, drift and drag, motorcycles, open-world racers |
| none | Everything else (management, simulation, strategy, puzzle, card, board, adventure, visual novels): the base skills alone; game-mod-gameplay covers the gameplay patterns |

- A genre skill adds what is specific to its genre (its own rules, what to look for during reconnaissance, its gameplay sections, its edge cases, pitfalls and definition of done) and refers back to the base skills for everything else. **Where a genre skill says something different from a base skill, the genre skill wins for that genre.**
- Games mix genres: when a genre skill points to another one for part of the game (an open-world racer's free roam uses game-mod-shooter's navigation), load that one too.
- Every base skill ends with a **Genre additions** table listing the genre files that extend it, and every genre skill has a **section map** naming the base skill each of its sections extends. Working on one feature in a genre game (audio cues in a racing game, say) means: this skill, the feature's skill (game-mod-audio-cues), the genre skill (game-mod-racing), and the genre files the feature's table lists.
- Name the genre skill(s) and the engine tier in the project's `CLAUDE.md` (for example: "Playbook: the game-mod-* skills; genre: game-mod-racing; tier: [native]"). Nothing needs to be copied into the mod's folder.
- **Numbering.** The base skills keep the playbook's section numbers in their headings, so "section 11", "(13.7)" or "10.4" is found by searching for the heading (`## 11.`, `### 13.7`, `### 10.4`) with the table above saying which skill holds it. "rule N" means the rules below. In a genre skill, plain numbers are that genre's own sections, "base §N" is a base section, and "core rule N" is a rule below.

## Workflow

1. Reconnaissance (2), static extraction (4), dynamic analysis (5): game-mod-reverse-engineering.
2. Screen and play-mode inventory (6, mandatory): [references/screen-inventory.md](references/screen-inventory.md).
3. Architecture and scaffold (7), hooking (9): game-mod-architecture. Speech (8) comes with the scaffold: game-mod-speech.
4. Then the features, in the order the roadmap needs them: focus, text and navigation (10), buffers (11), input (12), gameplay (13), text and localization (14), help and settings (15, 16), scene and cinematic description (13.9), narration and audio cues (13.6, 13.7).
5. Test throughout, in the running game (17): game-mod-playtesting.
6. Before calling a milestone or the release done: the definition of done (19) and the pitfalls audit (18) in [references/definition-of-done.md](references/definition-of-done.md).

## 0. Non-negotiable rules

1. **Understand the game before writing mod code.** Extract everything that can be extracted statically (section 4), then observe the running game (section 5). Never guess a method signature, field name, struct offset, calling convention or enum value; read it or measure it. A hook against the wrong target fails silently at best and crashes the game at worst.
2. **Traverse every screen and every mode of play.** Build a complete inventory of screens *and* play modes (section 6) and drive each entry to "verified". A screen you did not look at is a screen a blind player gets stuck on. Popups, confirmation dialogs, tutorials, pause menus, summaries, credits, launcher windows, installers' first-run prompts and error dialogs all count; so does every way of playing the game has (exploring, fighting, talking, building, driving, trading, map travel, cutscenes, whatever this game has).
3. **Speak through Prism** (`C:\Users\Nitropc\code\libs\prism`), via one wrapper. No other code calls the speech library (section 8).
4. **Never interrupt speech by default.** Always queue (`interrupt = false`). Game events arrive in bursts, and interrupting cuts off information the player has no other way to get.
5. **Announcements are concise; details go to review buffers** (section 11). Focus on an object says what it is and its one or two key numbers. Everything else goes into a buffer the player reads on demand.
6. **Prefer game state over rendered output.** Read from the game's own objects and data. UI labels are a fallback (placeholders, stale values, markup); hooked draw calls are a fallback for that; OCR is the last resort and a sign that more reverse engineering is needed.
7. **Review features never change game state.** Virtual cursors (world review, map review, board review) only read; they never move the game's real selection, a character, the camera or the clock. The one exception is a game that only simulates, streams or allows interaction with what is on screen: there the camera may follow the cursor (13.3). Features that *act* (walk there, turn toward that, lock on, set a waypoint, cast at that) are separate, explicitly invoked keys, and each announces what it did.
8. **Everything a sighted player learns by looking or hovering must be reachable by keyboard.** Tooltips, icons, meters, colors, positions on screen, things moving in the world.
9. **If the keyboard cannot reach it, build the path.** Many games are mouse-first (hover, click, drag, camera). Where the game has no keyboard navigation, the mod writes the navigation layer itself (section 10.4). "The game does not support it" is never a reason to leave something unreachable.
    - **Navigation follows meaning, not the screen's layout.** Map the keyboard to what makes sense for a screen reader user, never to how the UI looks: sections (Tab), items (arrows), levels (Enter / Backspace), grouped and ordered by what things are and how the game structures them, never by where they are drawn on screen. One key grammar for every screen and mode (section 10.4, "Collecting and ordering items"). **Never navigate by screen position.** No "nearest control in that direction" search, no arrows that follow the visual layout, no list sorted by x/y, not even as a fallback for when the game's own navigation does not move; a game's controller navigation graph is laid out for the eye too and is not an order to adopt. Build the order from **information and relationships** (what each control is, what it belongs to, what it acts on), as a hierarchy that makes sense read aloud: the screen's choices, then the actions on the chosen one, then leaving; an item's own sub-controls directly after that item; hover-only text is the description of its item, not a stop of its own; choosing an item moves focus to the action that confirms it. The symptom of getting this wrong: "every button is thrown on the screen", the player picks a character and cannot find the play button.
10. **Use the running game as an instrument.** You are allowed and expected to launch the game, attach debuggers, inspect and modify RAM, trace API calls and take screenshots (sections 1 and 5). Do not theorize for an hour about something a breakpoint answers in a minute. Launch it from its own executable rather than through Steam or another store launcher whenever the game allows it (5.1): launchers raise dialogs you cannot see or answer.
11. **Prefer scriptable, text-producing tools.** A Frida script, a headless Ghidra script, a `cdb` command file or a Python memory reader can be rerun, diffed and committed to `tools/`. A finding that exists only as clicks in a GUI is lost at the end of the session.
12. **Write down what you learn.** Maintain `CLAUDE.md` (architecture plus pitfalls), `PATCH_TARGETS.md` (verified hook targets), `SCREENS.md` (the inventory), for native games `STRUCTS.md` (memory layout) and, once the mod has audio cues, `CUES.md` (every cue, its meaning, its mapping and the genny-reloaded request behind it, 13.7). A future session starts with no memory of this one.
13. **Do not invent game facts in documentation or code comments.** If you did not read it in the decompiled source, the disassembly, a data file, or observe it in a log or debugger, it is a hypothesis; label it as one and verify it. Community wikis and format docs are leads, not facts, until checked against this build of the game.
14. **Keep the plan and the progress on disk.** A future session starts with no memory of this one, and the project takes many sessions.
    - `ROADMAP.md`: the plan. Milestones ordered so each is testable in the running game (foundation and speech first, then every text the game shows, menus, each gameplay mode, a full blindfold playthrough, release), each a checklist of concrete items, ticked `[x]` only when verified in game.
    - `STATUS.md`: read first in every session. "Current state" (what works and was verified in the running game, with date and session number; game build and loader/mod versions; where the test saves are; what is half-done) and "Next steps" in order. **Update both sections at the end of every session**, and whenever a milestone item changes state.
    - `PLAYTEST.md`: the coverage map and the log of playtest sessions (section 17).
    - Never mark something done because it compiled; done means exercised in the running game (rule 15).
15. **Play the game yourself, all of it.** You are the first tester. Drive the running game with screenshots and input (section 17), reach every screen, every mode and every edge case, and play it to its natural conclusion (or a long, representative session of an open-ended game, covering success and failure). Then do it again **blindfolded**: only the mod's keys and the game's keyboard bindings in, only the spoken-line log out. A feature nobody exercised in the running game is not done.
16. **Saves on the dev machine are disposable, as long as the change can be undone; players' saves are not.** Unless the user says otherwise, create, overwrite, edit and delete test saves freely, unlock and progress whatever testing needs (the game does not progress without unlocking things), and use debug commands or memory writes to reach rare states (section 17 depends on all of it). That is fine and recommended whenever the save can be restored or deleted later, or the game has several slots, or the game does not care that a tutorial is repeated. Copy a save before changing it, and keep a curated library of milestone saves outside the game folder. The only thing to avoid is a change nothing can undo: progression stored on a server or across the whole account that no save reset brings back. The *shipped* mod must never make a player's save depend on it: removing the mod leaves every save loadable.
17. **No obscure keys.** Any information that belongs to something the player can focus (a character on a select screen and that character's statistics, an item and its properties, a unit, a card, a setting and what it does) goes into the review buffers, readable with **Ctrl+Up** as soon as the thing is focused (section 11). Never give it a dedicated hotkey ("read strength", "read price", "read description"): the player cannot discover or remember a key per fact. Dedicated keys are reserved for **HUD information**, the standing state a sighted player reads off the screen during play without focusing anything (health in a fight, position in a race, ammo, the clock, money), and for actions.
18. **Mod settings live in the game's settings UI.** Never make players change settings with hotkeys or by editing files. If the mod can add a tab of its own to the game's options menu, it does; otherwise it adds a "<Mod> settings" entry to a menu the player already reaches (options, pause, main menu) that opens a settings screen built with the mod's normal navigation (section 16). A file on disk may *store* the settings; players never need to open it.
19. **Ship in every language the game supports.** Every string the mod speaks or shows comes from one localization table and follows the game's current language. English-only is acceptable during development; **a release never ships without the mod's strings in every language the game supports** (section 14).
20. **Read only what is relevant on screen.** When a screen opens, say its name, any message it is showing (a notification, a dialog's text, a tooltip, a hint, an error) and the focused item; never read every tab, option or control on it. The player discovers those by moving focus, as a sighted player discovers them by looking. Notifications, tooltips and help messages that appear on screen are relevant and are read when they appear.
21. **Every cue sounds where its thing is, relative to the player's character.** A thing on the character's left sounds on the left, one straight ahead sounds centred, one behind sounds behind (muffled), and pitch, volume or repetition rate say how close it is. Never pan a cue to the side the player should walk or dodge to, never push a nearly centred thing to one side to make the direction "clearer", and never add a dead zone that centres something that is off to one side: the player hears where things are and decides where to go. A guidance beacon is fine when it is itself a place (a waypoint, the next point of a path, the spot where a ball will land) and sounds from that place. Steering the player is an assist's job (autowalk, auto-dodge), never the sound mapping's. (BALL x PIT, 2026-11-16: a "guide pan" that put walk-to cues on the side to go to and hazard warnings on the side to step to was what the user called "the summary of all the mistakes".) The racing skill's Steering Guide (game-mod-racing), with its normal and inverted modes, is a deliberate, user-approved exception (2026-12-01) and stays inside that skill.
22. **Information is not an assist; assists are opt-in and disclosed.** Anything that changes how the game plays (auto-aim or lock-on beyond the game's own, slow motion, autopilot, auto-walk, auto-battle, reduced difficulty, damage changes) is off by default or explicitly chosen by the player, configurable, and listed honestly in the README. Prefer the game's *own* options (difficulty, auto-pause, a turn-based toggle) over mod-side changes. Speech and previews are information and always on. Audio cues are on by default where they carry information the player needs during play (real-time play), and opt-in through the recommended preset in menu-driven and turn-based games (13.7).
23. **Ask the engine; never reimplement the game's rules or geometry.** Pathfinding, navmesh or tile grid, raycasts and line of sight, hit-chance and damage previews, movement-cost previews, area targeting, legality ("can this character use this item now", "is this a valid drop"): call the game's own queries, the same ones its UI uses.
24. **Build on the game's own accessibility, do not fight it.** Some games ship accessibility features of their own: menu narration, text-to-speech, audio cues, audio description. Find them first (section 2). Where they exist and work, make them easy to turn on and fill only the gaps; never play a second, different cue for the same thing on top of the game's own, and never let the mod and the game's narration read the same focus change (8.1). Where they exist but miss screens, modes or information, the mod covers exactly those.
25. **Offline first.** Until the offline game is done (section 19), the mod detects online and multiplayer sessions and goes completely inert there: no hooks acting, no cues, no assists. Local play on one machine (couch versus or co-op) is offline. Once the offline game is done, online play can be looked at with the user, game by game. Anti-cheat is never touched (section 1).
26. **Describe what happens on screen.** Where the game has clear scenes or cinematics (cutscenes and videos, story scenes, visual novel and adventure scenes, set pieces and scripted events), the mod describes them the way audio description does for film: where the scene is, who is in it, what they do and what changes, spoken in the gaps between voiced lines, so the blind player gets the immersion and the story a sighted player takes from the picture. Write the descriptions by **looking at the game's own assets** (backgrounds, event images, sprites, frames of its videos, cutscene timelines) **and at screenshots** of the running game, whenever the material can be seen; ground every detail in what was seen (rule 13). This applies in every genre that has such scenes, and is on by default. How: 13.9 (game-mod-narration).

## 1. What you may do on this machine

The user owns this machine and a legitimate copy of the game, and the mod is single-player accessibility work. Within that:

**Allowed without asking each time**

- Launch (from its executable where possible, 5.1), drive and close the game. Take screenshots of it. Read its logs, config and save files.
- Install analysis tools in user scope (`scoop`, `winget`, `pip`, `dotnet tool`, `cargo install`). Say what you installed and why; record it in `CLAUDE.md`.
- Attach debuggers to the game, set breakpoints, single-step, dump memory.
- Read and write the game's process memory; inject DLLs and scripts (Frida, your own) into the game process.
- Patch **copies** of game binaries and data files for experiments.

**Ask first**

- Anything that needs administrator rights, installs a driver or kernel component, changes system-wide settings, or disables a security feature (Defender exclusions, DEP, signature enforcement).
- Installers that are known to bundle third-party offers (the Cheat Engine installer at `S:\games\software\CheatEngine751P.exe` is one): never run these silently; walk through them with the user.
- Modifying the game's install in place (replacing the original exe or DLLs rather than adding files). **Back up first, always**: copy any file you will overwrite to a dated folder outside the install before the first experiment.
- Installing community frameworks into the user's game (script extenders, mod loaders, mod managers, console unlockers, content managers): say what each one changes (achievements, save compatibility, breakage on game updates).
- Save files: unless the user says otherwise, saves on the dev machine are **disposable test material** (create, overwrite, edit, unlock, delete freely) as long as the change can be undone (rule 16). Keep a curated milestone library outside the game folder so it survives cleanups and reinstalls. Ask before anything that cannot be undone, such as progression stored on a server or across the account.
- Compatibility wrappers and shims that change how the game renders or runs (section 5.1).

**Not allowed**

- Defeating or touching anti-cheat, ever.
- Acting in an online or multiplayer session before the offline game is done (rule 25); after that, only as agreed with the user for that game.
- Shipping development helpers (teleport, spawn, invincibility, time freeze, state manufacture) in the release build. They are essential for testing (section 17) and belong behind a compile-time debug flag.
- Cracking or redistributing copy protection. If the game will not start because of legacy disc DRM (old SafeDisc/SecuROM drivers are blocked on modern Windows), stop and tell the user; how to obtain a working legitimate build is their decision.
- Shipping game code, decompiled source, extracted assets or patched game binaries. The release contains only the mod's own files (section 19). Keep extracted material gitignored or outside the repo.

**Hygiene**: never leave the game, a debugger, or an injected helper running at the end of a task. Record the PID when you launch and clean up by PID.

### Genre additions to section 1

The genre skills extend this topic. When the game fits a genre, read these too (the genre wins where it differs).

| Genre | Sections | Read |
|---|---|---|
| rpg | 1 What you may do on this machine | [recon-and-architecture.md](../game-mod-rpg/references/recon-and-architecture.md) |
| shooter | 1 What you may do on this machine | [recon-and-architecture.md](../game-mod-shooter/references/recon-and-architecture.md) |
| fighting | 1 What you may do on this machine | [recon-and-re.md](../game-mod-fighting/references/recon-and-re.md) |
| racing | 1 What you may do on this machine | [recon-and-tools.md](../game-mod-racing/references/recon-and-tools.md) |
