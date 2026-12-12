# Role-playing games: turn-based and real-time-with-pause combat

Part of **game-mod-rpg**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 16. Combat

### 16.1 Turn-based combat

- **Combat start**: "combat, 5 enemies, you act second", plus turn order into the Turn order buffer.
- **Turn start**: whose turn; for the player's characters: HP, resources (actions, bonus actions, movement, action points, spell slots), conditions, nearest threats ("2 enemies in melee range"), and anything urgent (concentration at risk, standing on a hazard, low HP).
- **Enemy turns**: coalesced narration per actor (moves, attacks, results), urgent events first; the full rolls in the Combat log.
- **Battlefield review cursor** (base §13.2's board review cursor, on the combat map): read-only, jumps between combatants in turn order or by proximity, announcing name, HP, conditions, distance and direction, elevation relative to the controlled character, line of sight, cover or high ground, what it is threatening. Also tile-level stepping for surfaces and hazards.
- **Targeting mode** (base §13.2): after choosing an ability, arrows or number keys cycle **valid targets** (the game's own validity check), each announced with the game's own preview: hit chance, expected damage or effect, save type and DC, advantage/disadvantage and why (flanking, high ground, darkness), whether allies are in the area, range. Enter confirms, Escape cancels. The previews are phantom-event territory (12.1).
- **Area placement**: for area abilities, a placement cursor on the ground (world cursor rules) announcing who would be affected ("hits 3 enemies and Gale"), whether the center is in range and in line of sight; cycle to "centered on target X" shortcuts; Enter casts.
- **Movement in combat**: a movement cursor announcing path cost vs remaining movement, whether the destination is reachable this turn, and what the path triggers (opportunity attacks, hazards, falls, entering enemy sight); a "move to target's melee range" shortcut; jump/dash/disengage options if the game has them.
- **Reactions and interrupts**: when the game pauses to ask ("use Shield?", "opportunity attack?"), speak it with urgent priority and make every option reachable; if the game offers "always/never ask" settings, point to them.
- **End turn**: confirm when resources remain unused ("end turn with 1 action and 6 meters unused?").
- **Death saves, downed allies, revivals**: urgent events, and the party overview marks downed members.
- **Combat end**: result, loot available, XP, level-up available.

### 16.2 Real-time-with-pause combat

- Encourage the game's **auto-pause** options (on combat start, enemy spotted, character downed, spell cast, end of round); make them reachable and recommend them in help. Announce every auto-pause and its reason.
- While paused, the player gives orders per character using the targeting mode above; the mod reads the **queued orders** per character.
- A **round/tick summary** after each unpause segment: who did what, damage, conditions.
- Offer turn-based mode if the game has one (core rule 22: the game's own option first).

### 16.3 Combat assists

Optional, disclosed, decided with the user: auto-end-turn, the game's own difficulty and "story mode", AI control of companions if the game offers it, "auto-target nearest valid". Many blind players want the tactics kept and the information added.
