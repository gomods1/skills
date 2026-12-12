# Real-time 3D action: audio cues

Part of **game-mod-shooter**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 10. Audio cues (additions to base §13.7)

base §13.7 holds the cue engine, generated cues, cue types, the one mapping, the glossary and practice; base §13.8 holds speech timing. This section adds the action-game precedent and tuning.

### 10.1 Precedent

Aiming at a moving enemy, keeping a car in its lane or walking along a pavement needs feedback within tens of milliseconds, continuously, about several things at once. Commercial games that made action play possible without sight did it with **supplementary sounds**, and their designs are the reference for this section:

- **The Last of Us Part II** (and the Part I remake): *enhanced listen mode* sends out a scan on a button press, and every item or enemy found plays a cue at its location, with **pitch encoding height relative to the player**; scan range and duration are adjustable. *Navigation assistance* turns the camera toward the next story direction with one button, or toward the last scanned target. *Traversal audio cues* mark jumpable gaps, climbable ledges, squeeze-throughs, crouch spots, pickups and breakable glass; *combat audio cues* mark enemies aiming at the player, incoming melee, grab prompts and successful hits; *ledge guard* prevents fatal falls with audio and vibration. An **audio glossary** lets the player preview every cue, and a single vision preset turns the whole set on. Lock-on and auto-target aim, slow motion while aiming, and skip-puzzle are separate, optional assists.
- **Forza Motorsport's blind driving assists**: a tone **panned left/right by the car's position on the track**; a voice announcing upcoming turns with direction and severity, like a rally co-driver; beeps for approaching a turn, turn-in, apex and exit; cues for when to brake and when to accelerate again. Every cue family can be enabled individually and previewed with a description in the menu.
- **Audio games** built for blind players (first-person shooters such as Shades of Doom and its descendants, audio racing games): sonar-style pings toward the objective, wall and echo sounds for corridors, footsteps that change with surface, positional enemy sounds that the player turns toward and fires at, and keys that speak radar-like summaries of the surroundings.

These are sources for *design*. Everything in this section is implemented by the mod itself.

### 10.2 The engine

- **Latency**: aim and lane cues are useless beyond about 50 ms total.
- **Spatial math**: compute each source's azimuth, elevation and distance **in the current mode's reference frame** (9.2).
- **Voice budget**: which voices are active depends on the play mode (a lane tone makes no sense on foot).
- **Volume** families: guidance, obstacles, combat, driving, UI.

### 10.3 Generated cues

- **Timbre** examples for action games: objective beacon a soft sine ping, hostiles a harsh buzz, pickups a bright bell, vehicles a noise swoosh, walls filtered noise, danger a descending alarm.
- **Cut through the game** (base §13.7): gunfire, engines, explosions and music sit mostly in the low and low-mid range. Put cues around 500 Hz to 3 kHz with sharp attacks, keep them short, and avoid sounds that resemble the game's own UI sounds or weapon sounds.

### 10.4 Cue types

Action-game examples, beyond those in base §13.7's table:

| Type | Examples |
|---|---|
| One-shot | Kill, locked on, gear change |
| Beacon | Chase target, vehicle to enter |
| Proximity sensor | Pedestrian in the road |
| Scan sweep | Enhanced-listen style scan (11.5) |
| Detent | Camera crossing a compass direction, facing the path direction |

### 10.5 One mapping for the whole mod

- **Pan (azimuth)** = horizontal direction of the thing, relative to the current reference frame (9.2).
- **Pitch** = vertical offset: for beacons and scans, the thing's height relative to the player; for the aim tone (12.2), the target's offset relative to the crosshair. Higher = above.

### 10.6 Glossary and practice

- **Practice**: a key that places a test beacon at a chosen relative position or on a random nearby point, so the player can learn localization in the actual game soundscape.
