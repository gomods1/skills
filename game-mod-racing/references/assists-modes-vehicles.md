# Racing games: driving assists, modes around the race, other vehicles

Part of **game-mod-racing**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 16. Driving assists

Optional, configurable, disclosed (genre rule G5), decided with the user. Many blind racing players want to drive the car themselves with the information added; others want to enjoy the career with more help. Presets let each choose.

### 16.1 The game's own assists first

Racing games ship a full set of assists: braking assist (auto-braking before corners), steering assist (the car follows the line), stability and traction control, ABS, automatic gears, auto-clutch, launch control, damage off, rewind, AI difficulty, "catch-up" AI, collision ghosting. Read each one's current state, make every setting reachable with its description, and explain in help what each does for a blind driver. A game that offers steering and braking assists already solves most of the car control; the mod's value is then the information that lets the player *choose* when to trust them and still race: corners, position, opponents, race state.

### 16.2 What the mod adds on the information side (not assists)

Everything in sections 13 to 15 is information and is on by default: cues, calls, spotter, status. Information is not an assist.

### 16.3 Mod-side assists

Only where the game's own assists fall short, off by default:

- **Steering assist on the mod side**: blend a small corrective steering input toward the Steering Guide's target point (14.5) into the player's own input. It needs the car's input path (12.2) and must fade to zero the moment the player steers against it. Harder to build and more rewarding than autopilot.
- **Braking assist on the mod side**: brake to the corner's target speed if the game has none.
- **Reset helper**: after a crash or spin, a key triggers the game's own "reset to track" (never a mod teleport) and announces where the car was placed.
- **Autopilot** for free-roam travel [open world]: the game's own AI driving task to the waypoint, cancelled by any input (game-mod-shooter's driving assists, in its *Driving and other vehicles* section).
- **Pit helper**: the game's own auto-pit lane driving if it has one.

### 16.4 Split-screen and local play

In local multiplayer against another person, the mod announces to both players which assists (the game's and the mod's) are on at the start of each race, and assists never run silently. Cues follow the blind player's car; with two blind players, two cue sets need separate output devices: a later milestone; design the audio engine so a second device is possible.

## 17. Modes around the race

### 17.1 Career and championships

The calendar as a list (event, track, car restriction, status, reward); standings as a list with points and gaps; level-ups, rewards and unlocks spoken once and kept in the Events buffer. Before each event: track, rules, and the recommended car or class. Anything the career decides for the player (car assigned, rival introduced, objective like "finish top 3" or "overtake 5 cars") is announced, and objectives in-race are tracked and announced as they progress ("overtakes: 3 of 5").

### 17.2 Garage, dealer, upgrades and tuning

Menu work (base §10) with the readers in 10.4: car lists with filters, stats as numbers, upgrade deltas, tuning sliders with units and the game's help text. Tuning is where sighted players read graphs (gear ratios, suspension travel, telemetry screens): read the numbers behind them. Offer the game's own "auto-upgrade" or "recommended tune" options prominently.

### 17.3 Time trial, license tests and tutorials

- **Time trial and hot lap**: the best mode for learning a track with the mod: no opponents, instant restart. Announce lap validity and invalidation reasons; ghosts are offline only (never download other players' ghosts while the mod is active, genre rule G1). A ghost of the player's own best lap can be used as a spotter target: "ghost 0.4 ahead".
- **License tests and driving tutorials**: read every instruction; announce the target (a cone, a line, a time); turn visual targets (stop in the box, brake at the cones) into beacons and distance calls from their positions; announce the result and the medal thresholds.

### 17.4 Event types

- **Circuit race**: everything above.
- **Time attack and qualifying**: invalidated laps, out-lap and in-lap announced, the flying lap start.
- [rally] **Stages**: stage length and splits, the co-driver (15.3), the service park and its repair time budget as a list, road conditions and weather.
- **Drift**: the score, combo multiplier, zones and their start and end (beacons), drift angle as a tone (pan by angle, pitch by speed), and the "combo lost" event.
- **Drag**: the tree (a cue per light, or the game's own sound), the launch, the shift point per gear (a shift cue matters here), reaction time and elapsed time.
- **Elimination, checkpoint, time-extension races**: the rule stated before the start; the danger state announced ("last place in 10 seconds", "checkpoint in 300, 6 seconds left").
- [kart] **Items and battle**: items held, when to use them, incoming items and their direction, balloons or lives.
- [open world] **Free roam and street racing**: event markers as a browser list with guidance to them, point-to-point races with a route (the track model is built from the route, not a lap), speed traps and zones, the world map. Use game-mod-shooter's *Navigation assistance* and *Driving and other vehicles* sections for everything off the event.

### 17.5 Replays and photo mode

Announce them and their controls, keep the live guard closed, and offer the race summary from the Race log. Photo mode is cosmetic: announce it and how to leave.

## 18. Motorcycles, trucks, and other vehicles

- **Motorcycles**: rider falls instead of spins, lean angle as the corner variable, separate front and rear brake, wheelies and stoppies; a crash resets the rider: announce it and the time lost.
- **Trucks, off-road and rally-raid**: navigation across open terrain by roadbook and waypoints rather than a track: beacons and heading guidance to the next waypoint, the roadbook read as a list, terrain hazards (drops, water, dunes) as warnings.
- **Oval racing**: the spotter is the whole job (15.4); corners are few and similar; drafting (a cue when in the draft), pit strategy and cautions dominate.
- **Boats, aircraft, futuristic anti-gravity racers**: the same track model applies where there is a course; add height or depth where it matters (pitch per 14.7).
