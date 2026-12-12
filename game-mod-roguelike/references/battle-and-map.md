# Roguelikes and deckbuilders: battle and map review

Part of **game-mod-roguelike**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 7. Battle and map review (additions to base §13)

base §13.1 and 13.2 apply to battles. In a deckbuilder, additionally:

- **ManagerCache** (base §13.1's StateCache): locate the game's managers once per battle, cache `MethodInfo`s, and invalidate on battle exit. Give it an `IsInBattle` flag driven by verified start/stop patches, and **confirm the stop patch actually fires**; a wrong method name there is a silent no-op that leaves battle keys live on the reward screen.
- **Readers**: `HandReader` (index, name, cost, type, playability), `BoardReader` (per row/floor/lane: capacity, your units then enemies in a *consistent, documented* order, hazards/enchantments), `UnitReader` (stats, statuses with stacks, triggers/abilities, **intent / next action**, boss specifics), `ResourceReader`.
- **Event announcements** (`Patches/Combat/`): turn start/end, phase changes, draw/play/discard/exhaust/shuffle, damage (who, to whom, how much, remaining HP), death, spawn, movement, status add/remove, heal, buffs, relic triggers, player health damage, victory/defeat, enemy dialogue or barks (gated by a mod setting, section 9). Every one goes through `LogEvent` so it lands in the Events buffer.
- **Phantom events**: *every* combat patch must check the preview flag (and your own "targeting in progress" state) and stay silent.
- **Floods**: a single card can generate a dozen events in one frame.
- **Internal names mislead.** Team enums, room/slot indices and "hero/monster" naming are frequently the reverse of what the player sees. Document the mapping and the conversion formula once, in `CLAUDE.md`.
- **Targeting** (base §13.2's targeting mode): when a card needs a target, enter a mod-side targeting mode. Each target is announced with name, HP, position, and the previewed outcome if the game computes one; statuses, intent details and the rest go to the Creature buffer under Ctrl+Up.
- **Board review cursor** (base §13.2): a virtual, read-only cursor over rows and units (for example, a plain arrow opens it in battle; arrows move; Escape closes). It feeds the UI/Creature buffers, so the focused unit's full details are one Ctrl+Up away (base §11.3, core rule 17).

**Map review cursor** (base §13.5): same idea on the map screen (a key opens it, arrows step through rings/columns and the nodes within them, Escape closes) without moving the real selection. It does not use Ctrl+arrows: those stay with the buffers, so Ctrl+Up on a reviewed node reads its details like anywhere else. The live map UI it is built from includes caps and special nodes; the fallback is run-state data. Say whether each node is reachable from the current position, and which paths lead to it.

### 7.1 Cinematic narration (additions to base §13.6)

- Use it when the game has a world worth seeing (dungeon crawlers, narrative deckbuilders, story-driven runs) and skip it when the game is an abstract puzzle.
- **Grounded, never invented**: in this genre each detail comes from the card or ability, its damage type, the creature and its description, the size of the hit relative to max HP, the room or biome, what a cutscene shows. Nothing hidden from the player (unrevealed intents, unidentified items).
- **Sources**: the game's own text is event-room prose, card and relic flavor, bestiary and lore entries; descriptions you author are keyed by cutscene, boss, room or biome ID.
- **What to narrate**: enemy actions, coalesced to one sentence per enemy per turn ("The cultist raises its staff and the air thickens around it. Strength up 3."); kills; boss entrances and phase changes; arriving at a new floor, act or biome; run start and run end; first sight of each enemy type. Card plays the player chose stay short: they already know what they did.
