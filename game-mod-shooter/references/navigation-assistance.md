# Real-time 3D action: guidance, path following, obstacle sensing, scan, where am I

Part of **game-mod-shooter**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 11. Navigation assistance

### 11.1 Guidance target

One current guidance target at a time, from these sources, highest priority first unless the player picked one:

1. The active mission objective (the marker the game routes to, or the marker named by the objective text).
2. The player's waypoint.
3. A target chosen in the browser or from the last scan (11.5).
4. The nearest entity of a chosen category (nearest vehicle, shop, cover, pickup).

A key speaks the target ("objective: the warehouse, 240 meters, 1 o'clock"), another cycles the source. When the target changes by itself (new objective, marker moved), announce it.

### 11.2 Follow the path, not the straight line

A beacon on the destination leads straight into walls, off rooftops and across motorways. Guide along the game's own route:

- **On foot**: request a navmesh path from the player to the target (many engines answer asynchronously; poll for the result). Guide toward a **look-ahead point** on the path a few meters ahead (more when running), and advance along the path as the player passes points (passed-the-perpendicular test, not just "within 1 meter", or the player circles a point forever). Recompute when the player strays more than a few meters from the path, when the target moves, and at a slow interval; never every frame.
- **In a vehicle**: use the game's GPS route (the line on the minimap): find where the route's node list is stored, or call the road-network route query. Fall back to a search over road nodes, then to the navmesh.
- **Vertical routes**: stairs, ladders, elevators and ramps are path points with a height change; say "stairs up", "ladder", "ramp down" when approaching them.
- **No path**: say so and fall back to straight-line guidance, clearly labelled ("no route found; straight line 200 meters, 2 o'clock").
- **Reachability** feeds every description: "reachable, 120 meters to walk" versus "40 meters straight line, no path".

### 11.3 Guidance outputs

The player chooses any combination:

- **Path beacon** at the look-ahead point: pan and "muffled" give the direction to steer, and a distinct arrival sound plays near the target.
- **Heading detent**: a short tick when the camera or character crosses the path direction while turning. The player turns until the tick and walks forward. This is often faster than listening to a beacon's pan.
- **Spoken turn instructions** derived from the path polyline: merge small bends, announce significant turns ahead with distance ("left in 15"), doors, stairs, road crossings, "arrived", plus what is at the arrival point.
- **Face path / face target key** (The Last of Us Part II's navigation assistance): set the camera heading toward the look-ahead point or the target, and speak "facing path". Implement through the game's camera heading setter. This is an action, invoked explicitly (core rule 7).
- **Autopilot on foot** (assist, core rule 22; discuss with the user): give the player character the game's own "go to coordinate" task at walk or run speed along its navmesh; any movement key cancels it; guidance speech continues so the player knows where they are being taken.
- **Crossing roads on foot**: when the path crosses a road, check traffic in both directions (13.2 sensing) and say "road ahead, traffic from the left" or "road clear".

### 11.4 Obstacle and environment sensing on foot

- **Wall sensors**: a fan of horizontal raycasts at chest height (ahead, ahead-left, ahead-right, left, right; round-robin a few per frame). A proximity cue (filtered noise, panned to the ray's direction) grows faster below a few meters. On while moving, or on demand, per setting.
- **Openings**: gaps between wall hits, doors from the object pool or the game's door system: a distinct cue, and "doorway, 2 o'clock" on request.
- **Drops and ledges**: a downward ray a meter or two ahead along the movement direction. A drop higher than a safe fall height gives an urgent cue before the edge. An optional **ledge guard** assist stops forward movement at a fatal drop, using the game's own movement control rather than teleporting.
- **Climb, vault and jump**: the game already detects these for its own prompts and animations. Hook that detection and turn it into cues (The Last of Us Part II's traversal cues).
- **Surfaces and water**: surface material underfoot (for "where am I"), entering deep water, swimming, diving and breath.
- **Stuck detection**: the player is holding forward but has barely moved for about a second → "blocked", plus the direction of the nearest opening from the sensors.

### 11.5 Scan, browser and "where am I"

- **Scan** (enhanced-listen style): collect entities within a configurable radius by category (hostiles, other characters, vehicles, pickups, interactables, doors, mission entities); optionally only those in line of sight. Play each as a positioned one-shot in distance order with a short gap, then speak a count summary ("2 hostiles, 3 vehicles, 1 pickup"). The last scanned entity of each category becomes a guidance target choice (11.1). Separate keys or modifiers scan one category.
- **Browser** (a list, base §10.4): the same entities, grouped by category and sorted by distance, each "name, state, distance, direction" ("sedan, empty, 12 meters, 10 o'clock"). Enter makes it the guidance target; a second key faces it; the game's interaction key works if in range.
- **Names**: build display names from the game's own strings (vehicle and weapon display names, shop names, marker names). Characters are rarely named: derive a description from their type, faction or role, and whether they are armed ("police officer", "armed gang member", "civilian"). Mission characters use their marker names.
- **Where am I**: zone/district, street and nearest cross street, interior, facing (compass), surface, the nearest landmark or marker, whether indoors or outdoors.
- **Passive location events** (ambient, a setting): entering a new district, turning onto a new street, entering and leaving interiors.
