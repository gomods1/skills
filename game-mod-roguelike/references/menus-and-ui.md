# Roguelikes and deckbuilders: menus, UI, buffers, input, text and configuration

Part of **game-mod-roguelike**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 1. Static extraction (additions to base §4)

### 1.1 Assets (base §4.2)

What to mine from the export, in this genre:

- **Localization tables**: all player-facing strings and their keys. Essential for keywords, status effects and screen titles.
- **TextAssets / ScriptableObjects**: card, unit, relic, event and enemy definitions; narrative scripts; tutorial text.

### 1.2 Map of the game (base §4.5)

Every game in this genre also has an equivalent of each of these; document them in `CLAUDE.md` with the rest of base §4.5:

- The **managers**: deck/hand/piles, combat/turn phases, player resources, run/save state, map/progression, shop, rewards, status effects, relics/artifacts.
- **State vs data classes**: runtime instances (a card in hand, a unit on the board) versus definitions/templates. Find the name, description, cost and stat getters on each.
- The **combat event surface**: methods for damage, death, spawn, status add/remove, card draw/play/discard/exhaust, turn and phase changes, heal, buff, relic trigger.
- **Preview/simulation mode**: many deckbuilders simulate outcomes (damage previews) by running real combat code with a flag set.
- The **notification / message system**: here that includes "not enough energy", an unlock, a tutorial tip.
- The **targeting flow**: how a card is selected, how a target (unit, slot, row, floor, lane) is chosen and confirmed or cancelled.

## 2. Screen inventory (additions to base §6)

- **Runtime source** (base §6, source 3): play: start a run, win a fight, lose a run, open every menu.
- **Screens that are not screens**: a victory panel or reward summary may be a component of the battle screen rather than a separate entry in the screen manager.
- **Genre prompts**, in addition to base §6's (a checklist of *questions*, not the inventory; the inventory comes from the game): run setup (character/class/deck/difficulty/mutators/seed), map or path choice, battle, targeting modes, pile views (deck, draw, discard, exhaust), card reward/draft, relic reward, shop, upgrade/remove/duplicate/transform, rest or campfire, narrative events, treasure, boss intro, victory and defeat summaries, unlocks and meta progression, compendium/collection, statistics, leaderboards, daily/challenge modes.

## 3. Mod architecture (additions to base §7)

base §7's layout applies. In a deckbuilder the gameplay layer is the battle, and these folders take its shape:

```
<Game>Accessibility/
├── Core/Buffers/      # AnnouncementBuffer, BufferManager, FocusReadout, focus/battle buffer sets
├── Battle/            # Manager cache, hand/board/enemy/resource readers, targeting, board review
├── Screens/           # Coordinators (menu focus poller, battle coordinator, map navigator) or per-screen handlers (base §10.4)
├── Screens/Readers/   # One text extractor per UI domain (cards, shop, relics, map, settings, events, dialogs, tooltips, ...)
├── Patches/Screens/   # One patch per screen transition
├── Patches/Combat/    # Combat event patches
└── Patches/           # Card events, targeting, input suppression
```

## 4. Reading focus and text (additions to base §10)

### 4.1 Focus polling (base §10.1)

The selections a deckbuilder tracks outside the UI focus system include the selected card in hand, the selected board slot and the selected map node. Poll them too: the game changes selection on its own (after a card resolves, on phase changes, on re-selection).

### 4.2 The extraction chain (base §10.2)

In a deckbuilder, the rich game objects (step 2) are card UI, shop item, relic/artifact, unit and battle intro, and the setup elements (step 5) are run-setup elements: character/class pickers, difficulty selectors, *locked* state and unlock requirement. One reader class per UI domain (`CardTextReader`, `ShopTextReader`, `RelicTextReader`, `MapTextReader`, `SettingsTextReader`, `EventTextReader`, `DialogTextReader`, `TooltipTextReader`, …).

### 4.3 Keyboard navigation layer (base §10.4)

- **Per-screen handlers**: one handler may serve several scenes (a map split across a "systems" scene and a "visuals" scene).
- **Collect** the game objects that are meaningful to inspect: cards, units, slots, map nodes, shop goods.
- **Unhover the old object first, then hover the new one.** If the game then refuses the new hover (not a legal target for the held card), the previous target stays armed. Clearing first makes a refused hover **fail closed**: the card goes back to hand instead of hitting the wrong unit.
- **A real mouse hovers everything under the ray**: the unit, the slot beneath it *and* the row or lane behind it.
- **Activation ladder**: the press/release path (step 3), for objects that implement only pointer enter/exit and rely on a global "select" input while hovered, is how cards frequently work.
- **Drag and drop becomes pick up and place**, for cards: **Enter picks up** the focused card. While a card is held, the target-aware description gives side, row and slot position, the occupant, and an explicit **"not a valid target"** whenever the game would refuse the drop. Focus may still rest on illegal cells, because browsing them is how the player learns the board; they must be *labelled*, or a card ends up somewhere the player never chose. **Escape cancels** and returns the card. Cards that need no target should play from anywhere without demanding a destination.
- **Quiet periods**: the game moves focus by itself while it resolves actions (enemy turns, a played card). Track those changes **silently** (`SuppressFocusAnnouncements`) so focus chatter does not bury combat narration.

## 5. Review buffers (additions to base §11)

### 5.1 Card reading (base §11.1)

**Card reading**, in this order: name; cost (including X/variable/unplayable, and *modified* cost, read from the state object rather than the definition); for units, attack/health/size or the game's equivalent; then details: card type, rarity, faction/class, rules text with sprite tags turned into words and dynamic numbers resolved, applied upgrades/enchantments, each referenced keyword with its explanation, and flavor text last (respect the game's own "show lore" preference if one exists). In hand, also say playability and why not (not enough energy, no valid target, no room).

The same split applies to shop items ("Name, price, can afford / not enough gold"), relics ("Artifact: Name"), units on the board, map nodes and rewards.

Every statistic, rules line, keyword, status, intent detail, requirement and position a focusable thing has is a line in its details buffer. A character on the run-setup screen says its name on focus; Ctrl+Up reads its HP, the next Ctrl+Up its starting relic, then its starting deck.

### 5.2 Buffer set (base §11.3)

A good default set and order:

- Focus-fed: **UI** (details of whatever generic thing has focus), **Events** (every combat event, capped at around 200), **Card**, **Creature/Unit**, **Artifact/Relic**, **Reward**, **Story** (narrative event text)
- Battle-only, refresher-driven: **Hand**, **Board** (rows/floors/lanes), **Units**, **Resources**

Feed points: the focus poller (UI/Card/Artifact/Reward), target selection (Creature), the board review cursor (UI + Creature), the narrative screen patch (Story), and `LogEvent` (Events). **Clear focus-fed content on screen change and on battle exit**, or stale details will be read on the wrong screen.

## 6. Input (additions to base §12)

### 6.1 Keys (base §12.1)

In base §12.1's baseline key set, these two rows take this genre's form:

| Key | Action |
|---|---|
| one letter each (battle) | The battle HUD: player HP and block; energy/resources; enemy intents; hand; board or current row |
| Ctrl+letter | Run-wide HUD information (gold, health, …), which **works on every screen**, so read it from save/run state, not a battle cache |

Game actions too disruptive to share a key with include one that opens a pile, ends the turn or toggles speed.

### 6.2 "Is this screen really in front?" (base §12.3)

Mode gates like "plain arrow opens board review during battle" need a reliable answer to *is the battle screen frontmost and interactable right now*.

## 8. Text pipeline, keywords, localization (additions to base §14)

**KeywordManager**: build the keyword dictionary from the game's localization at runtime: status effects, triggers, card traits, whatever registries the game has.

## 9. Configuration (additions to base §16)

The per-category announcement toggles cover damage, status, draws, dialogue, …
