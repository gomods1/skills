# Real-time 3D action: playtesting, pitfalls and definition of done

Part of **game-mod-shooter**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 17. Test and debug loop, and playtesting (additions to base §17)

Real-time gameplay needs more than screenshots:

- **Development helpers** behind a debug build flag (base §1): teleport to a named test location with a set heading, spawn a vehicle or hostile at a relative position, invincibility, freeze time, set wanted level. They make each feature testable in seconds instead of minutes of play.
- **Scenario checks** (base §17.6): "facing a wall 2 m ahead → front sensor reports 2 m", "object placed on the player's left → described as 9 o'clock and panned left", "destination behind a building → path length longer than straight line and first turn announced", "hostile 10° right of crosshair → aim tone panned right; after aiming at it → on-target cue". Heading and left/right bugs are found here, not by listening.
- **Telemetry log**: per frame (or at 10 Hz), write the play mode, player and camera pose, active guidance target and path point, each active cue's parameters, and each speech message with its channel, and whether it was sent or dropped. With the screenshot, this reconstructs what the player heard and why. Keep it behind a debug switch; it is large.
- **Listening sessions with the user** (base §13.7) also decide whether pan or look-ahead steering works better for roads.
- **Monitor-off playthrough segments**: ask the user (or a blind tester) to complete specific missions and free-roam tasks (walk to a shop, drive across the map, win a firefight, escape the police) with the monitor off, and collect the event log and telemetry afterwards.

### 17.1 Coverage map (additions to base §17.2)

- **Places and routes**: per district or map area, the **navigation spots**: safehouses, shops and services, mission start points, vehicles and garages, stairs, ladders, rooftops, interiors, water, bridges, tunnels, off-road stretches, dead ends. Each: reached with guidance only? announced on arrival? used successfully?
- **Content**: every mission (and every mission type: on foot, stealth, firefight, driving, chase, follow, flying, boats, minigames), every side activity, every vehicle class, every weapon class, wanted/escape, death and arrest.

### 17.2 Save library (additions to base §17.3)

Milestone saves for an action game: new game, each chapter or mission start, each mission type, a wanted chase, a vehicle of each class nearby, a firefight about to start, the final mission, post-credits free roam.

### 17.3 Edge-case matrix (additions to base §17.4)

**Gameplay (real-time 3D action)**

- Heading and left/right: objects placed left, right, behind, above and below, verified per play mode and per reference frame.
- Guidance: destination behind walls, on another floor, across water or a motorway, unreachable; the player straying from the path; the target moving; arrival.
- On foot: stairs, ladders, ledges and drops, narrow doorways, crowds, water entry, swimming and diving, stuck against geometry.
- Combat: many hostiles, hostiles behind cover, hostiles above and below, civilians and police mixed in, allies in the line of fire, running out of ammo, grenades, melee, taking cover, the last enemy.
- Driving: every vehicle class, junctions, sharp curves, oncoming traffic, off road, wrong way, flipping, water, chases where the target turns sharply, arriving at the destination at speed.
- Missions: every failure reason, checkpoints and restarts, cutscenes in the middle, timed objectives, follow/chase distance rules.
- Wanted: gaining, escaping, being caught; death and arrest and what the player lost; respawn location.
- Audio: cues audible over gunfire, engines and music; too many cues at once; cues stopping when the mode changes; device switched mid-session.
- Online entry points: the mod goes inert and says so.

### 17.4 Sighted pass, then blindfold pass (additions to base §17.5)

The chain of blindfold runs covers **the whole story from the main menu to the credits, plus open-world play afterwards**.

## 18. Pitfalls checklist

Everything in base §18, plus:

- A terse direction phrase that only works in English.

**Real-time 3D, audio and guidance**

- Mod active in an online session.
- Heading convention assumed (clockwise versus counter-clockwise, degrees versus radians, where 0 points): left and right swapped, or compass directions rotated. Verified once, in game, with a known object.
- Camera frame used in one feature and character or vehicle frame in another for the same mode: the beacon says left while speech says right.
- Beacon on the destination instead of on the path: the player is led into walls.
- Path point advanced only "within 1 meter": the player circles it. Path recomputed every frame: stutter.
- Raycasts, entity scans or path queries run in full every frame: frame drops that desynchronize cues from the world.
- Hostility misclassified: civilians, police or allies targeted by lock-on or announced as enemies; enemies announced as civilians.
- Aim tone says "on target" when the angle is right but a wall or car is in the way (missing raycast check).
- Held movement or throttle input suppressed by a mod key claim: the character or car stops without explanation.
- Mod keys that require releasing movement keys during combat or driving.
- Autopilot or lock-on left active after the player takes control, or across a mission transition or cutscene.
- Events announced during cutscenes, loading or script setup (entities spawned and deleted before the player has control).

## 19. Definition of done

Everything in base §19, plus:

- [ ] Every row in `SCREENS.md` is **verified**, screens and play modes both.
- [ ] The **blindfold run** covers the whole story from the main menu to the credits, plus open-world play afterwards.
- [ ] The story is playable from launch to the credits with the monitor off, including every mission type (on foot, firefights, stealth, driving, chases, other vehicles, minigames), plus open-world tasks after the story; success *and* failure states covered.
- [ ] The player can always answer, without sight: where am I, which way am I facing, where do I need to go and how do I get there, what is around me, who is shooting at me and from where, am I aiming at them, where is the road going, what is in front of the car.
- [ ] The mod is inert in online sessions (core rule 25).
- [ ] Every cue stays audible over combat and driving.
- [ ] Scenario checks pass (section 17), and the mod's per-frame cost has been measured.
- [ ] Prompts are read when they appear, like notifications, tooltips and hints.
- [ ] The README also gives the script hook version if one is used, the gamepad chords, and the assists and what they change.
- [ ] Release bundle: with a community script hook, the plugin for it takes the place of the mod loader or proxy DLL (players install the script hook themselves).
