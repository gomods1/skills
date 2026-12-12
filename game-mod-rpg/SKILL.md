---
name: game-mod-rpg
description: Genre skill for accessibility mods of RPGs and CRPGs: party, character creation, dialogue, exploration, turn-based or real-time-with-pause combat, inventory. Use with game-mod-core when the game is a role-playing game.
---

# Role-playing games

> Load **game-mod-core** first. This skill adds what is specific to role-playing games; where it says something different from a base skill, this skill wins. Plain section numbers (section 14, 14.5) point into this skill (map below); "base §10.4" points into the base skills and "core rule N" to the rules (both mapped in game-mod-core). Read only the files the task needs.

A playbook for an AI coding agent building a **blind accessibility mod for a PC role-playing game**: party-based or single-hero CRPGs, isometric or third-person, with exploration of a 3D or 2.5D world, branching dialogue, character building, inventory, and combat that is turn-based, real-time-with-pause (RTwP), or both. Any engine: Unity, Unreal, a proprietary engine with a community script extender, or an old native game with no modding support at all.

The goal is: **a blind player can create a character, explore the world, talk to everyone, fight every battle, manage the party and inventory, and finish the story to the credits without sighted help.**

An RPG is three games stacked on top of each other, and this skill borrows from the base skills and two other genre skills accordingly:

| Layer | What the sighted player does | Closest technique |
|---|---|---|
| **Menus and sheets** (inventory, character sheet, spellbook, journal, shops, level-up, character creation) | Reads dense panels, hovers tooltips, drags items | Screen inventory, focus reading, navigation layer, review buffers (base §6, 10, 11) |
| **Turn-based or paused combat** | Reads the battlefield, hovers enemies for hit chance, places area templates, spends action points | Targeting mode, board review cursor (base §13.2), phantom-event guard (base §13.1), action economy readouts (game-mod-roguelike, section "Battle") |
| **Exploration** in a 3D/isometric world | Sees the room, clicks where to walk, notices glinting items, doors, traps and NPCs, follows the quest marker | Spatial foundations, path guidance, scan and entity browser (game-mod-shooter, sections "Spatial foundations" and "Navigation assistance"), audio cues (base §13.7) |

Dialogue sits across all three and is the heart of most RPGs; it gets its own section (14).

**[managed]**, **[native]** and **[extender]** are as defined in game-mod-core. For a modern CRPG, whether a community script extender exists (base §2) is often the single most important reconnaissance question.

## 0. Rules for RPGs

core rules 1–25 apply. In RPGs they also cover:

- **core rule 2**: level-up, dice or skill-check overlays, reaction/interrupt prompts, rest and camp screens, death and game-over screens all count among the screens; exploration, dialogue, combat, stealth, trading, crafting, world-map travel and cutscenes among the play modes (section 6).
- **core rule 7**: the battlefield review cursor, the world cursor, the scan, the entity browser and the map review only read. Walking there, facing that and casting at that are actions on keys of their own.
- **core rule 8**: tooltips, portraits and their status icons, health bars over heads, the glint on a lootable item, the red outline of a hostile, the path line and its cost, the colored text in dialogue options, the minimap.
- **core rule 9**: RPGs are overwhelmingly mouse-first (click to move, hover to inspect, drag to equip, right-click for context menus). A controller mode, if the game has one, is often the best starting point (tier B).
- **core rule 14**: a full RPG takes many sessions. Milestones, for example: M0 foundation and speech, M1 every text the game shows, M2 menus and screens, M3 character creation, M4 dialogue, M5 exploration, M6 combat, M7 inventory/trade/progression, M8 full blindfold playthrough, M9 release.
- **core rule 17**: the things the player can focus include a party member and that member's stats, equipment, skills and approval; an item and its properties; an ability; a quest and its details; a class on the creation screen. No "read strength", "read armor class" or "read item value" keys. The **HUD information** that does get keys: the party's HP and resources in combat, whose turn it is, gold, area and time of day, the active objective.
- **core rule 22**: assists here include auto-battle, forced turn-based mode, reduced difficulty, auto-loot and auto-walk; prefer the game's own options (difficulty, auto-pause settings, a turn-based toggle). Exploration is real-time play, so its cues are on by default; in menus, dialogue and turn-based combat they are opt-in.
- **core rule 23**: the queries an RPG offers include pathfinding, the navmesh or tile grid, line of sight, hit-chance, damage and movement-cost previews, area-of-effect targeting, and "can this character use this item or skill now".

## Section map

Every section of this genre skill, the file it is in, and the base skill it extends. When working on a feature, read the genre files that extend that feature's base skill.

| Section | Topic | File | Extends |
|---|---|---|---|
| 0 | Rules for RPGs | this file | the core rules |
| 1 | What you may do on this machine | [recon-and-architecture.md](references/recon-and-architecture.md) | game-mod-core (base §1) |
| 2 | Reconnaissance | [recon-and-architecture.md](references/recon-and-architecture.md) | game-mod-reverse-engineering |
| 3 | Toolbox | [recon-and-architecture.md](references/recon-and-architecture.md) | game-mod-reverse-engineering |
| 4 | Static extraction | [recon-and-architecture.md](references/recon-and-architecture.md) | game-mod-reverse-engineering |
| 5 | Dynamic analysis | [recon-and-architecture.md](references/recon-and-architecture.md) | game-mod-reverse-engineering |
| 6 | Screen and play-mode inventory | [recon-and-architecture.md](references/recon-and-architecture.md) | game-mod-core (base §6) |
| 7 | Mod architecture | [recon-and-architecture.md](references/recon-and-architecture.md) | game-mod-architecture |
| 8 | Hooking pattern | [recon-and-architecture.md](references/recon-and-architecture.md) | game-mod-architecture |
| 9 | Reading focus and text | [menus-and-input.md](references/menus-and-input.md) | game-mod-ui-navigation |
| 10 | Concise focus and review buffers | [menus-and-input.md](references/menus-and-input.md) | game-mod-review-buffers |
| 11 | Input | [menus-and-input.md](references/menus-and-input.md) | game-mod-input |
| 12 | Gameplay foundations | [gameplay-foundations.md](references/gameplay-foundations.md) | game-mod-gameplay |
| 13 | Characters, party and progression | [party-and-inventory.md](references/party-and-inventory.md) | game-mod-gameplay |
| 14 | Dialogue and narrative | [dialogue.md](references/dialogue.md) | game-mod-gameplay |
| 14.1 | Cinematic narration | [dialogue.md](references/dialogue.md) | game-mod-narration |
| 15 | Exploration | [exploration.md](references/exploration.md) | game-mod-gameplay, game-mod-audio-cues |
| 16 | Combat | [combat.md](references/combat.md) | game-mod-gameplay |
| 17 | Inventory, equipment, trade and loot | [party-and-inventory.md](references/party-and-inventory.md) | game-mod-gameplay |
| 18 | Audio cues and speech timing | [audio-text-config.md](references/audio-text-config.md) | game-mod-audio-cues, game-mod-speech |
| 19 | Text pipeline, keywords, localization | [audio-text-config.md](references/audio-text-config.md) | game-mod-localization |
| 20 | Help system | [audio-text-config.md](references/audio-text-config.md) | game-mod-settings-help |
| 21 | Configuration | [audio-text-config.md](references/audio-text-config.md) | game-mod-settings-help |
| 22 | Playtesting | [playtesting-and-done.md](references/playtesting-and-done.md) | game-mod-playtesting |
| 23 | Pitfalls checklist | [playtesting-and-done.md](references/playtesting-and-done.md) | game-mod-core (base §18, §19) |
| 24 | Definition of done | [playtesting-and-done.md](references/playtesting-and-done.md) | game-mod-core (base §18, §19) |

Before calling a milestone done, check [references/playtesting-and-done.md](references/playtesting-and-done.md) (this genre's pitfalls and definition of done) together with the base skills' pitfalls (game-mod-core, references/definition-of-done.md).
