# Role-playing games: playtesting, pitfalls and definition of done

Part of **game-mod-rpg**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 22. Playtesting (additions to base §17)

### 22.1 The harness

base §17.1's harness, plus:

- **State probe**: console or bridge queries answering the ground truth: current screen/UI state, play mode, controlled character, position, HP, combat state, open dialogue node, selected target.

### 22.2 Coverage map

- **Play modes**: every row of the play-mode table, entered and left in every way the game allows (combat started by the player, by enemies, by dialogue; ended by victory, flight, wipe, surrender).
- **Map spots**: per area, a list of **navigation spots**: every exit and transition, every door, ladder, jump point and climb, every trader, quest giver and companion, every waypoint/fast travel point, every trap and hazard zone, every dead end, narrow passage, multi-level structure, elevator, water and unreachable-looking ledge. Each spot: reached with mod guidance only? announced correctly on arrival? interaction worked?
- **Content**: every quest, every companion's recruitment and key scenes, every trader, every class/subclass at least through level-up screens, every kind of check (skill, save, attack, dialogue dice).

### 22.3 Save library

- Milestone library, each save with a text file noting build, party, location and what it is for: fresh character creation start, end of tutorial, each act or chapter start, before each boss, each trader, each companion recruitment, a pending level-up for every class, a fight with hazards, a fight with reactions, a stealth section, a party wipe about to happen, the final area, the credits trigger.
- Use the extender console or debug helpers (behind a debug flag) to manufacture rare states quickly: set HP to 1, apply a status, spawn an enemy group, give an item, set a quest flag, teleport.

### 22.4 Edge-case matrix

Everything in base §17.4, plus:

**Menus and UI**

- Empty lists (empty inventory, no quests, no traders' goods, no spells prepared); very long lists (hundreds of items).
- Modals on top of modals (confirmation over trade over inventory); modals that appear **during** combat or dialogue; the game closing a screen by itself (combat starting while in inventory, a cutscene triggering).
- Text fields: character name, save name, custom marker.

**Exploration**

- Paths that cross hazards, go through closed or locked doors, need a jump or a climb, lead up or down levels; destinations that are unreachable; targets on another floor directly above or below.
- Party members separated, stuck, left behind across a transition; switching control between them mid-route.
- Walking into a trap, getting detected while sneaking, an ambush starting combat mid-move.
- Area transitions, fast travel, loading screens, returning to an area; dying from a fall.
- Dark areas, invisible or hidden entities (the mod must not reveal what the party cannot perceive), interactables that appear only after a perception check.
- Crowded scenes (camp, city streets): entity browser sorting, performance, bark floods.

**Dialogue**

- Every option type: check tags, class/race/background-exclusive, unavailable, leave, hostile endings; options that start combat; dialogues started by an NPC walking up; dialogues with several speakers; companion interjections; dialogue during combat.
- Dice checks: success, failure, critical success and failure, advantage/disadvantage, bonuses and rerolls, a check with no roll shown (passive).
- Very long lines; unvoiced narrator lines; lines that auto-advance.

**Combat**

- Starting combat every way; surprise; joining an ongoing fight; fleeing.
- Every action type: melee, ranged, spell with single target, multiple targets, area placement, self, ally, ground position, summon, item use, throw, shove/jump/dash equivalents, end turn with resources left.
- Invalid targets (out of range, no line of sight, wrong type), partially obstructed area placement, friendly fire.
- Reactions and interrupts, for the player and against the player; concentration broken; turn skipped; incapacitated characters; summons and temporary party members.
- Downed allies, death saves, revive, a party wipe and the game-over flow.
- Enemies with long turns (many actions), many enemies (turn-order length), hidden enemies, enemies on other levels, enemies that flee or become allies.
- Combat ending while a mod mode (targeting, review cursor) is open.

**Inventory, trade, progression**

- Full inventory, overweight, stack splitting, moving between characters and containers, equipping two-handed items over shields, items the character cannot equip.
- Trade with not enough gold, selling quest items, buyback.
- Level-up for every class with every kind of choice; respec if the game has it.

**Robustness**

- Save and load during dialogue, mid-combat, in a trade.
- The extender version changing (build gate announces it).

### 22.5 Sighted pass, then blindfold pass

Work area by area: sighted pass of an area → fixes → blindfold pass of the same area → fixes → next area. The sighted pass also fills the navigation-spot lists (22.2). Keep going until a **blindfold run covers the whole story, from the main menu through character creation to the credits.**

### 22.6 Scenario checks

- **Scenario checks** for an RPG: "enemy placed at the character's left → described as left / 9 o'clock", "chest behind a wall → path distance longer than straight", "area placed on X → affected list matches the game's own highlight", "attack preview hovered → no damage event logged", "move command to an unreachable point → 'no path' spoken". Rerun all after every change to spatial, targeting or event code.

### 22.7 Debug loop

- Check the logs for subscription failures as well as hook failures.
- Unreadable element: dump its view model as well as its path, type, ancestors and fields.
- Ask the user to confirm what was actually spoken when voice-over overlap matters (base §17, step 6).

## 23. Pitfalls checklist

Everything in base §18, plus:

- Event name or scripting call guessed instead of read.
- Preview/simulation of hit chance, damage, path cost, AoE or dialogue condition evaluation firing announcements.
- Announcing things the party cannot see (hidden traps, invisible enemies, undiscovered doors): an unintended assist and a spoiler.
- Screen-relative directions in one feature and compass in another; heading convention assumed instead of verified.
- Enemy turns narrated line by line with no coalescing; the player's own turn buried under the tail of the enemy's.
- Dialogue options read without their check tags, requirement markers or unavailable reasons.
- Dice roll overlays with a mouse-only "click to roll".
- Reaction prompts that time out or pause the game waiting on an input the keyboard cannot produce.
- Character creation blocked on a visual-only step.
- Drag-only inventory operations with no keyboard path; hotbar assignable only by drag.
- Mod keys colliding with party selection, hotbar numbers, quick load, end turn.
- Co-op sessions not detected; the mod acting on another player's characters.

## 24. Definition of done

Everything in base §19, plus:

- [ ] The story is playable from character creation to the credits with the monitor off, including every combat type, dialogue with checks, trading, level-ups, companions, camp/rest and fast travel; party wipes and failed checks covered.
- [ ] The player can always answer, without sight: where am I, what is around me, how do I get to my objective, who is in this fight and where, whose turn is it and what can I do, what will this action do before I do it, what just happened, what does this item or ability do, what is my party's state.
- [ ] Click-to-move, radial menus, dice rolls and reaction prompts all have keyboard paths.
- [ ] No announcements of things the party cannot perceive.
- [ ] Unsupported extender versions are detected and announced.
- [ ] The player-facing README also lists prerequisites such as an extender or loader.
