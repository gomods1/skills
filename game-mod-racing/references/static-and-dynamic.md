# Racing games: static extraction, track geometry, telemetry, dynamic analysis, lap log

Part of **game-mod-racing**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 4. Static extraction (additions to base §4)

### 4.1 Code

- [native] Beyond base §4.3, search strings for race flow ("Countdown", "Grid", "Formation", "Finish", "Lap", "Sector", "Checkpoint", "WrongWay", "Penalty", "Disqualified", "PitLane", "SafetyCar"), car state ("Gear", "RPM", "Slip", "Surface", "Damage", "Fuel", "TyreWear"), assists ("ABS", "TCS", "Stability", "BrakingLine", "SteeringAssist", "Rewind") and accessibility ("Narrat", "Audio Cue", "Blind", "TTS"): they lead to the enums and the functions that use them.
- [Unreal] Dump the SDK: vehicle pawn and movement component classes, the race/session manager, track spline actors, the HUD widgets and their bound properties.

### 4.2 Data

Extract and convert to text (base §4.4):

- **String tables** for every shipped language: car names, track and layout names, **corner names**, event and career text, tutorial and license test text, menu labels, loading tips, penalty and warning messages.
- **Car database**: per car, ID, display name, manufacturer, year, class, performance index, specs (power, weight, drivetrain), and the stats bars the game shows (speed, handling, acceleration, braking). `tools/cars_export.py` → one JSON.
- **Track database**: per track and layout, ID, name, length, number of corners if stored, sectors, pit lane, grid slots, weather and time-of-day options.
- **Tuning and upgrades**: parameter names, ranges and units, the game's own descriptions of each.
- **Default input bindings** for keyboard, controller and wheel: you need them before choosing a single mod key.
- **Game audio banks' event names** (not the sounds): the game's own accessibility cue, spotter and co-driver events show what it considers important and when it fires them.

### 4.3 Track geometry

Find the per-track files and formats (4.5 records the runtime side):

- **AI racing line**: the ordered point list or spline the AI follows, often with width, target speed, braking markers or gear hints per point. The single most valuable file in the game for this mod.
- **Track boundaries**: left and right edge polylines, or a drivable-surface mesh with surface material per triangle, or track-limit lines used for penalties.
- **Centerline / progress spline**: what the game uses to compute lap progress, position order and wrong way. Often separate from the AI line.
- **Checkpoints and sector lines**, start/finish, pit entry, pit speed limit start and end, pit boxes, grid slots.
- **Named zones**: corner names, landmarks, and, for rally, the stage's pacenotes if the game stores them as data (many rally games do: they are a ready-made co-driver script, 15.3).
- Export each track to `tracks_raw/<track>.json` with `tools/track_export.py`. Plot it (3) and compare with a screenshot of the in-game map.

### 4.4 Telemetry specification

If the game has telemetry output (2), write `TELEMETRY.md`: every field, its type, unit, coordinate frame and rate, with each field **verified** against a known state (stand still, drive at a known speed, stop across the line). Official formats still have undocumented units and axis conventions.

### 4.5 Build a map of the game

In addition to base §4.5, locate and document in `CLAUDE.md` and `STRUCTS.md`:

- The **physics tick**: the function that advances the simulation, the tick counter or physics time, and whether pause, rewind and replays stop, reverse or replace it.
- The **race/session manager**: session type (practice, qualifying, race, time trial, free roam), phase (loading, intro, grid, countdown, formation or rolling start, green, safety car, last lap, finished, cool-down, results), lap count and current lap, race timer, flags, penalties, finishing order.
- The **player car**: world position, orientation (forward, up, right), velocity and angular velocity, speed, gear, revs and rev limit, throttle, brake, steering and clutch inputs (the values the physics used, after assists), per-wheel slip, load and surface, fuel, tyre wear and temperature, damage per part, **distance along the lap** and lap progress, sector, position, lap times, delta, assists currently active.
- **Opponents**: the same fields (at least position, velocity, distance along the lap, race position, gap, name, car, pit state) for every car in the session, and how the list is ordered.
- **Track data at runtime**: where the loaded AI line, boundaries and progress spline live in memory (for games whose files you cannot read, this is the only source), and the function that projects a world position onto the track (the game computes distance along the lap and lateral offset for every car every tick: find it and call it or reimplement it).
- **Collision and surface**: the contact event (who hit what), the per-wheel surface query, the off-track / track-limit detector used for warnings and penalties.
- **Assists**: the braking line's state (the color per point is the game's own "brake here" model), the game's steering and braking assist code.
- **Input**: the per-tick input read for the car, from keyboard, controller and wheel, and where assists modify it: the raw stick and trigger values, and the steering, throttle and brake values after the game's deadzone, curve and steering assist.
- **Camera**: which view is active (cockpit, bonnet, chase); some games pan their own audio by camera.
- The **notification and message system** (base §4.5) here includes unlock and level-up popups and HUD messages (penalties, "box this lap").
- **Online state**: the object or flag that says "this session is online".

## 5. Dynamic analysis (additions to base §5)

### 5.1 Running the game

base §5.1 applies: windowed before debugging, the exe launched directly rather than through Steam, tracked by PID with a timeout. For racing, additionally:

- **Offline first**: confirm the game is offline (or in its offline mode) before injecting; record how you confirmed it.
- **Screenshots are your eyes**, especially for the minimap, braking line and HUD.
- **Drive input** with `SendInput` scancodes, or a virtual gamepad (ask first: driver) for analog steering and throttle; scheduled by the physics clock, not with sleeps.
- Tests that depend on Steam Input (12.4) need a launch through Steam with the user available (base §5.1).

### 5.2 Free practice is the laboratory

- **One car, one track, no opponents, no damage**: restartable in seconds.
- **Controlled changes**: drive forward and see which floats change (position, speed, distance along the lap); stop across the start line (lap counter, sector); drive onto grass (surface, track-limit flag); drive the wrong way; stop in the pit box. Match every reading to the HUD: **when your reader and the game's HUD disagree, your reader is wrong.**
- **The game's own AI as a test driver**: many games have an AI-driven demo, a replay, or a "watch the AI" mode; the AI follows the racing line, which gives the line in world coordinates for free.
- **Rewind** (if the game has it): exercise it early, because it makes the car jump backwards in time and every derived event must survive it (13.1).

### 5.3 The lap log

Build this in the first week. It is the single most useful instrument in a racing game mod.

- A recorder that, once per physics tick (or telemetry packet), writes a CSV row: tick, session phase, lap, distance along the lap, position, orientation, velocity, speed, gear, revs, inputs, per-wheel surface and slip, lateral offset from the track model's reference line (once 13.4 exists), and for each opponent: distance along the lap, lateral offset, speed, race position.
- First version: the telemetry listener, or an external Python memory reader (verify no ticks are missed). Final version: the mod's own tick hook writes it (debug build only).
- Pair it with a screenshot every N ticks and with the mod's cue log and speech log, all keyed by tick.
- Everything later (track model accuracy, braking points, cue timing, scenario checks) is checked against the lap log. A plot of one lap (speed against distance, lateral offset against distance, with the cue log overlaid) is how you review a lap you cannot see.

### 5.4 Debuggers and RAM

Write breakpoints on the lap counter catch the line-crossing logic; on distance along the lap, the track projection function; on the wrong-way flag, its detector; on fuel, the consumption code. Document each in `PATCH_TARGETS.md` with the build.
