# Coverage map, save library, edge-case matrix (base §17.2 to §17.4)

Part of **game-mod-playtesting**. Numbers are sections of the base playbook (map in game-mod-core); "rule N" is a core rule.

## 17.2 Coverage map

`SCREENS.md` lists what exists; the coverage map in `PLAYTEST.md` tracks what you have **exercised**:

- **Screens and modals**: every row opened, navigated end to end, every control operated at least once, closed every way it can close (confirm, cancel, Escape, the game closing it itself).
- **Modes**: every gameplay mode entered and left every way the game allows.
- **Places and routes**: every area, level, room type or map region the game has, and within each the spots a player must reach or use (exits, interactables, shops, hazards, dead ends). Each: reached with the mod's help only? announced correctly? interaction worked?
- **Content**: every mechanic, object type, character type, event type, unlock and ending the game has.
- **Edge cases**: the matrix below.

A row is covered when it has a screenshot, a speech-log excerpt and a verdict. Uncovered rows are the next session's route.

## 17.3 Save library

Saves on the dev machine are disposable as long as the change can be undone (rule 16), so use them aggressively: unlock and progress whatever testing needs, save before every risky step and reload on anything unexpected; keep a curated milestone library (`saves/NN_description` plus a note of build, state and purpose) outside the game folder: the start of the game, each chapter/level/season start, each shop or special screen, rare events, failure states about to happen, late game, the ending trigger. Use debug commands or memory writes (debug builds only) to manufacture rare states quickly, and note which states were manufactured: each major one must also be reached naturally at least once, because a manufactured state can hide a bug in how the game normally gets there.

## 17.4 Edge-case matrix

Test every item on every screen or mode where it applies. These are where blind players get stuck.

**UI (every game)**

- Empty lists, one-item lists, very long lists (scrolling, performance, "N of M").
- Disabled and locked controls, with and without a reason; unaffordable items; requirement not met.
- Modals on top of modals; modals that appear during gameplay; the game closing a screen by itself; screens that open while a mod mode (help, review cursor, browser) is open.
- Tooltips that exist only on hover; context menus with nested levels; tutorial text teaching mouse controls.
- Text fields: typing, editing, mod hotkeys inactive while typing.
- Alt-tab and focus loss, resolution and UI-scale changes, a controller plugged in mid-session (the game switching UI mode under the mod).
- Every language the game ships (at least a smoke pass): no raw keys or placeholders, no English-only rewrites breaking.

**Gameplay (genre-dependent; keep what applies, add what the game has)**

- Every way gameplay starts and ends: new game, load, success, failure, quit to menu, time running out.
- Every kind of object and action the game has, including unavailable actions (and whether the reason is spoken), actions refused by the game, and actions interrupted by an event.
- Bursts: many events in one frame (coalescing), long idle periods (nothing spoken that should be), thresholds crossed repeatedly.
- Pause and every game speed; features that must work while paused.
- Placement and targeting modes: invalid positions, cancel, the game ending the mode itself.
- World cursors and browsers in crowded, empty and multi-level scenes; objects appearing and disappearing while browsing.
- Timed prompts and notifications arriving while the player is in a menu or reading a buffer.
- Every cutscene, video and scene change: its description (13.9) spoken in the gaps, never over a voiced line, paused and skipped with the scene, dropped when stale; skipping a cutscene halfway.

**Robustness**

- Save and load in every mode; autosaves; loading a save made without the mod; loading a save made with the mod after removing it.
- Screen reader not running, started after the game, restarted mid-session; braille on.
- Game or loader version changing (the build gate announces it).
- The game started the way players start it (through Steam or its store launcher, with the mod installed as the README says), at least once per milestone, with the user available for any launcher dialog (5.1).
- Crash or hang in the middle of a mod mode; the mod recovers on relaunch.
