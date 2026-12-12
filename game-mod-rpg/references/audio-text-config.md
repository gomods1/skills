# Role-playing games: audio cues, speech timing, text, help, configuration

Part of **game-mod-rpg**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 18. Audio cues and speech timing (additions to base §13.7 and 13.8)

On by default in exploration, which is real-time play; in menus, dialogue and turn-based combat speech is enough and cues are opt-in (core rule 22). Exploration in 3D benefits from sound: where the exit is, which way the path turns, where the enemies are standing.

- **Cue types** an RPG uses: one-shot (discovery, hit, turn start, item picked up), beacon (guidance path point, scanned target), scan sweep (a burst of positioned one-shots after the scan key), detent (camera crossing the path direction).
- **Engine choices**: the mod's own stream by default (base §13.7; miniaudio in the native half, independent of game ducking, needs positions sent from the game side). [extender] Exception: if the extender exposes positional playback through the game's own audio middleware (free spatialization matching the game's, but ducked and paused with the game's mix), measure both and use it only if it measures better and the user agrees.
- In turn-based combat, cues are optional flavor; speech carries the information.
- **Speech scheduler** (base §13.8) for the real-time channels: exploration guidance and combat narration.

## 19. Text pipeline, keywords, localization (additions to base §14)

- Turn inline icon/glyph tags into words (base §14, step 2): damage types, dice, status icons.
- **Dice notation**: speak "1d8 plus 3" (a setting offers "1 d 8"), ranges "4 to 11", modifiers with sign.
- The mod's own strings also include direction words and dice wording.

## 20. Help system (additions to base §15)

`IHelpContext` per screen and play mode; highest-priority active context wins (reaction prompt > targeting > combat > dialogue > exploration). Help text also names the active cues.

## 21. Configuration (additions to base §16)

RPG settings besides base §16's: per-category announcement toggles (barks, companion reactions, dice details, enemy turn detail), direction style (clock/compass/screen-relative), units, dice wording, and every assist (off unless chosen).
