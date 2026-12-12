---
name: game-mod-gameplay
description: Gameplay accessibility patterns: state cache, events, previews, floods, turn-based targeting, board and map review, real-time worlds (object browser, world cursor, build modes, pause). Use for the playing part of any game, and for management, simulation, strategy, puzzle, card, board or adventure games.
---

# Gameplay patterns

> Part of the game-mod skills. Load **game-mod-core** first: it holds the rules, the permissions and the map of every section. Numbers such as 10.4 or "section 11" are sections of the base playbook (that map says which skill holds them); "rule N" is a core rule. Each section keeps its number in its heading, so a reference can be found with a search for `## 10.4` or `### 10.4`.

## 13. Gameplay

Menus are the easy part. This section is about the part of the game where the playing happens. Identify which patterns the target game uses (usually more than one) and build the matching pieces.

### 13.1 Common to every genre

- **StateCache**: locate the game's managers and roots once per session/level (in Unity via a screen component's private fields, a service locator, or `FindObjectOfType`; in native games through static roots, 5.2), cache handles, and invalidate on exit. Give it an `IsInGameplay` flag driven by verified start/stop hooks, and **confirm the stop hook actually fires**; otherwise gameplay keys stay live on the next menu.
- **Readers** per domain, each returning a `FocusReadout`.
- **Event announcements** for everything a sighted player would notice happening without asking: state changes of the things they control, arrivals and departures, successes and failures, notifications and their text, time milestones, warnings. Every one goes through `LogEvent`.
- **Phantom events**: if the game previews outcomes by running real logic, every event hook checks the preview flag and stays silent. Centralize this in one `PreviewModeDetector`.
- **Floods**: coalesce bursts ("3 enemies take 5 damage"; "5 items added"), rate-limit repeating conditions (a meter that stays critical should be announced on crossing the threshold and then at a slow interval, not every tick), and keep raw per-event lines in the buffer.
- **Priorities**: distinguish *urgent* (danger, failure imminent, a prompt that pauses the game), *normal* and *ambient*. Verbosity settings drop ambient first. Urgent is the only category that may ever be allowed to interrupt, and only by explicit user configuration.
- **Internal names mislead.** Enums, indices and team/side names are frequently the reverse of what the player sees. Verify by observation, then document the mapping once.
- **Frame budget**: entity scans, raycasts and path queries are expensive. Spread them over frames (round-robin a slice of the work per frame), cache results with a timestamp, run path queries asynchronously where the engine offers it, and measure the mod's cost per frame (target well under a millisecond). A stutter caused by the mod is worse for a blind player than for anyone else: it desynchronizes cues from the world.

### 13.2 Discrete and turn-based play (cards, tactics, board, puzzle)

- Readers for each zone (hand, board rows/lanes/tiles, piles, enemy intents), in a *consistent, documented* order.
- **Targeting mode**: when an action needs a target, arrows or number keys move between valid targets, announcing each (name, stats, position, previewed outcome if the game computes one), Enter confirms, Escape cancels. Drive the game's *own* selection/confirm methods. Poll game state while targeting, because the game changes the selected target by itself.
- **Board review cursor**: a virtual, read-only cursor over the play area. Re-read game state on every key press so it never goes stale. Auto-close when targeting starts, when the screen changes, and when the encounter ends.
- Turn/phase announcements, and an end-of-turn summary where event volume is high.

### 13.3 Real-time worlds with a camera (simulation, management, strategy, life sim, city builder, RPG overworld)

In [references/real-time-worlds.md](references/real-time-worlds.md): pause and game speeds, the command function instead of the click, the object browser, interaction lists, the world cursor, orientation helpers, the camera, controlled-entity status, several controllable entities, build, edit and placement modes, pathing failures, notifications and timed prompts, non-verbal channels, cues. Read it for any game where a sighted player watches a scene and clicks into it.

### 13.4 Real-time action

If success depends on reaction to visual events, speech is too slow on its own. Convert the telegraph to an **early, distinct sound** (13.7), keep speech for state (13.8), and offer assist options (slow-down, auto-aim, generous timing) behind config, off by default and stated honestly in the README (rule 22). Discuss with the user before building assists: they are a design decision, not a technical one.

### 13.5 Map / progression review

A virtual cursor over the map's nodes or regions without moving the real selection. Build the list from the **live map UI first** (it reflects exactly what a sighted player sees) and fall back to state data when the UI is not loaded. Say what each node is, whether it is reachable, and what leads to it.

### 13.6 to 13.9

Cinematic narration (13.6) and scene and cinematic description (13.9, required where the game has scenes or cinematics, rule 26): game-mod-narration. Audio cues (13.7): game-mod-audio-cues. Speech timing in real time (13.8): game-mod-speech.

## Genre additions

The genre skills extend this topic. When the game fits a genre, read these too (the genre wins where it differs).

| Genre | Sections | Read |
|---|---|---|
| roguelike | 7 Battle and map review | [battle-and-map.md](../game-mod-roguelike/references/battle-and-map.md) |
| rpg | 12 Gameplay foundations | [gameplay-foundations.md](../game-mod-rpg/references/gameplay-foundations.md) |
| rpg | 13 Characters, party and progression; 17 Inventory, equipment, trade and loot | [party-and-inventory.md](../game-mod-rpg/references/party-and-inventory.md) |
| rpg | 14 Dialogue and narrative | [dialogue.md](../game-mod-rpg/references/dialogue.md) |
| rpg | 15 Exploration | [exploration.md](../game-mod-rpg/references/exploration.md) |
| rpg | 16 Combat | [combat.md](../game-mod-rpg/references/combat.md) |
| shooter | 9 Gameplay foundations | [gameplay-foundations.md](../game-mod-shooter/references/gameplay-foundations.md) |
| shooter | 11 Navigation assistance | [navigation-assistance.md](../game-mod-shooter/references/navigation-assistance.md) |
| shooter | 12 Combat | [combat.md](../game-mod-shooter/references/combat.md) |
| shooter | 13 Driving and other vehicles | [driving.md](../game-mod-shooter/references/driving.md) |
| fighting | 13 Fight foundations | [fight-foundations.md](../game-mod-fighting/references/fight-foundations.md) |
| fighting | 15 Moves, notation and learning; 16 Training mode | [moves-and-training.md](../game-mod-fighting/references/moves-and-training.md) |
| fighting | 17 Modes around the fight; 18 Boxing and MMA sims [boxing]; 19 Assists | [modes-and-assists.md](../game-mod-fighting/references/modes-and-assists.md) |
| racing | 13 Race foundations | [race-foundations.md](../game-mod-racing/references/race-foundations.md) |
| racing | 15 Co-driver and spotter | [codriver-spotter.md](../game-mod-racing/references/codriver-spotter.md) |
| racing | 16 Driving assists; 17 Modes around the race; 18 Motorcycles, trucks, and other vehicles | [assists-modes-vehicles.md](../game-mod-racing/references/assists-modes-vehicles.md) |

## Pitfalls (from base §18)

- Preview/simulation firing event announcements.
- Internal naming reversed relative to what the player sees.
- Threshold conditions announced every tick instead of on crossing.
- Driving gameplay through screen-coordinate clicks when a command function exists.
