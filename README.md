# gomods1 skills

Claude Code skills for building **screen reader accessibility mods that make PC games playable by blind players**: any genre, any engine, including old native games that need reverse engineering first.

They are the playbook that used to be `START_HERE.md` plus the `template_*.md` genre files, split so that a session loads only what the task needs: the core rules always, then the skill for the phase or feature at hand (reverse engineering, speech, keyboard navigation, audio cues, ...) and the genre skill when one fits.

## Skills

**Core**: load first for any mod work.

| Skill | Covers |
|---|---|
| `game-mod-core` | Rules, what may be done on the machine, workflow, skill map, screen inventory, definition of done and pitfalls audit |

**Topics**: load per phase or feature.

| Skill | Covers |
|---|---|
| `game-mod-reverse-engineering` | Reconnaissance, toolbox, static extraction, dynamic analysis |
| `game-mod-architecture` | Project layout, threads, loaders and injection, Harmony, detours, script extenders |
| `game-mod-speech` | Prism speech wrapper, bindings, the 32-bit bridge, real-time speech scheduling |
| `game-mod-ui-navigation` | Focus and text extraction, the keyboard navigation layer and its key grammar |
| `game-mod-review-buffers` | Concise focus, details and review buffers on Ctrl+arrows |
| `game-mod-input` | Reading and suppressing keys, the key set, gamepads |
| `game-mod-settings-help` | Mod settings in the game's options, F1 help |
| `game-mod-localization` | Text cleanup pipeline, keywords, shipping in every language |
| `game-mod-gameplay` | Gameplay patterns: events, targeting, review cursors, real-time worlds, map review |
| `game-mod-narration` | Audio description of scenes, cutscenes and cinematics from the game's assets and screenshots (required where the game has them), cinematic narration |
| `game-mod-audio-cues` | Cue engine, generated cues, cue types, the single mapping, glossary and practice |
| `game-mod-playtesting` | Debug loop, playtest harness, coverage, edge cases, blindfold passes |

**Genres**: load when the game fits; a genre skill wins where it differs from a topic skill.

| Skill | Covers |
|---|---|
| `game-mod-roguelike` | Roguelikes and deckbuilders |
| `game-mod-rpg` | Role-playing games |
| `game-mod-shooter` | Real-time 3D action: shooting, on-foot exploration, driving, open worlds with missions |
| `game-mod-fighting` | Fighting games, boxing and MMA sims |
| `game-mod-racing` | Racing games of every kind |

Every topic skill ends with a **Genre additions** table pointing at the genre files that extend it, and every genre skill has a **section map** naming the topic skill each of its sections extends. That cross-index is how a session working on, say, audio cues in a racing game finds both halves.

## Layout and conventions

- `SKILL.md` holds the topic itself when it is short, or a routing table to `references/*.md` when it is long. References are one level deep and read only when needed.
- Sections keep the playbook's numbers in their headings (`## 11.`, `### 10.4`), so cross-references such as "(13.7)" or "section 11" can be found by searching. `game-mod-core` maps every number to its skill. "rule N" is a core rule. Inside a genre skill, plain numbers are that genre's own sections and "base §N" is a topic-skill section.

## Install

```powershell
./install.ps1
```

Creates a directory junction in `~/.claude/skills` for each skill, pointing back into this repo. Rerun it after adding a skill. Edits to the files here are live at once.
