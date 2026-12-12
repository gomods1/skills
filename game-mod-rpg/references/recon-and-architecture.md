# Role-playing games: permissions, reconnaissance, extraction, screens, architecture, hooking

Part of **game-mod-rpg**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 1. What you may do on this machine (additions to base §1)

base §1 applies. In RPGs, additionally:

- **Online** (core rule 25): many RPGs have co-op. Find out how the game separates it, and make the mod inert there.

## 2. Reconnaissance (additions to base §2)

Record every answer in `CLAUDE.md`, next to the answers to base §2.

| Question | How to find out |
|---|---|
| Engine / runtime | A proprietary archive format plus a big native exe = custom engine (common for CRPG studios). |
| Official modding support | An official editor/toolkit, an in-game mod manager, a documented mod folder and load-order file. These define how the mod is installed and what it may contain. |
| Exact build | RPGs patch often after launch: note the patch cadence. |
| Launcher | Does the game start through a publisher or studio launcher (often a web view, often inaccessible)? Is there a documented or discovered switch to skip it? (base §5.1) |
| Separate controller UI? | Many console-ported RPGs ship **two UIs**: a mouse UI and a controller UI with radial menus and focus navigation. The controller UI is often the more accessible starting point (tier B). Find out how the game decides which one to show and whether it can be forced. |
| Movement model | Click-to-move with pathfinding, direct movement (WASD/stick), or both. Party formation and follow behavior. Whether turn-based mode can be toggled outside combat. |
| Combat model | Turn-based (initiative, action points or action/bonus/movement economy), RTwP (auto-pause settings, queued orders), or real-time. Where the rules live: data tables, script, or code. |
| Rules data | Stats, spells/skills, items, statuses/conditions, classes, feats/perks, loot tables. Usually in data files (text tables, XML, JSON, binary). The mod needs their **display names and descriptions**, not their internals. |
| Dialogue system | Dialogue trees in data files, a scripting VM, conditions and checks on options, skill-check or dice UIs, companion reactions/approval. |
| Input paths | Where default key bindings are stored (a config file in the user profile is common). |
| Audio | Middleware (Wwise, FMOD) or custom mixer; whether the game ducks audio in dialogue; whether the extender exposes it. |
| Saves and profile folders | Paths, format, whether mods are recorded in saves, cloud sync. |

## 3. Toolbox (additions to base §3)

No RPG-specific tools beyond base §3. In an [extender] game, the extender's console is the fastest instrument you will have (base §3).

## 4. Static extraction (additions to base §4)

### 4.1 Code

[extender] Read the extender's source code first, if it is public (base §4.3).

### 4.2 Data

Besides what base §4.4 lists, extract and convert to text:

- **Rules data**: stats, spells/abilities, statuses/conditions, items, classes, races/origins, feats/perks, difficulty settings.
- **Dialogue trees**: the structure of a conversation, its conditions, checks and outcomes. Useful to understand what the dialogue UI shows (check type, difficulty, requirement tags), not to spoil the story in speech.

### 4.3 Build a map of the game (additions to base §4.5)

Also locate and document in `CLAUDE.md`:

- The **main loop / per-frame hook** (or the extender's tick event), and on which thread or context game state may be read.
- **Client/server split**: many modern RPGs run a local server even in single player (game logic, scripting) and a client (UI, camera, input, rendering). Know which side owns each piece of state and how to pass data between them.
- The **entity model**: characters, items, containers, doors, traps, interactables; how to enumerate them; how to get display name, position, faction/attitude, health, level, statuses.
- The **party model**: party members, the currently controlled character, selection groups, followers, summons.
- The **rules surface**: stats and derived values, resources (hit points, action points, spell slots, cooldowns, charges), statuses, the "can use" query for abilities and items.
- The **event surface**: combat start/end, turn start/end, round change, attack/damage/heal/miss, status applied/removed, death/downed/revived, item gained/lost, gold changed, level up, quest update, dialogue started/ended, skill check rolled, companion reaction.
- **Previews and simulations**: hit chance, damage and path-cost previews; any preview that runs real rules code.
- The **notification / message system**: "quest updated" and "item received" popups, tutorial hints and error lines (core rule 20).
- The **command flow**: the function(s) that take (character, action, target) and make things happen: move to position, attack, cast/use ability at target or position, use/pick up/open, talk to, end turn. That is what the mod calls.

## 5. Dynamic analysis (additions to base §5)

base §5 applies, including 5.1: start the game's own exe, not Steam or a publisher launcher. In RPGs, additionally:

- **Saves library**: build (or ask the user to help build) saves that land on hard-to-reach states: character creation, level-up pending, a trader, a camp, a multi-enemy fight, a fight with area hazards, a dialogue with skill checks, a locked chest, a trapped corridor, a late-game area, a party wipe.

## 6. Screen and play-mode inventory (additions to base §6)

RPG prompts (questions, not the inventory): launcher, intro videos, main menu, load/save with slot details, difficulty and custom rules, **character creation** (origin/race/class/subclass/background/abilities/skills/spells/appearance/voice/name, every step), tutorial prompts, the exploration HUD (portraits, hotbar, minimap, action/resource bars, turn order, combat log), context and radial menus, **inventory** (per character, shared, containers, loot windows, split stack, weight), **equipment** and comparison tooltips, **character sheet** (every tab), **spellbook/abilities** (prepare/memorize), **level up** (every choice), **dialogue** (lines, options, check tags, dice or check overlay, companion reactions), **trading/barter**, crafting/alchemy/enchanting, **journal** (quests, notes, codex/glossary, tutorials), **map** (local, world, fast travel points, markers, custom markers), rest/camp, party management (swap, recruit, dismiss), **combat** (turn order, targeting, AoE placement, movement preview, reactions/interrupt prompts, death saving, downed allies), stealth and detection, lockpicking and disarming, reading books and letters, cutscenes, death/game over, credits, options (every tab, including key rebinding and the game's own accessibility options), confirmations, errors, co-op lobby (announced as inert, core rule 25).

**Play modes** (base §6's second table) in an RPG: exploration (one character, whole party), sneaking, turn-based exploration (if the game allows it), dialogue, combat (own turn, enemy turn, reaction prompt, targeting, AoE placement, movement), trading, camp, cutscene, world-map travel, loading.

## 7. Mod architecture (additions to base §7)

base §7's layout applies, with `Gameplay/` split into RPG domains, the extender calls in `Game/` and the speech scheduler in `Core/`:

```
<Game>Accessibility/
├── State/             # StateCache, play-mode tracker, party model, event surface, preview guard
├── Rules/             # Stat/ability/status/item readers and description builders (FocusReadout)
├── Dialogue/          # Dialogue reader, option describer, check/dice handler, history
├── Exploration/       # Spatial helpers, scan, entity browser, world cursor, path guidance, sensing
├── Combat/            # Turn tracker, battlefield review, targeting, AoE placement, movement planner, reactions
└── Inventory/         # Inventory/equipment/trade/container lists, pick-up-and-place
```

[extender] When the gameplay-facing part must be written in the extender's scripting language, the mod is split in two halves (base §7.3).

## 8. Hooking pattern (additions to base §9)

- Know whether a hook fires on the **request** or on the **resolution** (an attack declared vs. the damage dealt; a spell cast started vs. its effects applied).
