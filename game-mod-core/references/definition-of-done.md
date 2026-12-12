# Definition of done and pitfalls audit (base §19, §18)

Part of **game-mod-core**. Numbers are sections of the base playbook (map in game-mod-core); "rule N" is a core rule.

## 19. Definition of done

- [ ] Every row in `SCREENS.md`, screens and play modes alike, is **verified**. Every row of the coverage map and edge-case matrix in `PLAYTEST.md` has a screenshot, a speech excerpt and a verdict.
- [ ] A **blindfold run** (mod keys and speech log only) covers the whole game from the main menu to its natural conclusion (or a long, representative session of an open-ended game), success and failure states included, in milestone chunks, with every finding fixed or recorded as a known issue.
- [ ] `ROADMAP.md` and `STATUS.md` are current and agree with what was verified in the running game.
- [ ] The game is playable from launch to its natural conclusion (or a long, representative session of an open-ended game, covering success *and* failure states) with the monitor off.
- [ ] Every hover-only, icon-only, color-only, animation-only or position-only piece of information has a keyboard path or an announcement.
- [ ] Every interactive element announces name, role-relevant state and value.
- [ ] No double actions: claimed keys never reach the game.
- [ ] No mouse needed anywhere: every click, right-click, hover, drag, context menu and world interaction has a keyboard path, and no cinematic or prompt waits on an input the keyboard cannot produce.
- [ ] What Enter acts on is always the item that was last announced; illegal targets and unavailable actions are labelled as such, with the reason when the game has one.
- [ ] No arrow key is ever answered with silence, and screens without a dedicated handler still get the generic fallback.
- [ ] No phantom announcements during previews, targeting or placement.
- [ ] Buffers: Events fills during play; object buffers fill on focus; all clear on screen change.
- [ ] No obscure keys: every fact about a focusable thing is reached with Ctrl+Up after focusing it; dedicated keys exist only for HUD information and actions.
- [ ] Every mod setting is changed in the game: a tab in the game's options when possible, otherwise a mod settings screen reachable from the game's menus. No setting needs a hotkey or a file edit.
- [ ] The mod's strings exist in **every language the game supports**, with no missing keys, and each language was checked in the running game.
- [ ] Screens open with their name, any message they show and the focused item only; notifications, tooltips and hints are read when they appear.
- [ ] F1 help exists and is accurate for every screen and mode.
- [ ] Works with at least NVDA and with no screen reader (TTS fallback); recovers if the screen reader starts after the game.
- [ ] Log is free of hook failures and recurring exceptions; an unsupported game build is detected, announced and left unhooked.
- [ ] The mod works when the game is started the way players start it (through Steam or its store launcher), not only from the exe as in development.
- [ ] Every audio cue is in the audio glossary and `CUES.md`, follows the single mapping (13.7), and can be disabled by family. Real-time speech never arrives stale; nothing that needs repeating every second relies on speech.
- [ ] Every cutscene, video, story scene and set piece the game has is described (rule 26, 13.9): written from the assets or screenshots, listed in `NARRATION.md` with its source, spoken in the gaps between voiced lines, in every language the mod ships.
- [ ] Every assist is off by default or explicitly chosen, and listed in the README (rule 22). The game's own accessibility features are documented in the README along with how the mod complements them (rule 24).
- [ ] Removing the mod leaves every save loadable. No development helper is present in the release build.
- [ ] The mod is inert in online and multiplayer sessions, unless online support was agreed with the user after the offline game was done (rule 25).
- [ ] `CLAUDE.md`, `PATCH_TARGETS.md`, `SCREENS.md`, `STRUCTS.md` (native), `CUES.md` (if the mod has cues) and a player-facing README (supported game version(s), any compatibility setup the game itself needs, install steps, full key list including the gamepad layout if supported, the cue list, the assists, where the in-game settings are) are current. RE scripts are in `tools/` and rerunnable.
- [ ] Release bundle: mod loader or proxy DLL + mod binaries + `prism.dll` (+ `SpeechHost.exe` for 32-bit games) with Prism's `LICENSES` and `NOTICE`, plus the cue files and the audio libraries' license texts if the mod has cues; **no game code, assets (including the game's own sound files), decompiled source or patched game executables**. Frameworks the player installs themselves are linked, not redistributed unless their licenses allow it. Install is "copy these files into the game folder"; uninstall is "delete them".

## Pitfalls audit

Before a milestone or the release is called done, go through the **Pitfalls** section of every base skill the mod touches (for a release, all of them), then the genre skill's pitfalls file:

- game-mod-reverse-engineering, game-mod-architecture, game-mod-speech, game-mod-ui-navigation, game-mod-review-buffers, game-mod-input, game-mod-settings-help, game-mod-localization, game-mod-gameplay, game-mod-audio-cues.
- The project-wide ones are below.

### Project-wide pitfalls (from base §18)

- Mod data written into saves (new stats, items, scripted state); saves broken when the mod is removed.
- Development helpers (teleport, spawn, invincibility, state manufacture) shipped in the release build.
- The mod and the game's own narration both reading the same focus change; a mod cue played on top of the game's own cue for the same thing.

## Genre additions

The genre skills extend this topic. When the game fits a genre, read these too (the genre wins where it differs).

| Genre | Sections | Read |
|---|---|---|
| roguelike | 11 Pitfalls checklist; 12 Definition of done | [testing-and-done.md](../../game-mod-roguelike/references/testing-and-done.md) |
| rpg | 23 Pitfalls checklist; 24 Definition of done | [playtesting-and-done.md](../../game-mod-rpg/references/playtesting-and-done.md) |
| shooter | 18 Pitfalls checklist; 19 Definition of done | [playtesting-and-done.md](../../game-mod-shooter/references/playtesting-and-done.md) |
| fighting | 22 Pitfalls checklist; 23 Definition of done | [pitfalls-and-done.md](../../game-mod-fighting/references/pitfalls-and-done.md) |
| racing | 22 Pitfalls checklist; 23 Definition of done | [pitfalls-and-done.md](../../game-mod-racing/references/pitfalls-and-done.md) |
