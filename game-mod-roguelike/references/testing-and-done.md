# Roguelikes and deckbuilders: testing, pitfalls and definition of done

Part of **game-mod-roguelike**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 10. Testing and playtesting (additions to base §17)

### 10.1 Coverage map (base §17.2)

- **Places and routes**: every map/node type (fight, elite, event, shop, rest, treasure, boss, and whatever the game adds), every act or floor, and every run-setup option. Each: reached and used with the mod only? announced correctly?
- **Content**: every card/unit/relic type the player can meet (sample each rarity and mechanic), every event with every choice, every boss, every unlock and meta-progression screen, daily/challenge modes.

### 10.2 Save library (base §17.3)

Milestone saves: run start per character, each act start, before each boss, a shop with enough and with too little gold, an upgrade/remove screen, a fight about to be won and one about to be lost, the final boss, the victory and defeat summaries.

### 10.3 Edge-case matrix (base §17.4)

**Gameplay (roguelike / deckbuilder)**

- Empty draw pile (reshuffle), empty discard, full hand, no playable card, zero energy, X-cost and unplayable cards, cards that change cost this turn.
- Every targeting shape: single enemy, any unit, ally, row/lane/floor, all enemies, random, no target; invalid targets focused; cancel mid-targeting; the target dying before confirm.
- Drag-and-drop replacements: pick up, browse illegal destinations, place, cancel.
- Board limits: full row/floor, capacity reached, units that move or swap, enemies spawning mid-turn, statuses stacking and expiring.
- Previews and simulations: hovering a card or target never produces announcements.
- Turn boundaries: end turn with energy left, enemy turn floods, start-of-turn triggers, relic triggers in bursts.
- Rewards: skip, take, not enough room, choose one of N; shop with not enough gold; removing the last copy of a card.
- Events with locked or requirement-gated choices; events that start fights.
- Run end: victory, defeat, abandon, and the summary and unlock screens that follow; starting the next run.

### 10.4 Blindfold pass (base §17.5)

The chain of blindfold runs covers complete runs from the main menu, with wins and losses, every character/class and every boss.

### 10.5 Scenario checks (base §17.6)

Scenario checks for this genre: "card with no valid target → unplayable and why", "hover preview → no damage event logged", "enemy intent read on its unit matches the game's intent icon", "full hand + draw → the game's own rule announced".

## 11. Pitfalls checklist

Everything in base §18, plus:

- Internal naming reversed relative to what the player sees (teams, indices, floors).
- A hotkey per fact ("read rarity", "read relic text", "read enemy statuses") for something the player can focus, instead of a details line under Ctrl+Up.
- A notification that appears on screen ("not enough energy", an unlock) and is never read.
- Slot/lane under a focused unit never hovered.

## 12. Definition of done

Everything in base §19, plus:

- [ ] The blindfold runs cover complete runs from the main menu, with wins and losses, every character/class and every boss.
- [ ] A full run (start, battles, shop, event, boss, win *and* loss) is playable with the monitor off.
- [ ] Buffers: Events fills during combat; Card/Creature/Artifact/Reward/Story fill on focus.
- [ ] No obscure keys: every fact about a card, relic, character, enemy or node is reached with Ctrl+Up after focusing it; dedicated keys exist only for HUD information (HP, energy/block, intents, gold) and actions.
