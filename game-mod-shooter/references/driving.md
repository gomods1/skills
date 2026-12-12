# Real-time 3D action: driving and other vehicles

Part of **game-mod-shooter**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 13. Driving and other vehicles

### 13.1 Getting in and knowing the vehicle

- **Finding a vehicle**: browser category, guidance to it, and the enter prompt; announce the display name, class, whether it is locked, occupied, or a mission vehicle. Say which seat the player takes.
- **Vehicle status key**: speed (km/h or mph), engine and body health, tyres, gear, fuel if the game has it, lights/siren, upside down, in water. Events: heavy damage, engine smoking or burning, tyre burst, flipped, submerged, and "get out now" when the vehicle is about to explode.
- **Radio**: station name when it changes (ambient).

### 13.2 Road driving

Reference frame: vehicle forward (9.2). Data: the road network (nodes, lanes, lane directions), the GPS route, raycasts for curbs and walls, and the entity pools for traffic.

- **Lane position tone** (Forza's panned position cue): a continuous tone or regular tick panned by the vehicle's lateral offset from its lane center (or from the road center on unmarked roads), growing more urgent toward the edge; a distinct sound when the wheels leave the road (surface material under the wheels changes).
- **Look-ahead steering**: in practice players steer toward where the road will be, not where it is. Offer a variant that pans by the direction of a look-ahead point about 1.5 to 2 seconds of travel ahead on the lane. Try both with the user and keep what works; they can also run as two layers.
- **Curve calls** (co-driver style): compute curvature along the route ahead; announce direction and severity ("left 3", or words such as "easy left", "sharp right", "hairpin"; define the scale in help) at a lead distance that grows with speed, plus beeps for approach, turn-in, apex and exit.
- **Brake and accelerate cues**: a target speed for each upcoming curve (from its radius and a tuned grip constant, and a fixed low speed for junction turns); a brake cue when the current speed cannot reach it within braking distance, and an accelerate cue after the apex.
- **Turn-by-turn directions** from the GPS route: "right in 80", "left at the junction", "straight on", "arrived", with street names at ambient verbosity.
- **Traffic and obstacles**: vehicles, pedestrians and objects in a forward cone within stopping distance → a parking-sensor cue panned to their side; time-to-collision under about a second and a half → urgent cue. Oncoming vehicles in the player's lane, stopped traffic ahead, and red lights if the game exposes their state (otherwise stopped AI traffic is the signal).
- **Wrong way**: vehicle heading against the lane direction → "wrong way".
- **Reversing**: rear sensors while reversing.
- **Off road**: the road model does not apply off road; switch guidance to the navmesh or terrain raycasts and say so.

### 13.3 Driving assists

Optional and disclosed (core rule 22), decided with the user:

- **Autopilot**: give the player's vehicle the game's own AI driving task to the guidance target, with the driving-style flags the scripts use (obey traffic, avoid collisions) and a speed chosen by the player; steering or braking input cancels it. Guidance speech continues so the player follows the journey. This is what makes long story drives possible for many players.
- **Mission variants**: "follow this car" and "chase this car" missions can use the game's follow and chase tasks, with the target beacon and distance announcements still active.
- **Lane-keeping assist**: blend a small corrective steering input toward the look-ahead point into the player's own input. Harder than autopilot (it needs the vehicle input path, base §12) and more rewarding for players who want to drive.
- **Speed limiter / cruise control**, and **collision-avoidance braking**.
- **Taxis or fast travel** the game already offers: make them reachable and announce them.

### 13.4 Chases and following

- **Target beacon** on the pursued or followed vehicle (its own timbre), with periodic distance and trend ("60 meters, closing").
- "Losing the target" and "too close" warnings: follow missions usually have a hidden or displayed distance rule; find the meter or the script condition and announce it before it fails the mission.
- **Escaping**: while wanted, guidance can target "out of the search area", with pursuers on the traffic sensors.

### 13.5 Other vehicle types

Each is a play mode with its own help context and cue set:

- **Motorbikes and bicycles**: road driving as above, plus crash/fall-off events and wheelies if they matter.
- **Boats**: heading and speed; shoreline, rocks and other boats by raycast and pool scan; beacons for destinations (there are no roads).
- **Aircraft and helicopters**: altitude above ground, vertical speed, pitch and roll as tones, heading, airspeed, stall and ground-proximity warnings, runway alignment for landing. Take-off and landing are hard without sight; an autopilot using the game's AI flight task is probably required, and should be offered.
- **Parachuting and freefall**: altitude callouts, a cue for when to open the parachute, landing-target beacon, altitude and distance to the target.
- **Passenger**: announce who is driving, the destination if known, and arrivals; skip-ride options the game offers.
