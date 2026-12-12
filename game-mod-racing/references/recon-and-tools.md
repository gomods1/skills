# Racing games: permissions, reconnaissance, toolbox

Part of **game-mod-racing**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 1. What you may do on this machine (additions to base §1)

The mod is offline accessibility work.

**Allowed without asking each time**

- Enable and listen to the game's **own telemetry output** (UDP "data out", shared memory, a plugin interface) if it has one: it is an official, supported interface.
- Attach debuggers, read the game's process memory, inject DLLs and scripts (Frida, your own) **in offline modes**, after section 2's anti-cheat question is answered.
- Write the game's memory for tests in offline modes (car position for a reset test, fuel, damage), as long as nothing it changes is stored on a server (genre rule G15).

**Ask first**

- Installing a driver includes virtual gamepad and force-feedback drivers.
- Anything at all if the game ships an **anti-cheat** that is active in offline modes too (a service, a driver, a protected process). Stop, tell the user what you found, and decide together; many such games have an official offline launch path, and many expose everything the mod needs through official telemetry, which avoids injection altogether.
- Running the game with network access if it syncs progression to a server at startup: find out what it sends before injecting anything, and prefer the game's own offline mode if it has one.

**Not allowed**

- Touching anti-cheat, online modes, matchmaking, lobbies, leaderboards, ghosts from other players, or anything that submits a time. Never launch an online mode yourself, not even to "check the menu": announce online menus as inert from their screen inventory entry and code (section 6).
- Granting, spending or editing credits, cars, unlocks, items or progression stored on a server or across the account (genre rule G15). Debug helpers (teleport, infinite fuel, no damage) exist only in the debug build and never act online.
- Shipping extracted assets includes the game's own sound files and track meshes. The release contains only the mod's own files and, if needed, track data the mod generated itself (13.4).

**Hygiene**: a telemetry listener is cleaned up by PID like the game, debuggers and injected helpers.

## 2. Reconnaissance (additions to base §2)

Add these questions to base §2's table; a row named like one of base §2's adds to it.

| Question | How to find out |
|---|---|
| Engine / runtime | `.pak`/`.utoc` + `Engine\` = Unreal; a big native exe with proprietary archives = custom engine (most racing franchises). |
| **Anti-cheat and online** | Anti-cheat DLLs, services or drivers in the install and in the launcher; whether they load in offline modes; whether the exe refuses to start or reports tampering when a DLL is injected. How the game separates online from offline, and whether single-player events still talk to a server (leaderboards, "drivatar"-style AI, daily challenges). **Answer before injecting anything** (section 1). |
| **The game's own accessibility** (with base §2's row) | In racing games: audio cues for track position, corners, braking and apex, spoken corner calls, high-contrast braking lines, auto-steer. Also check the audio mix sliders (engine, tyres, co-driver, spotter, music) and whether a spotter or co-driver exists. Record, by driving, what each misses (14.1). This decides the scope of the mod (genre rule G6). |
| **Telemetry output** | Many racing games publish car and session state officially: a UDP "data out" packet stream (settings menu, config file, documented packet format), a shared memory block, a plugin SDK, or a replay/telemetry file. Read the format, what it contains (position, velocity, orientation, speed, gear, revs, inputs, wheel slip, surface, lap, position, distance along the lap, sometimes other cars) and its rate. **If it exists, it is the first data source**: stable across patches, needs no injection, often allowed with anti-cheat. It rarely has everything (track geometry, opponent details, menus), so memory reading or hooks fill the rest. |
| **Simulation model** | Physics tick rate and whether it is decoupled from the render rate; where the tick lives; whether there is a **rewind** feature (state snapshots that can jump the car backwards in time); whether replays run the simulation or play back recorded states. Answered in 4.5 and 5.3. |
| **Track data** | Where the track's geometry and the **AI racing line** live: a spline or point list per track (the AI's path, often with a target speed per point), track-limit or boundary polylines, checkpoints and sector lines, the pit lane path and its speed-limit zone, the start/finish line, surface types, corner names in string tables. This is the backbone of the track model (13.4). |
| Car data | Car database: display names, class, performance index, specs, drivetrain, gearing, tuning ranges, upgrade parts; where the current car's live setup is stored. |
| UI framework and navigation tier | UMG, Scaleform/Gameface, Coherent, uGUI, custom. **Tier B** is typical: controller-style focus navigation that the keyboard partly drives. Decide per screen. |
| Input paths | Raw input, XInput, Windows.Gaming.Input or GameInput, DirectInput or raw HID (wheels, PlayStation pads), SDL, Steam Input (only in a launch through Steam, base §5.1), an engine layer. Whether the keyboard is a first-class driving device and how it steers (digital steering with a ramp, steering speed and return settings). The gamepad's settings: steering deadzones, linearity or sensitivity, trigger deadzones, vibration and trigger rumble. How bindings are stored, per device. Driving input and menu input are often separate paths. The device the player drives with (gamepad, keyboard, wheel): ask. |
| Audio (with base §2's row) | The game's own spotter/co-driver voice events. |
| Modes | Career, single race, championship, time trial, free practice, license tests and tutorials, rally stages, drift, drag, time attack, open-world free roam, split-screen, replays, photo mode. Which require a server connection (decide with the user whether the mod is active there; default inert, genre rule G1). |
| **Languages** | Whether voice (co-driver, spotter) and text languages are set separately. |
| Saves and profile | Local profile path and format, cloud sync, what is stored server-side. |
| Community knowledge | Telemetry format documentation and dashboard apps, track map projects, AI line editors, memory tables with car struct layouts, SDK dumps, modding tools for tracks and cars. All leads to verify (core rule 13). |

## 3. Toolbox (additions to base §3)

| Need | Tool | Notes |
|---|---|---|
| [Unreal] Object model | base §3's SDK dumper and/or UE4SS | Vehicle classes, race manager, track spline actors, HUD widgets. |
| Unreal / custom archives | base §3's pak/IoStore extractor; community extractors for the franchise's archive format | Data tables, string tables, track spline files. |
| **Telemetry** | A Python listener (UDP socket, `mmap` for shared memory) written from the format spec | The first instrument to build if the game has telemetry (5.3). |
| Memory reading | Python with `pymem` or `ReadProcessMemory` | The lap-log recorder where telemetry is missing. |
| Geometry | numpy, scipy (spline fitting, resampling, curvature), matplotlib (plot a track model to a PNG and look at it) | 13.4. A plotted track is how you check a track model you cannot see in the game. |
| Latency measurement | The lap log, the cue log with timestamps, and an audio loopback capture (WASAPI loopback) | 21.6. |
