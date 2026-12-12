# Racing games: snapshots, race flow, spatial model, track model, HUD

Part of **game-mod-racing**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 13. Race foundations

### 13.1 Snapshots and events

- **TickSnapshot** per physics tick or telemetry packet (5.3): everything in 4.5 for the player's car, opponents and the session. The previous snapshot is kept; **events are derived by comparing the two** (lap completed, sector crossed, position changed, surface changed, gear changed, off track, back on track, wrong way started and ended, pit entered, flag changed, contact), unless the game gives them exactly through a hook or a telemetry flag (prefer those for penalties, contacts, lap validity).
- **The live guard**: cues and race speech only while the car is under the player's control on track. Silent during loading, intros, the camera flyover of the track, replays, photo mode, the automatic pit lane drive if the game takes control, the results screen, attract mode and menus. Centralize in one `LiveGuard`.
- **Rewind, resets and restarts**: rewinding or a "reset to track" moves the car backwards or sideways instantly. Detect a physics time or distance along the lap that jumped, discard events derived across the jump, and re-arm every corner and braking cue ahead of the new position (so the corner the player rewound to is called again). Never play a cue twice for the same corner pass.
- **Pause**: status keys, buffers and help work while paused; drive cues stop and resume after. Use real time for UI timers and physics time for drive cues.
- **Priorities** (base §13.1) in a race: *urgent* (braking point, car alongside when turning in, wall or edge imminent, wrong way, crash), *normal* (corner calls, position changes, lap times, flags, penalties), *ambient* (sector splits, gaps to cars far away, corner names).
- **Floods**: a first corner produces a burst of position changes and contacts. The Race log gets every line; speech gets one summary when things settle ("up to 5th"); cues carry the immediate information (cars alongside).

### 13.2 Race flow

Announce, through `LogEvent`:

- **Before the race**: track and layout, laps or duration, weather, grid position of total, the car, rules that matter (damage, fuel, tyre wear, mandatory stop), and who is directly ahead and behind.
- **Countdown and start**: the game's own lights and beeps usually cover it; add a cue on "go" only if the game's start signal is visual only. Rolling starts and formation laps: announce "formation lap, hold position", the pit lane speed limit if applicable, and when racing begins.
- **Laps**: at each lap line: lap number ("lap 3 of 10", "final lap"), lap time and delta to best, position if it changed. Sector splits at ambient verbosity, with the game's colors turned into words ("personal best", "slower").
- **Flags and safety**: yellow (where: sector or corner), blue (a faster car is lapping you, let it by), safety car and virtual safety car (pace, no overtaking, when it comes in), red flag, black and white (warning), black (disqualified), chequered.
- **Penalties and warnings**: track-limit warnings and their count, time penalties, drive-through or stop-go instructions, lap invalidated (time trial and qualifying).
- **Finish**: finishing position, total time, gap to the winner, best lap, penalties applied, rewards; then the results screen as a list.
- **Things the HUD flashes**: "wrong way", "lap invalidated", "pit window open", "box this lap", damage warnings, fuel warnings, tyre warnings, low battery or boost (hybrid systems, kart item counts).

### 13.3 Spatial model

Getting geometry wrong breaks every cue silently: left and right swapped, "ahead" pointing sideways, a corner called as right when it goes left. Establish **in the running game** and write into `CLAUDE.md`:

- **World axes and units**: which axis is up, units (verify by driving at a known speed from the speedometer and differencing position), handedness.
- **Car frame**: forward, right and up vectors from the car's orientation; "left" and "right" are always **relative to the car's forward direction**, never world or camera. Verify by passing a known car on its left.
- **Track frame**: every position is also expressed as **(s, d)**: *s* is distance along the lap from the start line on the reference line, *d* is signed lateral offset from it (define and document which sign is left). Speed along the track and heading error (angle between the car's forward and the track direction at *s*) come with it. Almost every cue in section 14 is a function of *s*, *d*, speed and heading error.
- **Which reference line**: the track **centerline** (for "where am I between the edges") and the **racing line** (for "am I on the fast line") are both useful and different. Keep both; say which one each cue uses.
- **Track width at s**: distance from the reference line to the left and right edges (from boundary data, or measured, 13.4). "Near the edge" is meaningful only relative to width.
- **Opponents in the car frame**: bearing and distance from the player's car, and their (s, d): "alongside on the left" means Δs about zero and Δd to the left. Overlap is computed from car lengths, not centers.
- **Direction language**: left/right with severity for corners (15.1); "on your left", "behind", "ahead" for cars; meters or car lengths for short gaps, seconds for race gaps. Distances as the co-driver would say them ("100", "50", "into"), in meters or feet as set in the mod's settings.

### 13.4 The track model

The heart of the mod. A sighted driver sees the road ahead; the mod must *know* the road ahead. Build, for each track and layout, a **TrackModel** once and cache it to disk with the build:

- **Reference lines**: the racing line and the centerline as polylines resampled at a fixed spacing (1 to 2 meters), with *s* at each point, the direction, and the **left and right edge distances**.
- **Sources**, best first: the game's own AI line and boundaries (4.3 or 4.5); the game's progress spline with widths; **recorded laps**: drive (or let the game's AI or a replay drive) several laps, recording positions from the lap log, and average them into a line; measure the edges by driving along each edge slowly, by raycasting sideways against the track's collision or surface, or by sampling the per-wheel surface query. Record in `TRACKS.md` which source each track uses.
- **Curvature and corners**: compute signed curvature along the line (smoothed over a few meters), then segment into **corners** where curvature exceeds a threshold for long enough: each corner has entry, turn-in, apex and exit *s*, direction, minimum radius, total angle turned, and whether it tightens or opens. Merge chicanes and esses into named complexes; keep kinks that do not need a lift as "flat" corners.
- **Severity**: a per-corner grade on a scale (15.1) from the radius and the speed it can be taken at, not from the angle alone (a long sweeper and a hairpin can both turn 180 degrees).
- **Target speeds and braking points**: for each corner, a target speed from its radius and a grip constant for the current car (tuned per car class, or better, **measured**: the speed the game's AI or a good lap carries through it, from the lap log or the AI line's own speed field). Braking distance from the current speed to the target speed with a deceleration constant for the car, measured from the lap log. The game's own braking line (4.5) is ground truth where it exists: read its per-point colors.
- **Names**: corner names from the game's string tables (4.2) mapped to corner *s* ranges, and the corner number; landmarks; pit entry and exit; the start line; sectors.
- **Elevation**: crests (the car goes light, a blind crest hides the corner beyond), dips and compressions, from the line's height profile. Rally co-drivers call these; circuit drivers use them.
- **Surface**: kerbs, grass, gravel, sand, walls, and runoff type next to each corner (from surface data or measured), so "off track" can say how bad it is and cues can warn about walls close to the edge.
- **Check**: plot the model (3): line, edges, corners with their grades, braking points. Compare with the game's map screenshot and the in-game braking line, then drive it with the cues. A wrong corner direction or a missing corner is the worst bug this mod can have.
- `tools/track_builder.py` builds and validates; the mod loads `tracks/<track>_<layout>.json`. If a model is built from recorded laps, it is the mod's own data and can ship; if it is extracted from game files, generate it on the player's machine at first load instead (base §1: ship no game assets).

### 13.5 Status and HUD

Keys and threshold events for everything the HUD shows: position of total, gaps ahead and behind (seconds), lap of total or time left, current, last and best lap, delta (a live "plus 0.3" is too fast for speech: offer it on demand and at sector lines), speed, gear, revs and the shift light (the game's engine sound usually suffices; a cue on the shift point is optional, 14.4), fuel and laps of fuel remaining, tyre wear and temperature per corner, damage per part, active assists, boost/DRS/push-to-pass availability, [kart] items held and incoming items. Threshold crossings are events with a short cue plus speech on the next straight: fuel for two laps, tyres worn, damage that affects the car, DRS available.

Anything the HUD shows only as color or flashing (a sector turning purple, a delta bar going red, the minimap dot of a car closing fast, the braking line turning red) becomes an event, a cue or a Race log line.
