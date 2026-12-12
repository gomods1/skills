# Racing games: playtesting harness, coverage, edge cases, latency measurement

Part of **game-mod-racing**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 21. Playtesting (additions to base §17)

### 21.1 The harness

base §17.1's harness, with these racing parts:

| Need | Implementation |
|---|---|
| **Eyes** | Shots named by tick: `shots/<session>/<tick>_<label>.png`. |
| **Hands** | Scancodes held for measured durations, or a virtual gamepad for analog inputs (ask first: driver). A **test driver**: a script that steers on the Steering Guide's pan alone (14.5) and brakes at the mod's braking points, using only the mod's cue logic. If it can lap the track, the cues carry enough information; if it crashes, find out which cue was missing or late. |
| **Ears** | The speech log and the **cue log** (cue name, parameters, tick, *s*, audio timestamp), tailed per step. |
| **State probe** | The lap log (5.3) and its plots: the ground truth for position, speed and surface. |
| **Memory** | `PLAYTEST.md` sessions record mode, car and track, and findings with shot and tick references. |
| **Reset** | The game's restart race, reset to track. |

Harness rule added: never send keys unless the mode is offline.

### 21.2 Coverage map

- **Race states**: every row of the race-state table, in free practice and in a race against the AI.
- **Tracks**: every track and layout: model built and plotted, corners checked against the map screenshot, corner names mapped, pit lane, a clean lap by the test driver, a lap by you with the cue log reviewed against the lap log.
- **Cars**: every car class (braking constants and target speeds vary by class), at least one car of each drivetrain, a manual-gear car.
- **Modes**: career to its end, every event type, every license test and tutorial, time trial, split-screen, every weather and night condition (the game's audio changes in rain).

A row is covered when it has a screenshot or lap-log excerpt, a speech and cue log excerpt, and a verdict.

### 21.3 Save and profile library

Milestone profiles for the library (base §17.3): fresh profile, career chapters, cars owned. Server-side progression is not yours to reset or manufacture (genre rule G15): plan routes that reach states naturally.

### 21.4 Edge-case matrix

In addition to base §17.4:

**Menus**

- Car grids with hundreds of cars, locked and unowned cars, filters that empty the list, the car-compare screen.
- Tuning sliders at their limits, unit changes (metric/imperial), reset to default.
- Pause during a braking zone, during a pit stop, during the countdown; unpause into a corner.
- Controller or wheel disconnected prompts, keyboard as the only device, rebinding keys and buttons (the mod rereads bindings).
- Gamepad: an Xbox and a PlayStation pad (spoken button names match), Steam Input on and off (no double presses; Steam Input needs a launch through Steam with the user available, base §5.1), the pad disconnected and reconnected mid-race, two pads in split-screen (the mod reads the blind player's pad), switching between keyboard and pad (help and the guide's per-device settings follow).

**Drive**

- Hairpins, chicanes, esses, long sweepers that tighten, flat-out kinks, blind crests, corners immediately after a long straight (highest braking speed), consecutive corners of the same direction.
- Starting from the pit lane, from the back of the grid, rolling starts, a start with a car stalled ahead.
- Three wide into the first corner, being lapped, lapping, a car spinning ahead, a car stopped on the racing line.
- Off track on every surface, a spin to face backwards, a crash into a wall, reset to track, rewind into the middle of a braking zone.
- Wrong way after a spin, driving the track backwards, taking a shortcut the game penalizes.
- Rain, night, fog (the game's own audio changes; cues must still cut through).
- Pit stop with every option, pit lane speed limit, pit entry missed.
- Last lap, photo finish, finishing under a penalty, retirement, disqualification.

**Timing and robustness**

- Cue latency (21.6) at the game's supported frame rates and at the lowest graphics settings; with and without vsync.
- The mod's per-tick cost and input latency (genre rule G4) measured, before and after the mod.
- The game patched: build gate announces it; track models and braking calibrations marked stale.

### 21.5 Scenario checks

Run from a debug key in free practice, each with an expected result against the lap log:

- "Car centered on the straight → position tone centered; move to the left edge → tone hard left and more urgent."
- "Steering Guide, normal: car on the racing line on a straight → pan centred; 2 m right of the line → pan left; on the line approaching a left corner → pan moves left one look-ahead time before turn-in. Inverted: the same three, pan mirrored."
- "Steering Guide during a spin → hands over to the heading cue; pan never flips side as the car rotates."
- "Approaching a right hairpin at 200 km/h → call spoken and finished before the braking point; braking cue reaction-time early; turn-in, apex and exit cues at their *s* on the right side."
- "Approach the same corner at 120 km/h → braking cue later or not at all."
- "Rewind to before the corner → the call and cues fire again, once."
- "AI car alongside on the left → overlap cue left, 'car left' spoken once, 'clear' when it drops back."
- "Two wheels on the grass → edge detent on that side, grass texture, 'back on' tick when returning."
- "Spin to face backwards → heading warning, 'wrong way', guidance tells which way to turn."
- "Replay plays → no cues; race summary available."

Rerun all after every change to the spatial model, the track model, the event deriver or the cue engine.

### 21.6 Latency measurement

- **Cue latency** (base §13.7's loopback method, run alongside the lap log): mark the tick of each triggering state (the car crossing a braking point, a wheel leaving the track); report the distribution in milliseconds and in meters at the speed at that point. Target: 40 ms or less (14.2).
- **Input latency**: compare the tick at which the game reads an injected input with and without the mod loaded, over many samples; any difference is a bug (genre rule G4).
- **Speech**: time from event to the speech call; how many co-driver calls were dropped past their deadline per lap (any dropped call on a lap means the lead time or verbosity is wrong).

### 21.7 Sighted pass, then blindfold pass

**Sighted pass (mapping)**: drive with screenshots and the lap log, to learn each screen, track and mode and fill the inventories. Every mismatch between what the screenshot shows and what the mod said or cued is a finding.

**Blindfold pass (proof)**: using only the game's bindings and the mod's keys, and deciding only from the speech and cue logs (you cannot hear; read the cue log as the player would hear it, in order, with timing), navigate from the main menu to a car and a track, complete a clean lap, then a race against the AI. The test driver (21.1) is the automated version: it drives only on the mod's cue logic. The user (or a blind tester) must do their own monitor-off sessions at each milestone (base §17.6): perception of cues against the engine, masking, lead times and fatigue can only be judged by ear.

Keep going until a blindfold run has covered the career to its end, every event type and every track.

### 21.8 Debug loop

base §17's loop, launched offline, with:

- **Wrong cue or call**: find the tick in the lap log, plot the lap around it with the cue log, compare with the track model, fix the model or the timing, rerun the scenario checks.
- **Development helpers** behind a debug flag, acting offline only and never on server-side progression (genre rule G15).
