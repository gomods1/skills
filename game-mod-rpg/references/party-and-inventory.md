# Role-playing games: characters, party, progression, inventory, trade and loot

Part of **game-mod-rpg**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 13. Characters, party and progression

- **Party overview key** (HUD): each member in party order: name, HP, key resources, conditions, "downed", "controlled".
- **Party member details**: everything else about a member (class, level, every stat, equipment, skills, spells known, approval) is details lines in the Character buffer, read with Ctrl+Up after focusing the member in the party list, on a portrait or on the character sheet (core rule 17). No per-stat or per-member-sheet hotkeys.
- **Switching character**: announce who is controlled now, their HP and their position relative to the previous character.
- **Group/formation**: whether members follow, are separated ("Lae'zel is 30 meters behind, unlinked"), who is in stealth.
- **Character sheet**: every tab as virtual rows with the full stat breakdown the game offers on hover (base, modifiers, sources).
- **Level-up**: every choice is a list with full descriptions in the buffer, prerequisites stated, and "recommended" if the game marks it. Summarize the pending choices before the first step and all choices before confirming.
- **Character creation**: functional choices (origin, class, abilities, skills, spells, background) get full descriptions and consequences. **Appearance** is dozens of sliders and swatches with no gameplay effect: offer the game's presets and randomize, read each option's name if it has one, and keep per-slider access for players who want it. Never block progress on a visual-only step.
- **Point-buy and allocation screens**: speak remaining points on every change, the effect of the value ("16, plus 3 modifier"), and why a button is disabled.
- **Rest and resources**: what a rest restores, what it costs (supplies, time), and what is currently depleted.
- **Companions and reputation**: reactions and approval changes are events (normal priority); the current relationship state, as the game shows it, is a details line of each companion (Ctrl+Up on the companion), not a key of its own.

## 17. Inventory, equipment, trade and loot

- **Grids become lists**, grouped the way the game groups (tabs, categories, containers), sortable by the game's own sort options; each item's summary as in 10.1; "N of M" position.
- **Item facts are details, not keys** (core rule 17): properties, requirements, comparison with the equipped item, weight, value and flavor are lines in the Item buffer, read with Ctrl+Up after focusing the item. No "read value", "read weight" or "compare" hotkeys. Total carried weight and gold are HUD and may keep keys.
- **Equipment**: the paper doll becomes a slot list ("main hand: longsword, 1d8+3"); equipping announces the change and what it replaced; comparison in the buffer.
- **Pick up and place** for moving items between characters, containers and slots; the game's own "send to", "equip", "use", "drop", "split" actions via the item's context list.
- **Weight and encumbrance** after every change if it crosses a threshold.
- **Looting**: "loot all" and per-item, with value and weight; announce empty containers.
- **Trading**: two lists (theirs, yours), price and whether affordable, running balance of the offer, the trader's gold, and the game's attitude/price modifiers.
- **Hotbar**: a list per row; assign by pick-up-and-place; each slot says ability or item, cost and usable state.
- **Consumables and scrolls**: usable state and why not.
- **Crafting**: recipes as a list, ingredients owned/missing, result description.
