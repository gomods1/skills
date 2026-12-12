# Real-time 3D action: hostility, targeting, threat awareness, cover, combat assists

Part of **game-mod-shooter**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 12. Combat

### 12.1 Who is hostile

The most error-prone question in the mod, and the one with the worst consequences: shooting a civilian, a police officer or a mission ally can raise the wanted level or fail the mission. Combine the game's own signals:

- the relationship / faction table between the entity's group and the player's;
- "is in combat with the player", "is targeting / aiming at the player", "has a weapon drawn";
- the marker the game gives the entity (enemy markers are exactly what a sighted player relies on);
- mission-script flags on the entity.

Classify into **hostile** (fighting the player now), **threat** (armed and alerted, not yet fighting), **law enforcement** (hostile only while wanted; attacking them escalates), **ally** (mission companions, never targeted), **civilian**. Verify by staging fights and logging every field for every participant. **Never auto-target allies or civilians.**

### 12.2 Targeting

Three layers, from least to most assistance. Decide with the user which ship and which are default:

1. **The game's own lock-on / aim assist.** Many action games have a controller targeting mode (soft lock, hard lock, free aim). Find out whether it can be enabled with keyboard play or only on a gamepad, and read the currently locked target entity so the mod can announce it: "locked: armed gang member, 15 meters". This keeps the game's own balance.
2. **Mod target cycling.** Keys for next and previous hostile, ordered by threat (shooting at the player, then aiming at the player, then nearest with line of sight). Selecting one turns the camera and aim toward it through the game's camera/aim setters or its "aim at entity" task, keeps tracking while the lock is held, and on the target's death moves to the next or announces "area clear". This is an assist (core rule 22).
3. **Free aim with the aim tone.** While aiming, a continuous tone whose **pan is the horizontal error** and **pitch the vertical error** between the crosshair ray and the selected or nearest hostile. When the crosshair ray actually hits the target (raycast from the camera through the crosshair returns that entity), the tone changes to a distinct "on target" sound. If the target is within the angle but the ray hits a wall or car first, play a "blocked" variant: the player must move, not keep firing. Head versus body can be a second "on target" variant where the engine reports the bone hit.

Also: hit and kill confirmation (positioned at the target), "last enemy" when one hostile remains, magazine empty / reloading / reloaded, weapon switched (name and ammo), throwables (throw toward the selected target or the camera direction; say the estimated distance), and melee (cue when a target is in melee range; cue for an incoming melee attack as the attacker starts it).

### 12.3 Threat awareness

- **Incoming fire**: a positioned one-shot at each shooter when it fires at the player, and a cue for impacts close to the player. Damage taken speaks or plays its **direction**: the game already computes it for its hit indicator; find it.
- **Enemies aiming at the player** (The Last of Us Part II's combat cue): a cue per hostile that starts aiming.
- **New hostiles and flanking**: announce new hostiles joining with direction; warn when a hostile moves behind the player or gains line of sight while the player is in cover.
- **Explosives**: grenades, thrown explosives, burning vehicles near the player: urgent, positioned, spoken briefly ("grenade, left").
- **Vehicles** approaching the player fast while on foot.
- **Law enforcement**: wanted level changes, "seen" versus "searching", police vehicles and aircraft positions via scan, and the search area if the game has one: distance to its edge and guidance out of it.

### 12.4 Cover and stealth

- **Cover**: the game finds cover points for its own "take cover" prompt; turn available cover into a cue and a browser category ("cover, 3 meters, 11 o'clock"). Announce entering and leaving cover, which side the player can peek or blind-fire from, and when a hostile has a line of sight to the player in cover.
- **Stealth**: whether the player is hidden or detected, each enemy's awareness state if the game models it (unaware, suspicious, searching, alerted), and footstep noise level if the game has one.

### 12.5 Combat assists

Optional, configurable, disclosed (core rule 22), and **decided with the user**, because they change the game rather than describe it. Candidates, preferring the game's own mechanisms: the game's own aim assist at maximum; mod lock-on and auto-target (12.2); slow motion while aiming (the global time scale, or the game's own slow-motion ability); reduced enemy accuracy or perception; damage reduction. Many blind players want the challenge kept and the information added; others want the story. Presets in the mod's settings (section 16) let each choose.
