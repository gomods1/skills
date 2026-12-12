# Racing games: cue engine, cue families, timing, mapping, glossary, speech in the race

Part of **game-mod-racing**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 14. Audio cues

base §13.7 and 13.8 hold the shared cue engine, genny-reloaded, the cue types, the one mapping, the glossary and the speech scheduler. This section holds the racing tuning.

### 14.2 The engine (additions to base §13.7)

- **Panning**: stereo panning is the default (base §13.7) because "left or right of the car" is the most important axis. Offer HRTF (Steam Audio or OpenAL Soft) for opponent cues on headphones, where "behind" matters.
- **Latency**: budget from the physics tick in which the state changes to sound leaving the speaker: the hook or telemetry packet (1 to 2 ms), the mod thread (under 1 ms), the audio buffer (WASAPI shared mode, 10 ms or less). Target **under 40 ms**; measure it (21.6). At 200 km/h a car covers 2.2 meters in 40 ms: late cues put the braking point in the wrong place.
- **Lead time instead of speed**: cues about the road ahead (corners, braking) are scheduled by **time to reach** at the current speed, not by distance, and must include the player's reaction time (a setting, default around 0.5 to 0.8 seconds for audio cues). Distances are recomputed every tick as the car accelerates or brakes.
- **Voice budget**: at most one continuous voice (track position), one repeating voice (opponent proximity or the current corner's beacon), and one-shots. Urgent one-shots (brake, wall) duck the continuous voice.
- **Volume**: recommend in the README that players lower the game's music, not the engine and tyres.

### 14.3 Generated cues (additions to base §13.7)

- **Stay out of the engine's way**: engines fill roughly 50 Hz to 1 kHz and their harmonics climb with revs; tyre squeal sits in the low kHz; wind is broadband noise. Put cues in narrow bands, short (20 to 150 ms) with clean attacks, test them at full revs on the longest straight, and never resemble the game's own beeps (lap line, pit limiter, shift light).
- **Fatigue**: a race lasts minutes to hours. The continuous position tone is soft and can be set to "only near the edge"; corner and braking cues are sparse by nature; every family can be turned off or reduced.

### 14.4 Cue families

| Family | What it tells | Trigger and design |
|---|---|---|
| **Track position** | Where the car is between the track edges (or relative to the racing line) | Options, choose with the user: **(a) continuous tone** panned by lateral offset *d* relative to the track width, so a centered car sounds centered and a car near the left edge sounds hard left; pitch or filter rises near the edge; **(b) edge-only**: silent in the middle band, a soft tick-rate rising as the car approaches an edge, panned to that edge; **(c) racing-line mode**: pan by offset from the racing line instead of the center, useful for players past the beginner stage. **(d) look-ahead**: pan by the direction to a point 1 to 2 seconds ahead on the line, which tells the player where to steer rather than where they are (game-mod-shooter's look-ahead steering). **(e) the Steering Guide** (14.5, Forza Motorsport, Top Speed): (d) carried by the car's own engine and tyre sound or by a guide tone, with a normal and an inverted direction. Build (e) first; try (a) and (b) with the user as a second layer for the edges. |
| **Upcoming corner** | A corner is coming: direction, severity, distance | A spoken co-driver call (15.1) at a lead time, plus an **approach cue** panned to the corner's direction (left or right) with pitch by severity; optionally a **countdown** of three tones rising in pitch toward the turn's start (Forza's turn cues). In a chain of linked corners, count down only before the first. |
| **Braking point** | Start braking now, and how hard | A distinct, urgent one-shot at the braking point computed from the current speed (13.4), fired reaction-time early; or Forza's form, a repeating cue while approaching whose **rate says how hard to slow** (slow repeat = lift, fastest = full brakes). A second cue if the car is still too fast half-way through the braking zone. |
| **Turn-in** | Start turning now | A short tick panned to the corner side at turn-in *s*. |
| **Apex** | You are at the tightest point; hold the line | A click at the apex *s*, panned to the inside. |
| **Exit / throttle** | The corner opens; accelerate | A rising sweep at the exit or at the point where full throttle is possible (from curvature and the recorded lap's throttle trace). The exit of the last corner in a chain is pitched higher still, to say "series over". |
| **Heading** | The car points off the road direction (spinning, sliding, facing a wall after a crash, facing the wrong way) | A warning when the heading error grows beyond what cornering explains; "wrong way" in speech; after a spin, a guidance tone that tells which way to steer to face down the track. |
| **Edge and off-track** | A wheel has left the track; which surface | Proximity to the edge: panned hard to that side, pitch and rate rising, a constant tone right at the edge (Forza's track limit cues). Off: an unmistakable two-note "out" when the car is over the limit (define it as the game does, for example three wheels), the same two notes reversed on "back in"; a surface-specific texture while off (grass, gravel, sand). Track-limit risk: a warning where the game counts track-limit violations. |
| **Wall and barrier** | A wall is close to the side the car is drifting toward | A proximity cue panned to the wall, only when the runoff is short or absent (13.4) and the car is closing on it. Street circuits and rally stages need this most. |
| **Opponents** | Cars close by: alongside, closing from behind, close ahead | A **spotter layer**: a positioned tone per car within a few car lengths, panned by its side, with rate by closeness; a distinct "overlap" state when a car is alongside (turning in on it causes a crash); "clear" when it is gone. A soft closing-fast cue for a car approaching quickly from behind, and for a slow or stopped car ahead (after a crash, in a rally stage, on a formation lap). Speech adds names and "car left", "three wide" (15.4). |
| **Pit lane** | Pit entry ahead, speed limiter zone, pit box | A cue at the pit entry commitment point when the player has chosen to pit; a limiter start and end cue; the box as a beacon with distance. |
| **Gear and revs** | When to shift | Optional (the engine note already says it): a short tick at the shift point, only for automatic-gear learners switching to manual, or for games whose engine sound is masked by the soundtrack. |
| **Checkpoints and laps** | Line crossings | A soft tick at sector lines and a distinct one at the lap line; the game's own beep often covers it. |
| **Collision** | Contact with a car or wall, and which side | Usually clear from the game's sound; add a panned one-shot only where it is not. |
| [kart] **Items** | An item box ahead, an item incoming (homing, from behind), a hazard on the track | Beacons for item boxes and hazards on the line ahead; an urgent warning panned to the incoming item's direction. |
| [rally] **Stage** | Crests, jumps, water splashes, narrowing, "don't cut" | Mostly co-driver speech (15.3); cues for jumps (take-off, landing) and for the car being close to a drop or a tree line. |

[open world] Free roam needs game-mod-shooter's road guidance on top: GPS route following, turn-by-turn directions, traffic sensors and destination beacons (game-mod-shooter's *Navigation assistance* and *Driving and other vehicles* sections), because there is no fixed lap to learn.

### 14.6 Timing is information

- Compute every road-ahead cue from **time to reach** at the current speed, plus the player's reaction time. A braking cue at a fixed distance is too early in a slow car and too late in a fast one.
- Re-evaluate the braking point every tick: if the car brakes early, the "brake" cue does not fire; if it arrives faster than expected, it fires earlier.
- Each corner's cues fire **once per pass**, re-armed after the corner exit or on rewind/reset (13.1). A car that spins mid-corner does not get "apex" twice.
- **Learning mode**: the first laps on a new track can use earlier, more generous cues (longer lead times, lower target speeds); a setting brings them closer to the limit as the player improves. The game's own difficulty and braking assists do the same thing on the car side.
- **Validate against the lap log**: overlay the cue log on a lap's speed trace. A braking cue that fires after the recorded lap has already braked, or long before, is wrong.

### 14.7 One mapping for the whole mod (additions to base §13.7)

base §13.7's mapping applies, with these racing meanings:

- **Pan** = left/right relative to the car's forward direction (corner direction, edge side, opponent side, wall side).
- **Pitch** = severity for road-ahead cues (tighter corner, harder braking = higher), height for crests and jumps, closeness for things on the track (opponents, walls) where severity does not apply. Document which in `CUES.md`. This racing mapping is a deliberate exception to base §13.7's pitch rule, approved by the user (2026-12-01).
- **Repetition rate** = closeness in time (approaching turn-in, closing opponent, closing edge).
- **Muffled** = behind (opponents behind, HRTF or low-pass).

### 14.8 Glossary and practice (additions to base §13.7)

- **Audio glossary**: the example positions are left, right, gentle, sharp, near, far, with a spoken description, as the game-side precedents do.
- **Practice**: a **guided lap** in free practice at a low, fixed target speed with every cue on and every corner explained in speech; then the same lap faster. A "corner walk-through" key speaks the whole track's corner list (the Track buffer).
- **Presets**: "learning" (Steering Guide on with a generous look-ahead, track position continuous, every corner call and cue, generous timing), "racing" (Steering Guide, edge-only position, corner calls, braking and apex, spotter), "expert" (braking cue and spotter only), "game's own cues only" (mod cues off, speech on). Chosen in the mod's settings (section 19), never cycled by a key.

### 14.9 Speech in the race (additions to base §13.8)

- The scheduler's **time-to-live** is short in races: a corner call not spoken before its turn-in point is dropped; a position update older than a few seconds is replaced.
- **Co-driver calls have their own channel** with the highest normal priority and a deadline tied to track position, not to wall time (15.1).
- **Speak on straights**: hold normal-priority race messages (lap times, gaps, standings) while the car is braking or cornering, and release them on the next straight long enough to hear them, estimated from the track model and the current speed.
- **Terse phrasing**: "P5, plus 1.2", "fuel 3 laps", "car left", "box". The long form goes to the Race log.
- Verbosity levels, a setting (section 19): **off** (cues only), **essentials** (co-driver calls, flags, penalties, finish), **standard** (plus position changes, lap times, gaps at lap lines), **verbose** (plus corner names, sector splits, gaps every straight).
