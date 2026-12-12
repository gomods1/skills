# Role-playing games: state, play modes and spatial foundations

Part of **game-mod-rpg**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 12. Gameplay foundations (additions to base §13)

### 12.1 State and play modes

- **StateCache**: party, controlled character, managers, entity pools; invalidate on load, level transition, character switch. `IsInGameplay` and `IsInCombat` flags driven by verified start/stop signals, and confirm the stop signal fires.
- **Play-mode tracker** derived from state every frame: exploration, sneaking, dialogue, combat (own turn / other turn / reaction prompt / targeting / placement), trading, looting, camp, cutscene, world map, loading, paused. Announce changes the player did not directly cause ("combat started, you act third", "detected", "dialogue").
- **Event announcements** through `LogEvent`: combat start/end, turn start, attacks and results, damage and healing, statuses, downed/death/revive, item and gold changes, XP and level-up available, quest updates, companion reactions, area entered, discoveries (hidden object found, trap detected, lock picked).
- **Phantom events**: previews (hit chance, damage, path cost, AoE), dialogue-tree evaluation, cutscene setup and script-spawned entities must never be announced.
- **Floods**: an enemy round can be dozens of events. Coalesce per actor ("Goblin archer: hits Shadowheart for 6, misses you"), keep raw lines in the Combat log buffer, and offer an end-of-round summary.
- **Priorities**: urgent (a party member downed, a reaction prompt, a trap triggered, detection), normal, ambient (barks, flavor).

### 12.2 Spatial foundations

Needed for exploration and combat alike. Establish in the running game and record in `CLAUDE.md`: up axis, units, handedness, heading convention (where 0 points, direction of increase), how the camera yaw relates to screen "up".

- **Reference frame**: in an isometric or free-camera RPG, "left" should mean **left on screen / relative to the camera** by default, because that is how the game and sighted companions describe things; offer compass directions (relative to the game's map north) as a setting (section 21), and include the compass facing in "where am I". In a third-person RPG with a character-facing camera, use camera forward. Pick once per mode, document it, use it in speech and cues alike.
- **Direction language**: clock positions or eight directions; distances in the game's own unit if it shows one (meters, feet, tiles, squares); height when it matters ("on a ledge 4 meters above").
- **World queries** wrapped once in `Exploration/Spatial`: pathfinding (path, length, reachable), tile/navmesh info (walkable, surface/hazard, height), raycast and line of sight, entity enumeration by radius and category, area/region name at a position, map markers.
- **Helpers**: `Describe(point)` → "12 meters, 2 o'clock, 3 meters below"; `PathDistance` vs straight distance ("8 meters away, 20 to walk"); `HasLineOfSight`.
