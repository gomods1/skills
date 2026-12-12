---
name: game-mod-roguelike
description: Genre skill for accessibility mods of roguelikes and deckbuilders: card readouts, battle and map review, runs. Use with game-mod-core when the game is a roguelike, roguelite, deckbuilder or card battler.
---

# Roguelikes and deckbuilders

> Load **game-mod-core** first. This skill adds what is specific to roguelikes and deckbuilders; where it says something different from a base skill, this skill wins. Plain section numbers (section 14, 14.5) point into this skill (map below); "base §10.4" points into the base skills and "core rule N" to the rules (both mapped in game-mod-core). Read only the files the task needs.

This file is for screen reader accessibility mods for **roguelikes and deckbuilders**. It is distilled from a shipped mod of this kind. Its examples assume Unity (Mono); adapt the mechanics, keep the architecture. Many games in this genre are mouse-first (hover, click, drag); where the game has no keyboard navigation, the mod writes the navigation layer itself (core rule 9, base §10.4).

The goal: **a blind player can start the game, finish a run, and use every screen in between without sighted help.**

## 0. Rules for roguelikes and deckbuilders

core rules 1–25 all apply. This genre adds:

G1. **Cards are concise on focus** (with core rule 5). Focus on a card says name, cost and stats. Rarity, rules text, keyword explanations and flavor text go into a buffer the player reads on demand (section 5).

G2. **Hover information in this genre** (with core rule 8). Tooltips, intent icons, status icons, and the map preview are all information a blind player needs.

G3. **Finish runs** (with core rule 15). Playing the game yourself means finishing runs: win one and lose one, on every character or class, with the meta progression the game unlocks along the way.

G4. **No obscure keys, in this genre's terms** (with core rule 17). The things the player can focus include a character on the run-setup screen and that character's starting deck, relics and statistics; a card and its rules text; a relic; an enemy and its statuses; a map node. Their information goes into the review buffers, readable with **Ctrl+Up** as soon as the thing is focused; never a "read rarity", "read relic description" or "read enemy statuses" key. The HUD information that does get dedicated keys is player HP, energy and block, enemy intents, and gold.

## Section map

Every section of this genre skill, the file it is in, and the base skill it extends. When working on a feature, read the genre files that extend that feature's base skill.

| Section | Topic | File | Extends |
|---|---|---|---|
| 0 | Rules for roguelikes and deckbuilders | this file | the core rules |
| 1 | Static extraction | [menus-and-ui.md](references/menus-and-ui.md) | game-mod-reverse-engineering |
| 2 | Screen inventory | [menus-and-ui.md](references/menus-and-ui.md) | game-mod-core (base §6) |
| 3 | Mod architecture | [menus-and-ui.md](references/menus-and-ui.md) | game-mod-architecture |
| 4 | Reading focus and text | [menus-and-ui.md](references/menus-and-ui.md) | game-mod-ui-navigation |
| 5 | Review buffers | [menus-and-ui.md](references/menus-and-ui.md) | game-mod-review-buffers |
| 6 | Input | [menus-and-ui.md](references/menus-and-ui.md) | game-mod-input |
| 7 | Battle and map review | [battle-and-map.md](references/battle-and-map.md) | game-mod-gameplay |
| 7.1 | Cinematic narration | [battle-and-map.md](references/battle-and-map.md) | game-mod-narration |
| 8 | Text pipeline, keywords, localization | [menus-and-ui.md](references/menus-and-ui.md) | game-mod-localization |
| 9 | Configuration | [menus-and-ui.md](references/menus-and-ui.md) | game-mod-settings-help |
| 10 | Testing and playtesting | [testing-and-done.md](references/testing-and-done.md) | game-mod-playtesting |
| 11 | Pitfalls checklist | [testing-and-done.md](references/testing-and-done.md) | game-mod-core (base §18, §19) |
| 12 | Definition of done | [testing-and-done.md](references/testing-and-done.md) | game-mod-core (base §18, §19) |

Before calling a milestone done, check [references/testing-and-done.md](references/testing-and-done.md) (this genre's pitfalls and definition of done) together with the base skills' pitfalls (game-mod-core, references/definition-of-done.md).
