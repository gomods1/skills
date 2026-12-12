# Real-time 3D action: state, events, spatial foundations, HUD, prompts, map and missions

Part of **game-mod-shooter**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 9. Gameplay foundations (additions to base §13)

In a real-time 3D game the player moves continuously through a world, while a sighted player takes in the scene, the minimap and the crosshair at a glance. Sections 9 to 13 replace that glance. This section is the base everything else stands on: state, geometry, the HUD, and the game's own markers.

### 9.1 State, events and budget (additions to base §13.1)

- **StateCache**: locate the player character, camera, managers and pools once per session, and invalidate on load/death/character switch. Confirm the stop signal actually fires; otherwise gameplay keys and cues stay live on the next menu. Include an `IsOnline` flag that makes the whole mod inert (core rule 25).
- **Play-mode tracker**: derive the current mode from game state **every frame**, not from hooks: on foot, crouched, aiming, in cover, melee, swimming, underwater, climbing, falling, parachuting, in vehicle (class, driver or passenger), cutscene, phone/wheel menu open, dead, arrested, respawning, paused, loading. Almost every feature in sections 10 to 13 switches on this mode (reference frame, active cues, key meanings, help context). Announce mode changes that the player did not directly cause ("you are in the water", "you are in cover", "ragdoll", "wasted").
- **Event announcements** in action games: damage taken and its direction, kills, pickups collected, weapon changes, wanted/alert changes, vehicle damage, mission messages, notifications, time milestones.
- **Phantom events**: games preview or simulate (replays, cutscene physics, mission-script setup that spawns and deletes entities). Keep event hooks silent during cutscenes, loading, and while the player is not in control; centralize the check.
- **Floods**: a firefight produces dozens of events per second. Coalesce ("3 hits"), rate-limit repeating conditions (low health is announced on crossing the threshold and then at a slow interval), keep every raw line in the Combat buffer, and move fast-repeating information to cues.
- **Priorities**: *urgent* (danger to life now: grenade, collision, low health, drop ahead), *normal* (objectives, directions, events), *ambient* (street names, landmarks, radio).
- **Frame budget**: entity scans, raycasts and path queries are expensive. Spread them over frames (round-robin a few rays and a slice of the entity pool per frame), cache results with a timestamp, run path queries asynchronously where the engine offers it, and measure the mod's cost per frame (target well under a millisecond). A stutter caused by the mod is worse for a blind player than for anyone else: it desynchronizes cues from the world.
- **Pause**: status keys, buffers, browsers and help work while paused; world cues (beacons, sensors, aim tone) stop while paused and resume after. Use real time for UI timers and game time for world cues.
- **Internal names mislead**: so do faction names, model names and marker colors.

### 9.2 Spatial foundations

Getting geometry wrong once breaks every feature built on it, silently: left and right swapped, "north" pointing east, heights inverted. Establish these **in the running game** and write them into `CLAUDE.md`:

- **Coordinate system**: which axis is up, units (verify meters by walking a known distance or reading a vehicle's speed against its speedometer), handedness.
- **Heading convention**: where heading 0 points, whether it increases clockwise or counter-clockwise, degrees or radians, range (0..360, -180..180). Verify by facing a direction the game's own map calls north, turning right, and watching the number. Test the mod's left/right wording by placing an object known to be on the player's left.
- **Positions to read**: player position, heading and velocity; camera position and forward vector; vehicle position, heading, velocity and bounds; entity positions and heights (feet vs center vs head).
- **Reference frame per mode** (the "listener"): on foot, **camera forward**, because third-person movement and aiming follow the camera, not the character's body; aiming, the camera ray through the crosshair; in a vehicle, **vehicle forward**. Pick per mode, document it, and use the *same* frame for speech and cues. Offer absolute compass directions through a separate key and a setting.
- **Direction language**: relative directions as clock positions ("2 o'clock") or coarse words ("ahead", "behind left"); absolute as eight compass points. Distances rounded to what matters (under 10 m: whole meters; under 100 m: nearest 5; beyond: nearest 10 or 50), meters or feet by setting. Height only when it matters ("5 meters above", "one floor below").
- **World queries**, wrapped in `Spatial/` with one typed function each, never reimplemented:
  - raycast / shape test (flags for world geometry, vehicles, characters, objects; returns hit, position, normal, entity, surface material);
  - ground height and water height at a position;
  - navmesh: nearest walkable point, path between two points (often asynchronous), whether a point is reachable;
  - road network: nearest road node, lanes and their direction, the GPS route to a destination;
  - entity pools with filters;
  - zone / district name, street name, interior id and name at a position;
  - map markers (9.5).
- **Helpers**: `RelativeBearing(frame, point)`, `ClockPosition(bearing)`, `Describe(point)` → "30 meters, 2 o'clock, 5 meters above", `HasLineOfSight(a, b)`, `PathDistance(a, b)` (versus straight distance: "40 meters away, 120 meters to walk").

### 9.3 Status and HUD

One key per HUD cluster, reading global state so they work in every mode: health and armor (as numbers or percent, plus words at thresholds), stamina/breath, special-ability meter, weapon and ammo (magazine and reserve), wanted/alert level and whether the player is currently seen, money, time of day and weather, location (zone, street, interior, facing), vehicle status (13.1). Threshold crossings produce events: low health, armor gone, magazine empty, last magazine, wanted level up/down/lost, seen/unseen, breath running out.

Anything the HUD shows only as color or flashing (health bar turning red, the minimap flashing red and blue when the police search) is an event or a cue, not only a key.

### 9.4 Prompts, objectives, subtitles and messages

- **Context prompts** ("press X to enter", "hold X to pick up") are how the game marks interactables for sighted players. Hook the function that displays them; speak a prompt once when it appears (the same prompt redrawn every frame is not new), put it in the Prompts buffer, and replace button icon tokens with the player's actual binding (base §14). A short cue on "interaction available" helps when speech is busy.
- **Objective text** ("Go to the ...", "Kill the ...", "Lose the police") → speech, Story buffer, and the objective key. Objective text often marks words by color (a person, a destination, a vehicle, an enemy); when the color carries the meaning, convert it into a category the guidance can use (9.5) or into words.
- **Subtitles and dialogue**: speak them (a setting; voice acting is audible, but subtitles also name the speaker and cover characters speaking over gunfire and radio). Dialogue during driving competes with directions: directions win, subtitles go to the buffer.
- **Big messages**: mission passed/failed and the **reason**, death/arrest, checkpoints, notifications, feed messages, timers and counters shown on screen ("2:30 remaining", "3 of 5").
- **Cutscenes**: announce start and "press X to skip", speak subtitles, describe what is shown between the lines (base §13.9), announce when control returns (mode tracker).
- **Loading screens**: announce loading and the tip text; announce when control returns.

### 9.5 Map markers, the map and missions

The minimap's markers are the game's curated list of what matters right now: mission targets, enemies (often a distinct color), allies, destinations, shops, services, collectibles. **Read the marker registry, not the minimap image.**

- **Markers reader**: for each marker, type/icon, color, position (or the entity it is attached to), display name, whether it is shown on the minimap and whether it is the route target. Map icon ids and colors to categories with a hand-written, verified table.
- **Marker browser** (a list, base §10.4): categories (mission, enemies, allies, destinations, shops/services, all), sorted by distance, each item "name, distance, direction". Enter sets the game's own waypoint on it (through the game's function, so the GPS route and minimap follow) and makes it the guidance target (11.1).
- **The pause map**: make its cursor usable as a review cursor (move in fixed steps, speak zone and street at the cursor and markers near it, a key to set the waypoint there) and add the marker browser as its list view.
- **Waypoint**: set, clear, announce distance and direction; announce when the game clears it on arrival.
- **Missions**: announce entering a mission start area and the prompt to begin; announce mission-critical entities as they get markers ("target marked, 80 meters ahead"); speak failure reasons ("the target escaped", "you abandoned your partner"); tell the player what the checkpoint restart put them back to.
- **Radial menus** (weapon, radio, character switch, phone) become plain lists (base §10.4), and each entry says name plus the key fact (ammo, station name, where that character is).

### 9.6 Cinematic narration (additions to base §13.6)

It suits story campaigns and open worlds, not arena or wave-survival modes. In a firefight, speed matters more than scenery: live combat stays plain speech and cues (section 10, base §13.8). Narration fills the moments when the player is not reacting.

- **Grounded**: details come from mission and location text, codex entries and what a cutscene or set piece shows; authored descriptions are keyed by cutscene ID and timestamp or by mission, area or set-piece ID.
- **What to narrate**, in addition: arriving at a mission location (two or three sentences, then the facts); scripted set pieces once control is back or the player is safe (a bridge collapses, a helicopter goes down); first sight of a major enemy or character; mission end.
