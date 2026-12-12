# Real-time 3D action: permissions, reconnaissance, extraction, screens, architecture, speech

Part of **game-mod-shooter**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 1. What you may do on this machine (additions to base §1)

**Not allowed**, in addition:

- Acting in an online session before the offline game is done (core rule 25): many action games ship single-player and online modes in the same executable, and the online side may have anti-cheat that flags injected code. Find out how the game separates them (a different launch path, a mode flag, a session object), make the mod refuse to act whenever online is active, and never launch or test online modes yourself unless online support has been agreed with the user.

## 2. Reconnaissance (additions to base §2)

Answer these as well, and record the answers in `CLAUDE.md`. Under *Mod loading options*, the [native] candidates include a community script hook (section 5).

| Question | How to find out |
|---|---|
| Script hook / scripting functions | Many long-lived action games run their missions on an internal script VM whose engine functions (often called *natives*, identified by name or hash) cover almost everything this mod needs: entity queries, raycasts, pathfinding, map markers, AI tasks, camera control, HUD text. Look for a community script hook that exposes them to plugins and a community database of their names and signatures. If one exists, it can replace most of base §4.3 and 5 for gameplay features. Signatures and semantics in such databases are leads (core rule 13): verify each one you use by calling it in game. |
| Online mode and anti-cheat | Does the executable also host an online mode? Is there an anti-cheat component (a service, a driver, a DLL in the install)? How does the community's script hook behave online (many refuse to load or unload)? Record this before injecting anything (section 1). |
| World and coordinate system | Up axis, units, handedness, heading convention (section 9.2). Answer statically if the scripting documentation states it, then verify at runtime. |
| Spatial services | Which of these the game has and how to call them: raycast / shape test, ground height, navmesh path query, road network (nodes, lanes, GPS route), entity pools (characters, vehicles, objects, pickups), map markers / minimap blips, zone and street names, interiors. Each one missing is a large piece of work; find out early. |
| Audio output | Which audio API the game uses (XAudio2, WASAPI, DirectSound, FMOD, Wwise, a custom mixer) and whether it holds the device exclusively. The mod plays its own cues on a separate stream (base §13.7); confirm both can coexist. |

## 3. Static extraction (additions to base §4.5)

In base §4.5's **notification / message system**, include help popups and feed messages.

Additions for real-time 3D action games (sections 9 to 13 depend on every one of these):

- The **player character**: position, heading, velocity, health, armor, stamina/breath, current weapon and ammo, state flags (aiming, in cover, swimming, falling, ragdoll, in vehicle and which seat, dead, arrested).
- The **gameplay camera**: position, forward vector or heading/pitch, which mode (third person, first person, aiming, vehicle, cinematic), and the function that *sets* its heading and pitch.
- **Entity pools**: how to enumerate characters, vehicles, objects and pickups, and for each one position, model, type, health, whether it is a mission entity.
- **Relationships and hostility**: factions/groups, the relationship table, "is in combat with", "is targeting", "is aiming at", wanted/alert state (12.1).
- **Weapons and damage**: weapon definitions with display names, the damage event (who hit whom, where, from which direction), the lock-on/aim-assist target, the shot and hit functions.
- **Vehicles**: speed, heading, gear, health of engine/body/wheels, surface under the wheels, seats and occupants, the display-name table, the AI driving task.
- **World queries**: raycast / shape test, ground height, navmesh path query, road network and GPS route, zone and street names, interiors (section 9.2 lists them).
- **Map markers / blips**: the registry, each marker's type, color, position or attached entity, name, and the waypoint setter.
- **HUD text**: the functions that show context prompts ("press X to ..."), objective text, subtitles, big messages (mission passed/failed, death), notifications and timers.
- **Time scale**: the global time multiplier (slow motion, pause), and whether the game already has a slow-motion ability.
- **AI tasks** the scripts use on characters and vehicles: go to coordinate, drive to coordinate, follow entity, aim at entity, enter vehicle. The mod's autopilot and lock-on assists call these.

## 4. Screen inventory (additions to base §6)

Prompts for action games, in addition to base §6's: character creation, tutorial prompts, the pause menu and **each of its tabs** (map, brief/objective log, stats, settings, gallery, game help), the in-game map with its legend and waypoint, weapon/item/radio selection wheels, the phone or equivalent (contacts, messages, apps, email, internet-style browsers inside the game), character switching, shops (weapons, clothes, vehicle customization, property), garages and vehicle storage, safehouses and save points, mission start prompts and mission replay, checkpoints, mission passed/failed screens with their reasons, death and arrest screens, loading screens and their tips, cutscenes, heists or multi-choice planning boards, minigames (every one: they often have unique controls), side activities, collectibles tracking, the game's own accessibility settings, and the online entry point (which the mod must only announce as "online mode: accessibility disabled").

**Play modes** are rows too, in a second table: on foot (walking, running, crouched/stealth), aiming, in cover, melee, swimming and diving, climbing, falling and parachuting, each vehicle class as driver (car, motorbike, bicycle, boat, aircraft, helicopter, others the game has) and as passenger, special abilities, wanted/chase states, cutscene, scripted sequences with unusual controls. Each needs: what a sighted player perceives in that mode, which cues and keys the mod provides (sections 10 to 13), and a status.

## 5. Mod architecture (additions to base §7)

base §7's tree, with these folders added or changed:

```
<Game>Accessibility/
├── Gameplay/          # State cache, play-mode tracker, status readers, HUD text, markers (section 9)
├── Spatial/           # Coordinate conventions, bearings, clock positions, raycast/navmesh/road wrappers (9.2)
├── Guidance/          # Navigation assistance: targets, paths, beacons, obstacle sensors, scan, browser (section 11)
├── Combat/            # Hostility, targeting, aim tone, threat cues, cover (section 12)
├── Driving/           # Vehicle status, road following, curve calls, traffic sensing, autopilot (section 13)
├── Navigation/        # UI navigation, tier B/C only: item collection, focus + hover sync, activation, input repeat
```

[native] In base §7.2's order of preference, **a community script hook** (section 2) comes second, after an official extension point and before a proxy DLL. It loads plugin DLLs, runs them on the game's script thread, and exposes the engine's scripting functions, so much of the gameplay side needs no hooks of your own. Trade-offs to record in `CLAUDE.md`: players install it themselves (do not redistribute it unless its license allows), it breaks on every game patch until its author updates it (your build gate must check its version too), and it only covers what scripts can do. HUD text, menus and input suppression usually still need your own hooks (base §9 and 12). Code that runs inside the script callback runs on the game's thread; treat it as the per-frame function.

## 6. Speech (additions to base §8.1)

Directions, threat calls and other gameplay messages use base §8.1's real-time channels: a stale "left in 100 meters" is replaced or dropped by the speech scheduler (base §13.8) before it is ever spoken.
