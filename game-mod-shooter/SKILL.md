---
name: game-mod-shooter
description: Genre skill for accessibility mods of real-time 3D action games: shooters, open worlds with missions, on-foot navigation, combat, driving. Use with game-mod-core for action, shooter and open-world games, and for 3D free roam in other genres.
---

# Real-time 3D action

> Load **game-mod-core** first. This skill adds what is specific to real-time 3d action; where it says something different from a base skill, this skill wins. Plain section numbers (section 14, 14.5) point into this skill (map below); "base §10.4" points into the base skills and "core rule N" to the rules (both mapped in game-mod-core). Read only the files the task needs.

This skill is for a **blind accessibility mod for a real-time 3D action game on PC**: third- or first-person shooting, driving, on-foot exploration, usually in a large open world with missions, where the work starts with reverse engineering the executable or with a community script hook. It is distilled from shipped screen reader mods and from the blind accessibility features of commercial action and racing games, but it deliberately contains **no game-specific facts**: every scripting function, coordinate convention, weapon, vehicle and key binding for the target game must be discovered by you, from the game itself. **[managed]** and **[native]** are used as in game-mod-core.

The goal is: **a blind player can start the game, find their way through the world, fight, drive, complete the story to the credits (and keep playing the open world afterwards), and use every screen in between without sighted help.**

In a menu-driven game, speech is enough. In a real-time 3D game it is not: a sighted player continuously knows where things are, where the road goes, and whether the crosshair is on the enemy, and acts on it within a fraction of a second. The mod therefore has **three output channels** that work together, and deciding which one carries each piece of information is the central design task:

| Channel | Carries | Speed |
|---|---|---|
| **Speech** (Prism, base §8) | *What* and *why*: names, state, objectives, instructions, events | Slow: one item at a time, one to three seconds each |
| **Audio cues** (base §13.7, section 10) | *Where* and *how much*: direction, distance, height, aim error, lane position, imminent danger | Fast: tens of milliseconds, several at once, continuous |
| **Review keys and buffers** (base §11, sections 7 and 9) | Everything else, on demand | Player-paced |

Rule of thumb: **if the information is about where something is, or changes faster than about once a second, it is a cue; if it has words in it, it is speech.**

## 0. Rules for action games

core rules 1 to 26 apply; this is real-time play, so audio cues are on by default (core rule 22). These are added:

- **G1. Every mode of play** (core rule 2), in action-game terms: phone/radial menus, mission results, death and arrest screens count among the screens; on foot, aiming, in cover, swimming, every vehicle class, falling/parachuting and cutscenes among the modes (section 4).
- **G2. Review features never change game state** (core rule 7). Scans, object browsers, the map review cursor and status keys only read; they never move the player, the camera, the waypoint or the clock. Facing a target, lock-on, setting a waypoint and autopilot are actions on keys of their own.
- **G3. Use the engine's own spatial queries** (core rule 23). Raycasts, navmesh paths, the road network, the GPS route, entity pools, map markers and AI tasks all exist inside the game already. Call them; never reconstruct level geometry or write your own pathfinder over data you scraped.
- **G4. Write down what you learn** (core rule 12), including coordinate conventions in `CLAUDE.md`, scripting functions in `PATCH_TARGETS.md` and play modes in `SCREENS.md`.
- **G5. Play the game yourself, all of it** (core rule 15): finish the story to the credits and keep playing the open world afterwards.
- **G6. No obscure keys** (core rule 17), in action-game terms. Things the player can focus: a weapon in a loadout, shop or selection wheel and its statistics, a perk or upgrade, a character on a select screen, a vehicle in a garage or dealership and its performance figures, a clothing item, a setting and what it does; never a dedicated hotkey ("read damage", "read top speed", "read description") for their facts. **HUD information**: health, armor, weapon and ammo, the current objective, wanted level, position and markers on the minimap, speed in a vehicle. Actions: face target, scan, autopilot.
- **G7. Read only what is relevant on screen** (core rule 20): help popups, context prompts and objective messages that appear on screen are relevant and are read when they appear (9.4).

## Section map

Every section of this genre skill, the file it is in, and the base skill it extends. When working on a feature, read the genre files that extend that feature's base skill.

| Section | Topic | File | Extends |
|---|---|---|---|
| 0 | Rules for action games | this file | the core rules |
| 1 | What you may do on this machine | [recon-and-architecture.md](references/recon-and-architecture.md) | game-mod-core (base §1) |
| 2 | Reconnaissance | [recon-and-architecture.md](references/recon-and-architecture.md) | game-mod-reverse-engineering |
| 3 | Static extraction | [recon-and-architecture.md](references/recon-and-architecture.md) | game-mod-reverse-engineering |
| 4 | Screen inventory | [recon-and-architecture.md](references/recon-and-architecture.md) | game-mod-core (base §6) |
| 5 | Mod architecture | [recon-and-architecture.md](references/recon-and-architecture.md) | game-mod-architecture |
| 6 | Speech | [recon-and-architecture.md](references/recon-and-architecture.md) | game-mod-speech |
| 7 | Review buffers | [buffers-and-input.md](references/buffers-and-input.md) | game-mod-review-buffers |
| 8 | Input | [buffers-and-input.md](references/buffers-and-input.md) | game-mod-input |
| 9 | Gameplay foundations | [gameplay-foundations.md](references/gameplay-foundations.md) | game-mod-gameplay |
| 9.6 | Cinematic narration | [gameplay-foundations.md](references/gameplay-foundations.md) | game-mod-narration |
| 10 | Audio cues | [audio-cues.md](references/audio-cues.md) | game-mod-audio-cues |
| 11 | Navigation assistance | [navigation-assistance.md](references/navigation-assistance.md) | game-mod-gameplay, game-mod-audio-cues |
| 12 | Combat | [combat.md](references/combat.md) | game-mod-gameplay |
| 13 | Driving and other vehicles | [driving.md](references/driving.md) | game-mod-gameplay |
| 14 | Text pipeline, keywords, localization | [text-help-config.md](references/text-help-config.md) | game-mod-localization |
| 15 | Help system | [text-help-config.md](references/text-help-config.md) | game-mod-settings-help |
| 16 | Configuration | [text-help-config.md](references/text-help-config.md) | game-mod-settings-help |
| 17 | Test and debug loop, and playtesting | [playtesting-and-done.md](references/playtesting-and-done.md) | game-mod-playtesting |
| 18 | Pitfalls checklist | [playtesting-and-done.md](references/playtesting-and-done.md) | game-mod-core (base §18, §19) |
| 19 | Definition of done | [playtesting-and-done.md](references/playtesting-and-done.md) | game-mod-core (base §18, §19) |

Before calling a milestone done, check [references/playtesting-and-done.md](references/playtesting-and-done.md) (this genre's pitfalls and definition of done) together with the base skills' pitfalls (game-mod-core, references/definition-of-done.md).
