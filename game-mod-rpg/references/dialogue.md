# Role-playing games: dialogue and narrative

Part of **game-mod-rpg**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 14. Dialogue and narrative

Dialogue is where most of an RPG's content lives. It must be flawless.

- **Lines**: speaker name, then line text, spoken as each line appears; the whole conversation accumulates in the Dialogue buffer. Voice acting is audible, but narration, unvoiced lines and narrator descriptions of actions are not: speak them all (setting: speak voiced lines too, default on, so that the speaker is always named).
- **Options**: announce "N options" when the choice appears, then read the focused option. Each option: its number if the game supports number keys, the text, and every **tag** a sighted player sees: skill or ability check with its type and difficulty, class/race/background-exclusive markers, "leave", "attack" (a hostile ending), "[continue]", greyed-out/unavailable options with the reason, previously chosen options if the game marks them.
- **Checks and dice**: if the game shows a roll (dice animation, target number, modifiers, advantage/disadvantage, bonuses like inspiration or a spell), announce the setup ("Persuasion check, difficulty 15, your bonus +5, advantage"), make every pre-roll choice keyboard-reachable (add bonus, use a reroll resource), speak the rolled value, total and outcome, and keep it all in the Combat log/Dialogue buffer.
- **Reactions**: "Karlach approves" style popups are events; the conversation continues.
- **Timed choices**: say how long remains, or better, find the game's own option to disable the timer.
- **Cutscenes**: announce start, skip key, speak subtitles, describe what is shown between the lines (base §13.9), announce when control returns.
- **Books, letters, notes, inscriptions**: read into the Story buffer, paginated by sentence.
- **Journal**: quests as a list (active, completed, failed), each with its entries in order; codex/glossary entries as a list; the tutorial log.
- **Barks** (ambient NPC chatter): ambient priority, off at low verbosity.

### 14.1 Cinematic narration (additions to base §13.6)

Guidance, not a rule; the full pattern is in base §13.6. An RPG is where it pays most. What that means here:

- **Turn-based combat narrates.** Enemy turns (16.1) become one narrated sentence per actor ("The ogre wades through the burning oil and brings its club down on Lae'zel. 14 bludgeoning, 9 of 32."), with the plain rolls in the Combat log. Build it from the ability, weapon, damage type, outcome, surface and HP share the events already carry. Keep RTwP segment summaries (16.2) and anything during unpaused real time short.
- **Dice moments**: the roll's setup and result stay plain (14); the consequence can be narrated ("the guard's eyes narrow, then he steps aside").
- **Arriving in an area, sub-area or notable room**: a short authored description (base §13.6, source 3) before the "where am I" facts.
- **Conversations open with who is there**: the speaker on first meeting (from the portrait, model and codex), then the lines. Some RPGs ship a narrator or "DM" voice that describes actions in dialogue. Speak those lines (14) and don't duplicate them.
- **Cutscenes, camp scenes and companion moments**: audio description between lines, into the Story buffer.
