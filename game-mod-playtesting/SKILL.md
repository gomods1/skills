---
name: game-mod-playtesting
description: Testing and playtesting game accessibility mods in the running game: debug loop, harness (screenshots, SendInput, speech log, state probe), coverage map, saves, edge cases, sighted and blindfold passes. Use when testing, verifying or debugging a mod in game.
---

# Test and debug loop, and playtesting

> Part of the game-mod skills. Load **game-mod-core** first: it holds the rules, the permissions and the map of every section. Numbers such as 10.4 or "section 11" are sections of the base playbook (that map says which skill holds them); "rule N" is a core rule. Each section keeps its number in its heading, so a reference can be found with a search for `## 10.4` or `### 10.4`.

## 17. Test and debug loop, and playtesting

There are rarely automated tests for the game-facing part; the loop is build, deploy, launch, read the log, look at the screenshot, listen. Unit-test what does not need the game (text pipeline, buffers, sort order, config parsing, data-file parsers).

1. Build (auto-deploy into the game folder). For native mods, build Debug with symbols and keep the PDB; your crash handler's RVAs are useless without it.
2. **Launch the game yourself** (5.1), load a test save for the screen under test, and drive it. Check the mod log for hook failures and exceptions first.
3. Compare three things for every screen: a **screenshot** (what a sighted player sees), the **spoken-line log** (what a blind player heard), and the game state you read. Anything in the first that is not reachable through the second is a bug.
4. For an unreadable element, dump diagnostics on focus: the element's path in the UI tree, its class (RTTI name or managed type), its ancestors, and every field of the interesting object (reflection in managed code; a hex dump plus the `STRUCTS.md` overlay in native). Then go back to the extracted code with those names. Remove or gate the logging afterwards.
5. When behavior contradicts your model of the game, stop patching around it and **go measure** (5.2): a logging hook or a breakpoint settles it.
6. You cannot hear the output. The event log and mod log are your ears; ask the user to confirm what was actually spoken whenever timing, ordering, interruption or screen reader behavior matters. With no screen reader running, Prism falls back to a TTS backend, which is fine for smoke tests.
7. After any game crash during testing, determine whether the mod caused it (crash handler output, repro with the mod removed) before continuing. Record the cause in `CLAUDE.md` pitfalls.

### 17.1 Playtesting: drive the game yourself

A blind player will meet every screen, every rare state and every odd corner of the game. The only way to find the dead ends first is to **play the game yourself, completely**, twice: once *sighted* (screenshots) to map it, once *blindfolded* (mod output only) to prove it. Nothing is done because it compiled or because a unit test passed.

**The harness** (build it early, keep it in `tools/playtest/`, every piece a rerunnable script):

| Need | Implementation |
|---|---|
| **Eyes** | Capture of the game window only (`PrintWindow`, PowerShell `CopyFromScreen` on the window rect, or Python `mss`; GPU-rendered windows sometimes need desktop duplication instead of `PrintWindow`, so test both). Save as `shots/<session>/<nnnn>_<label>.png` (downscaled if large) and read them. A computer-use tool that screenshots and clicks is also fine when available. |
| **Hands** | `SendInput` with **scancodes** (raw-input, SDL and DirectInput games ignore posted messages and virtual keys), realistic hold times (30–80 ms) and gaps; absolute mouse moves in window coordinates for the sighted pass. Better still, the game's own functions, a console, [extender] the extender's key injection and console commands, or the mod's debug commands, which do not depend on window focus. Verify the game window is in front before any synthetic OS input. |
| **Ears** | The mod's spoken-line log and event log, tailed per step. Every step records "keys sent → lines spoken → screenshot". |
| **State probe** | A debug-build query answering the ground truth: current screen, mode, focused item, player/selection state, the numbers the screen shows. Assertions compare the mod's speech against it. |
| **Memory** | `PLAYTEST.md`: sessions (date, build, save used, route, findings with screenshot references) and the coverage map. |
| **Reset** | Load a named save or run a debug command sequence to return to a known state in seconds; kill by PID and relaunch on a hang; detect hangs automatically (no new frame or log activity for N seconds). |

Harness rules: never send keys unless the game window is verified to be in front; stop the script as soon as an unexpected screen appears instead of sending more keys into the unknown; log every key sent; clean up the game and helpers at the end.

### 17.2 to 17.4: coverage map, save library, edge-case matrix

In [references/coverage-and-edge-cases.md](references/coverage-and-edge-cases.md): what the coverage map tracks and when a row counts as covered, the milestone save library and manufactured states, and the edge-case matrix (UI, gameplay, robustness). Read it when planning a test route, filling `PLAYTEST.md`, or before a milestone.

### 17.5 Sighted pass, then blindfold pass

**Sighted pass (mapping)**: play with screenshots, using the mouse and keyboard as a sighted player would, to learn each screen and area, fill `SCREENS.md` and the coverage map, and log the mod's speech alongside. Every mismatch between the screenshot and the speech is a finding.

**Blindfold pass (proof)**: from a milestone save, play **using only the mod's keys and the game's keyboard bindings, and deciding only from the spoken-line log** (capture screenshots for the report, but do not look at them to decide). If the speech does not tell you what to do next, that is a bug, even when a screenshot would make it obvious. Record every point where information was missing, every silent key, every time Enter acted on something that was not announced. Afterwards, compare with the screenshots to explain each finding.

Order: sighted pass of a section → fixes → blindfold pass of the same section → fixes → next section, until **a chain of blindfold runs covers the whole game from the main menu to its natural conclusion (or a long, representative session of an open-ended game), success and failure states included**. Each chunk's run log goes into `PLAYTEST.md`.

### 17.6 Scenario checks and replayable routes

- **Scenario checks** from a debug key or command file, each a setup plus an expected result ("object known to be left of the controlled entity → described as left", "unaffordable item focused → says not enough", "preview shown → no event announced", "invalid placement → labelled invalid before confirming"). Rerun them after every change to the code they cover.
- **Replayable routes**: once a route works blindfolded, save it as a script (keys plus the expected speech and state per step) and rerun it after changes as a regression test. Wait on state, not on fixed sleeps.
- **Menu crawls**: from each screen handler, visit every item, activate every safe control (skip destructive ones such as delete save, quit, sell), log label, role and state, and diff against the previous run.
- Ask the user (or a blind tester) for their own monitor-off sessions at each milestone; what they report outranks your own blindfold findings.

## Genre additions

The genre skills extend this topic. When the game fits a genre, read these too (the genre wins where it differs).

| Genre | Sections | Read |
|---|---|---|
| roguelike | 10 Testing and playtesting | [testing-and-done.md](../game-mod-roguelike/references/testing-and-done.md) |
| rpg | 22 Playtesting | [playtesting-and-done.md](../game-mod-rpg/references/playtesting-and-done.md) |
| shooter | 17 Test and debug loop, and playtesting | [playtesting-and-done.md](../game-mod-shooter/references/playtesting-and-done.md) |
| fighting | 21 Playtesting | [playtesting.md](../game-mod-fighting/references/playtesting.md) |
| racing | 21 Playtesting | [playtesting.md](../game-mod-racing/references/playtesting.md) |
