# Fighting games and boxing/MMA sims: pitfalls and definition of done

Part of **game-mod-fighting**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 22. Pitfalls checklist (additions to base §18)

Everything in base §18, plus:

- Mod active in an online match, or injecting into a game whose anti-cheat runs offline too.
- Struct offset, move ID or attack property guessed instead of read; frame data taken from a website for another patch.
- Reading render state instead of sim state: cues a frame late, or missing frames during slowdown.
- Work, logging or allocation inside the sim tick; added input latency.
- Mod keys sharing a key with a fight binding; a held mod modifier breaking motions.
- Left/right used in move notation instead of forward/back; facing assumed from x instead of read.
- Side switch not cued; the player's "back" silently becomes "forward".
- Distance measured between centers instead of between bodies; ranges computed but never calibrated.
- Attack cue fired when the hitbox appears instead of when the move starts; cues for unreactable jabs drowning the useful ones.
- Mod cues masking the game's own hit, block and footstep sounds, or duplicating the game's own accessibility cues with a different mapping.
- Cues or speech during cinematics, intros, win poses, move list demos, replays; repeated cues after a training reset or rollback.
- Speech queue running seconds behind the fight; combo summaries arriving during the next exchange.
- Character select grid with portraits only; move list glyphs skipped or spoken as file names; finisher windows and QTEs unannounced.
- The other player's cursor or choices on a local versus select screen unannounced.
- Currency or progression touched by a debug helper.
- The whole roster read when character select opens.

## 23. Definition of done (additions to base §19)

Everything in base §19, plus:

- [ ] Every fight-state row in `SCREENS.md` is **verified**.
- [ ] A **blindfold run** has covered story mode to the credits, every tower/ladder type, every trial type and every tutorial, with every finding fixed or recorded as a known issue.
- [ ] In a fight, the player can always know without sight: which side they are on and when it changes, how far the opponent is in their own range vocabulary, when the opponent jumps and where they will land, how the incoming attack must be blocked (for every reactable move), where projectiles are, how close each fighter is to the wall, what each bar holds, and what just happened.
- [ ] Every character's move list is readable in every notation style, and every move's attack property feeds the cues.
- [ ] Training mode is fully usable: settings, recording, drills, input readback, last move and frame advantage.
- [ ] Cue latency measured at two frames or less; input latency unchanged by the mod.
- [ ] The game's own accessibility features are detected, documented, and not duplicated or contradicted.
- [ ] No cues or speech outside live fight frames; no repeated cues after resets.
- [ ] The mod's settings are reachable from the pause menu too (12.4).
- [ ] The mod is inert online, verified; progression and currency untouched.
- [ ] Range calibrations tagged with the build.
- [ ] `MOVES.md` and `CUES.md` are current, and the player-facing README also covers the cue glossary, presets and the assists disclosure.
