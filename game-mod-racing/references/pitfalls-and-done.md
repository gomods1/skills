# Racing games: pitfalls and definition of done

Part of **game-mod-racing**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 22. Pitfalls checklist

Everything in base §18, plus:

- Mod active in an online session, submitting a time to a leaderboard, or injecting into a game whose anti-cheat runs offline too.
- Telemetry ignored when the game offers it; or telemetry trusted without verifying units and axes.
- Struct offset, spline format or coordinate convention guessed instead of read.
- Left and right taken from world or camera axes instead of the car's forward direction; the lateral offset sign flipped on some tracks.
- A corner's direction wrong or a corner missing in the track model; the model never plotted and compared with the map.
- Severity graded from the angle turned instead of the radius and speed; a long sweeper called "hairpin".
- Braking cues at fixed distances instead of from speed and time; no reaction time; cues validated by ear only, never against the lap log.
- Corner calls spoken after the corner started; speech queue running behind the car; lap times spoken in the middle of a braking zone.
- Cues fired twice after a rewind or reset, or not re-armed so the next pass is silent.
- Mod cues masking the engine and tyres, or duplicating the game's own track-position cue with a different mapping.
- Cues or speech during replays, the track flyover, photo mode, the auto-driven pit lane, results.
- Mod keys sharing a key with a driving binding (look back, handbrake, rewind, camera); a held mod modifier while steering.
- Drive-time queries, menus or settings reachable only from the keyboard; mod gamepad chords built on buttons the game uses; spoken "A" to a player holding a PlayStation pad.
- The mod writing the controller's rumble over the game's; a pad opened exclusively; Steam Input and raw HID both read, so every press counts twice.
- Steering Guide driven by the car's nose instead of its velocity; normal and inverted confused or swapped; the listener rotated instead of the player car's emitters moved; a guide that flips side during a spin; one look-ahead for keyboard and gamepad.
- Car grids with thumbnails only; stats bars without numbers; tuning sliders without units; career objectives unannounced.
- Game-side assists unreachable or unexplained; mod assists on by default or silent in split-screen.
- Credits, cars or progression touched by a debug helper; game track files or sounds shipped.

## 23. Definition of done

Everything in base §19, plus:

- [ ] Every row in `SCREENS.md`, race states included, is **verified**.
- [ ] A **blindfold run** has covered the career to its end, every event type and every track, with every finding fixed or recorded as a known issue.
- [ ] While driving, the player can always know without sight: where the car is between the edges, what the next corners are and how tight, when to brake, turn in and accelerate, when a wheel leaves the track and onto what, which way the car points after a spin, which cars are alongside, behind and ahead, their position, gaps and lap, and every flag, penalty and warning.
- [ ] Every track and layout has a validated track model (plotted, compared with the map, lapped by the test driver and by the player), with corner names where the game has them.
- [ ] The Steering Guide works in normal and inverted direction, was tuned with the player on their own device, and the test driver laps every track on its pan alone.
- [ ] Every mod function needed in a race or in menus is reachable from the gamepad without conflicting with the game's controller bindings; the game's rumble is untouched.
- [ ] The game's own accessibility features and driving assists are detected, documented, reachable and not duplicated or contradicted.
- [ ] Cue latency measured at 40 ms or less; no co-driver call dropped past its deadline on a clean lap; input latency unchanged by the mod.
- [ ] No cues or speech outside live driving; no repeated or missing cues after rewinds and resets.
- [ ] The mod is inert online, verified; progression and currency untouched.
- [ ] Track models and calibrations are tagged with the build.
- [ ] `TRACKS.md`, `CUES.md` and `TELEMETRY.md` (if any) are current, and the README also covers the cue glossary, the severity scale, the presets and the assists disclosure.
