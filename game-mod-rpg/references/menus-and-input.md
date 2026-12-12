# Role-playing games: focus and text, review buffers, input

Part of **game-mod-rpg**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 9. Reading focus and text (additions to base §10)

### 9.1 Focus polling

Also poll the game-side selections that live outside the UI focus: the controlled character, the selected hotbar slot, the hovered/picked entity, the current target.

### 9.2 The extraction chain

`GetTextForElement(element)` tries domain readers, most specific first: special cases; rich game objects (items, abilities, characters, statuses); dialogue options; settings controls with value and state; list entries (journal, codex, map markers); character-creation choices with locked/requirement state; tooltip-only elements; generic label with context; cleaned internal name. One reader per domain.

In MVVM UIs, read the view model (base §10.2).

### 9.3 Navigation layer (additions to base §10.4)

- **Screen-open announcement** (core rule 20): the character sheet opens as "Character sheet, Shadowheart, Abilities tab. Strength, 13", not as every stat on every tab; the options screen opens on its first tab and focused control only.
- **Drag and drop becomes pick up and place** for inventory, equipment slots, hotbar and party order; the target-aware description says "not a valid slot".
- **Virtual rows** for content with no focusable item: character sheet numbers, combat log, book pages.

## 10. Concise focus and review buffers (additions to base §11)

### 10.1 FocusReadout

RPG summaries, as a sighted player takes them in at a glance:

| Object | Summary | Details (buffer) |
|---|---|---|
| Item | name, key number (damage, armor value, charges), equipped/usable state, value if trading | type, rarity, requirements and whether met, every property and effect, comparison with the equipped item ("+2 armor, loses fire resistance"), weight, value, flavor last |
| Ability/spell | name, cost (action type, resource, slot level, cooldown), usable now or why not | range, area, damage/effect with dice and current bonuses, save/attack type, duration, concentration or similar, each keyword explained, upgrade/upcast effects |
| Character (ally) | name, HP current/max, key conditions | class/level, every stat with its modifier, resources, all statuses with durations, equipment, skills and proficiencies, approval/relationship as the game shows it |
| Character (other) | name, attitude (hostile/neutral/ally), HP as the game shows it (exact or descriptive), distance/direction in exploration | level/difficulty if shown, visible statuses, resistances if known to the player, what the game's own examine/inspect panel says |
| Status/condition | name, remaining duration | full description, source |
| Dialogue option | option text, check tag and difficulty if shown | who is speaking to whom, requirement explanation |
| Quest (journal) | name, state (active/completed/failed), tracked or not | current objective, every journal entry in order, location and rewards if the game shows them |

A party member focused in the party list, on a portrait or on a character-select screen says name, HP and key conditions; Ctrl+Up reads class and level, the next Ctrl+Up the next stat, then equipment, skills and approval.

### 10.2 The RPG buffer set

- Focus-fed: **UI**, **Item**, **Ability**, **Character**, **Status**.
- Event-fed: **Events** (everything unsolicited), **Combat log** (every roll, hit, miss, damage, save; the game's own combat log if it has one, read from its data), **Dialogue** (the conversation so far, speaker-tagged), **Story** (journal updates, books, letters, cutscene subtitles).
- Refresher-driven: **Party** (each member's HP, resources, conditions), **Turn order**, **Nearby** (entities around the controlled character), **Quest** (active quest and current objective).

Keep Dialogue until the conversation ends (then archive it into Story).

## 11. Input (additions to base §12)

### 11.1 Keys

base §12.1's routing order applies; here the mod lists are the entity browser and the audio glossary, and the review cursor is the battlefield or world review cursor.

**Extract the game's default bindings before choosing any key** (base §4.4, 12.1). RPGs bind a lot: hotbar numbers, party selection, UI panels on letters, camera on WASD/arrows, pause on Space, quick save/load on F-keys. Disruptive actions a mod key must never share include end turn, attack and quick load. A single held **mod layer key** (plus letters) often avoids most conflicts.

Baseline mod keys besides base §12.1's (all rebindable in the mod's settings, section 21):

| Key | Action |
|---|---|
| help | Context help as a browsable list (do not assume F1 is free: many RPGs bind F-keys to party members) |
| status keys (HUD) | Controlled character (HP, resources, conditions); whole party; gold; time of day / day count |
| where am I | Area name, sub-area, facing, nearby notable things |
| objective | Active quest objective with distance and direction if the game has a marker |
| scan / browser | Scan the surroundings (section 18 cues if present); open the entity browser (15.3) |
| combat keys | Turn order; whose turn and resources left; battlefield review; target cycle; end-turn confirmation |

### 11.2 Suppression

Never leak suppression onto held movement or camera keys.
