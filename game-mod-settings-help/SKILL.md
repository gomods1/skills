---
name: game-mod-settings-help
description: Mod settings inside the game's own options menu, and F1 context help, for game accessibility mods. Use when adding or changing mod settings, presets, key rebinding or help text.
---

# Mod settings and help

> Part of the game-mod skills. Load **game-mod-core** first: it holds the rules, the permissions and the map of every section. Numbers such as 10.4 or "section 11" are sections of the base playbook (that map says which skill holds them); "rule N" is a core rule. Each section keeps its number in its heading, so a reference can be found with a search for `## 10.4` or `### 10.4`.

Rule 18: mod settings live in the game's settings UI, never on hotkeys or in a file the player edits.

## 15. Help system

- `IHelpContext { ContextId, ContextName, Priority, IsActive(), GetHelpText() }`, one per screen or mode. `HelpSystem` picks the highest-priority active context; modes outrank screens (targeting > gameplay; dialog > everything).
- `ScreenStateTracker.CurrentScreen` (set by every screen hook) is the default `IsActive()` input; mod modes check their own state.
- F1 opens a **browsable list**: help text split into entries, Up/Down read one at a time, F1/Enter/Escape close. While open, all input routes to it and suppression keeps those keys from the game.
- Every screen and play mode in `SCREENS.md` needs a help context. Help text lists the *game's* keys for that screen as well as the mod's, and names the cues active in that mode with a pointer to the audio glossary (13.7).
- Each screen's open announcement ends with a one-line hint for first-time users; make hints suppressible through verbosity.

## 16. Configuration

Settings: verbosity level, every hotkey, braille on/off, per-category announcement toggles, speech terseness and the speech-rate factor for the scheduler (13.8), whether urgent messages may interrupt, every cue family's enable and volume and the recommended preset (13.7), stereo or HRTF, every assist (rule 22), tutorial hints, language override. **Players change them inside the game, never with hotkeys and never by editing a file** (rule 18). Group the mod's settings into sections (speech, cues, assists, keys, …) rather than one long list.

1. **A tab in the game's own settings UI** whenever the mod can create one: find how the options screen builds its tabs and controls (section 4.5), and add a "<Mod>" tab made of the game's own slider, toggle and dropdown controls, so it looks, sounds and navigates like the rest of the options and works for sighted helpers too.
2. Only if the options screen cannot host a tab: a **"<Mod> settings" entry** in a menu the player already reaches (the options menu, the pause menu, the main menu) that opens a mod screen built on the navigation layer (10.4), with the same key grammar and control announcements as every other screen. [extender] An in-game settings panel that the extender or a community mod-config framework already provides counts as option 1 only if it lives inside the game's own options menu; otherwise it ranks here, and only when it is keyboard-reachable and the mod can read it.
3. Every setting announces its label, role, current value and how to change it (10.4 table), its help line goes in its details buffer, and changes apply immediately (no reload, no restart unless the game itself requires it, and then say so).
4. Settings labels and option names are mod strings: localized like everything else (section 14).
5. Persist to the mod loader's config, a file next to a native mod, or [extender] the extender's per-mod settings or a file next to the native half. That file is storage: tolerate bad values with a logged warning and a default, but never document it as the way to configure the mod. The README describes where the settings tab is.

## Genre additions

The genre skills extend this topic. When the game fits a genre, read these too (the genre wins where it differs).

| Genre | Sections | Read |
|---|---|---|
| roguelike | 9 Configuration | [menus-and-ui.md](../game-mod-roguelike/references/menus-and-ui.md) |
| rpg | 20 Help system; 21 Configuration | [audio-text-config.md](../game-mod-rpg/references/audio-text-config.md) |
| shooter | 15 Help system; 16 Configuration | [text-help-config.md](../game-mod-shooter/references/text-help-config.md) |
| fighting | 12.4 Mod settings | [input.md](../game-mod-fighting/references/input.md) |
| racing | 19 Configuration | [config-and-text.md](../game-mod-racing/references/config-and-text.md) |

## Pitfalls (from base §18)

- Settings changed by hotkeys or by asking the player to edit a config file, when the game's options screen could host a mod tab.
