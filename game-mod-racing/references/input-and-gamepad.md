# Racing games: keys, suppression, keyboard and gamepad driving

Part of **game-mod-racing**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 12. Input (additions to base §12)

### 12.1 Keys

Driving input is the game's; the mod's keys must stay out of its way.

- **Extract the game's default keyboard bindings first** (4.2), and read the player's current bindings at runtime: racing players rebind, and many drive with a controller or a wheel.
- **No mod key during the drive may share a key with any driving binding**, including the ones players forget: look back, change camera, handbrake, clutch, shift up and down, rewind, horn, pit limiter, DRS/boost.
- **No modifiers held while steering**: keyboard steering holds arrow keys for seconds at a time. Put drive-time mod keys on a block the player's hands do not use (function keys, or the numpad if neither the game nor the screen reader uses it), rebindable. Every drive-time query also gets a **gamepad binding** (12.4), and the most used ones (position, gaps) a wheel button binding: a gamepad or wheel driver has no free hand for the keyboard.
- **Drive-time mod keys are read-only queries**: position and gaps, lap and times, car status, "what's the next corner", "where am I on the track", standings. They speak through the scheduler and never pause the game.
- Menu-time and pause-time keys (help, buffers, track reader, glossary) can use the richer key set.

Racing keys, added to base §12.1's baseline (all rebindable in the mod's settings, section 19):

| Key | Action |
|---|---|
| position | Race position of total, gap to the car ahead and behind with their names |
| lap | Lap of total (or time remaining), current lap time, last lap, best lap, delta |
| car | Speed, gear, fuel (laps remaining), tyre wear, damage |
| track | Where on the track: distance along the lap, the current or next corner by name and number, distance to it |
| next corners | The next two or three corners with direction, severity and distance |
| standings | Speak the top of the order, or open it as a list when paused |
| review buffers | Ctrl+arrows (when paused, or on keys free of driving bindings); Ctrl+Up after focusing anything reads its details (base §11.3) |

### 12.2 Suppression

The mod suppresses nothing in the drive. In menus, suppress per key only while a mod claim is active (the mod's own list views), using the input paths found in section 2, and never on the driving input path (genre rule G4) unless a chosen assist requires it (16.3).

### 12.3 Keyboard driving

Many blind players drive with the keyboard. Keyboard steering is digital: the game ramps a virtual steering value while the key is held and returns it when released, with settings for speed and return. These settings decide how drivable the game is. Find them, make them reachable from the mod's help, and explain them. Some games also have an analog-to-digital "steering sensitivity" and a "steering assist" that damps it; both belong in the assists discussion (16). A keyboard can only ramp steering in and out, so the Steering Guide (14.5) usually needs a longer look-ahead and a wider centre band with it than with a gamepad.

### 12.4 Gamepad driving

Many blind racing players prefer a gamepad to the keyboard, for finer control. Treat it as the main driving device, not an afterthought:

- **Analog steering**: stick deflection sets a proportional steering angle. The small, continuous corrections the Steering Guide asks for (14.5) are a small thumb movement, where a key can only ramp towards full lock and back.
- **Analog throttle and brake** on the triggers: partial throttle on corner exit, trail braking into the apex, braking as hard as the deceleration cue's rate says (14.4). A key is either on or off.
- **Rumble** is information: the game's vibration (and impulse triggers on Xbox pads, adaptive triggers on DualSense) carries kerbs, grass, wheelspin, lock-up, ABS and impacts. Forza Motorsport uses haptics to tell blind players the car has gone onto grass (14.1). It is a channel like the engine note (genre rule G7).
- **The hands never leave the pad** during a race. The left thumb is on the steering stick and both index fingers are on the triggers for the whole lap; anything only on the keyboard is out of reach until the player pauses.

**Reading the gamepad** (for the mod's own buttons and the lap log):

- Read it the way base §12.4 says, without taking it, and never hook the game's own input read to steal buttons (genre rule G4). Poll on the mod's thread at 100 to 250 Hz, never on the game's input thread.
- For the lap log (5.3) and the Steering Guide's calibration, record both the raw stick and trigger values and the game's **processed** steering, throttle and brake (after its deadzones, curve and steering assist, 4.5).

**The mod's controls on the gamepad**:

- Extract the game's default controller bindings and read the current ones (4.2). Record in `CLAUDE.md` which buttons the game leaves unused in the drive, in menus and in pause. Do not assume a layout: games commonly put shifting on the bumpers or face buttons, the handbrake on a face button, look-back on a stick click and HUD pages, radio or camera on the D-pad, but verify every one.
- **Drive-time queries** go on buttons the game leaves free during the drive. If there are not enough, use a **chord whose held button is one the game does not use in the drive** (for example: hold View, press a D-pad direction). The game ignores that button, so the chord needs no suppression. Never build a chord on a button the game uses: that would mean suppressing the game's input (12.2, genre rule G4).
- Choose the layout with the player. The right thumb is the one that can leave its place briefly (face buttons, D-pad on straights if the player is happy to move the left thumb); a query the player needs mid-corner must be on a button reachable without letting go of the stick or the triggers. Back paddles (Elite, Edge and similar pads) are mapped by the player's own software: read them as whatever buttons they send.
- **Menus** and **spoken button names**: as base §12.4 says.
- Gamepad bindings are rebindable in the mod's settings (19), with the same conflict check against the game's controller bindings as 12.1 does for keys.

**The game's gamepad settings** decide how drivable the game is: steering deadzones (inner and outer), steering linearity or sensitivity, trigger deadzones, vibration and trigger rumble strength, and the steering assist. Find them, make them reachable, and explain them in help (16.1). Discuss the tuning with the player rather than imposing one; blind gamepad drivers often want a small inner deadzone (so small corrections register), a response close to linear (so stick position predicts steering angle) and vibration on.

**Haptics** (base §12.4): the game's rumble and trigger rumble are information blind drivers rely on; the mod never writes over them. A mod haptic cue (for example a short pulse on the side of a car alongside) only on a motor the game never uses, chosen with the user, and off by default.

**Testing**: a virtual gamepad (ViGEmBus) installs a driver: ask first (section 1). Without one, test with the physical pad and the user's help, and record in `PLAYTEST.md` which pads were tested (Xbox, PlayStation, Steam Input on and off). Steam Input only applies when the game is launched through Steam, so the Steam Input tests use a Steam launch with the user available (base §5.1).
