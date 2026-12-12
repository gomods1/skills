# Role-playing games: exploration: moving, world cursor, scan, guidance, sensing, map

Part of **game-mod-rpg**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 15. Exploration

A sighted player sees the room at a glance: exits, NPCs, glinting loot, suspicious floor tiles, a lever on the wall, the quest marker at the edge of the screen. Replace that glance.

### 15.1 Moving

- **Click-to-move** games: the mod issues "move to" through the **game's own move command** for the controlled character (the party follows as it normally would). The destination comes from the entity browser, the world cursor, a map marker or the guidance target. Announce departure, arrival, and interruption ("path blocked", "stopped: detected").
- **Direct movement** (WASD/stick): support it, and add the shooter-style guidance (15.4) and sensing (15.5).
- **Movement ladder**: the game's player move command → the scripting layer's move-to-position → cursor warp plus a click on the projected point, verified by reading what the game's picking/hover system says is under the cursor before clicking.
- **Unreachable**: if the game's pathfinder says no path, say so and why if known (height, closed door, gap that needs a jump).
- **Traversal**: jumps, climbs, ladders, doors, gaps. If the game shows a special cursor or prompt for these, turn it into a spoken option.

### 15.2 World cursor

base §13.3's world cursor, on the ground (tiles, grid cells or fixed steps), starting on the controlled character. It announces what is there: surface and hazards, walkability, height change, objects and characters, and path distance from the character. Keys: jump back to the character, "go here" (explicit action), "interact with what is here". The full description of the spot is its details buffer under Ctrl+Up (core rule 17); a key opens the game's own examine view only if the game has one (base §10.4).

### 15.3 Scan, entity browser and "where am I"

- **Entity browser** (a list): categories **people** (hostile, neutral, companions, traders, quest givers), **containers and loot**, **doors and exits** (including area transitions and their destinations), **interactables** (levers, books, shrines, crafting stations), **hazards and traps** (only those the party has detected), **map markers and quest targets**. Sorted by path distance. Each entry: "name, state, distance, direction" ("chest, locked, 6 meters, 10 o'clock"). Enter: walk there and interact, or open an action list (talk, attack, pickpocket, lockpick, examine, pick up, throw) built from the game's own "available interactions" query, including unavailable ones with the reason.
- **Honor the fog of war and perception rules**: list only what a sighted player could currently see or has discovered. A hidden trap or secret door is found by the game's perception checks, and then announced as a discovery. Revealing hidden things is an assist (core rule 22), not information.
- **The game's own "highlight interactables" key** (many RPGs have one) is the reference for what counts as visible and interactable. Find its query and use it.
- **Scan key**: a spoken summary ("3 hostiles, 2 containers, 1 exit north") and, if cues are enabled, a positioned sound per entity in distance order, pitch encoding height (section 18).
- **Where am I**: area and sub-area name, indoors/outdoors, facing, standing on (surface/hazard), nearest exit, nearest point of interest, party members nearby.

### 15.4 Guidance

- **Guidance target**, one at a time: the tracked quest's marker, a custom map marker, the last browser choice, the nearest of a category. A key speaks it with path distance and direction; another cycles the source.
- **Follow the path**, not the straight line: request the game's path to the target and guide along it (turn instructions: "doorway ahead", "stairs down", "turn left in 5"); recompute when the player strays; announce arrival and what is there.
- **Walk there** (explicit action, and in click-to-move games the default): issue the game's move command to the next reachable point on the path, repeated until arrival, so the game's own party movement, stealth and trap-avoidance rules apply.
- **Area transitions**: announce the destination before taking them ("to the Underdark, confirm?") if the game asks for confirmation; after loading, announce the new area.

### 15.5 Sensing and safety

- **Hazards on the path**: before moving, check the game's own path preview for surfaces, traps, enemies' sight, opportunity attacks or falls, and warn ("path crosses fire").
- **Detection**: enemies' awareness and vision (sneaking), "you are being watched", "detected" as urgent events.
- **Stuck detection**: a move command that made no progress for a second → "blocked", plus the nearest alternative route.
- **Falls and drops**: warn when a jump or move target would cause fall damage if the game computes it.

### 15.6 Map and fast travel

- The **map screen** gets a marker browser (quests, discovered locations, fast travel points, traders, custom markers) and a review cursor that speaks area names and nearby markers.
- **Fast travel**: a list of discovered points, with the current one marked; confirm announces the destination.
- **Custom markers**: set one on the world cursor or a browser entry, with a name.
