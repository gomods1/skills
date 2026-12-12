# Racing games: the Steering Guide (normal and inverted)

Part of **game-mod-racing**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 14.5 The Steering Guide

The cue a blind player steers by, the way a sighted player steers by looking down the road. Forza Motorsport's Steering Guide pans the car's engine and tyre sound toward where the car needs to go (14.1); Top Speed puts the player's engine where the car is on the road; game-mod-shooter uses the same look-ahead steering for roads. Build it right after the track model (13.4) and spend more tuning time on it with the user than on any other cue. It deliberately tells the player where to steer: together with its inverted mode, the heading guidance after a spin and Forza's braking-rate cue (14.4), it is a user-approved exception (2026-12-01) to core rule 21's "position, never instruction".

**What it computes**, every physics tick:

1. A **target point** on the reference line ahead of the car's *s*: look-ahead distance = speed × **look-ahead time**, with a minimum of a few meters at low speed and a maximum. The look-ahead time is the player's setting (Forza's "lookahead offset"); start around 0.5 to 1.5 seconds and tune with the user (a starting hypothesis, not a measured value). Too short and the guide moves only once the corner has started, so the car weaves; too long and the player turns in early and cuts the inside: "You need to have enough time to react, but you don't want to have too much time, because then you'll turn too early" (Brandon Cole, 14.1).
2. The **reference line**: the racing line by default; the centerline as an option for beginners and for roads without a line ([open world]); the pit lane line once the player has chosen to pit.
3. The **steering error** *e*: the signed angle, in the car frame (13.3), between the direction the car is **travelling** (its velocity, not its nose: a sliding car's nose lies) and the direction to the target point. Blend toward the nose direction at very low speed, where velocity is noisy. This one number folds where the car is (lateral offset) and where it points (heading) into what the player needs: which way and how much to steer.
4. The **pan**: *p* = sign(*e*) × curve(|*e*| / full-scale angle), clamped to ±1.
   - a narrow **centre band** (about a degree) so a car on the line sounds still, not jittery;
   - a curve with **more gain near the centre** (for example a square root): small pan differences near the middle are the hardest to hear, and they are the corrections that matter at speed;
   - the full-scale angle is the **sensitivity** setting;
   - smoothing (base §13.7) of a few tens of milliseconds at most, or the guide lags behind the car.

**Direction: normal or inverted.** Players hold strong and opposite preferences, so this is a setting, asked at first run with a preview of each, never a default picked silently:

| Mode | The sound is | Sound on the left means | The player |
|---|---|---|---|
| **Normal** (steer toward; Forza's default) | Where the car must go: the road | Steer left | Steers toward the sound until it is centred, like following a voice |
| **Inverted** (pull back; Forza's invert) | Where the car is, relative to where it should be: the car | The car is too far left, or pointing left of the line: steer right | Steers away from the sound and "pulls the car back to centre", like hearing your own engine's place on the road in Top Speed |

Both use the same error and curve: inverted is *p* = −*p*. Players who think of the sound as the road prefer normal; players who think of it as their car prefer inverted. The glossary preview (14.8) says it in words: "sound on the left: steer left" or "sound on the left: you are too far left, steer right".

**What carries the pan** (choose with the user, both can be offered):

- **The car's own engine and tyre sound** (Forza, Top Speed): adds nothing to the mix and uses the sound the player already follows. It needs control over where the player car's sound emitters sit relative to the listener: a 3D position, pan or RTPC parameter in the audio middleware (Wwise, FMOD, the engine's own), found in 4.5. Move the **player car's emitters only**; never rotate the listener, which would also move the opponents, walls and kerbs and break the spotter. Check every camera: in the cockpit view the engine sits almost on the listener.
- **A guide tone** on the mod's own stream: a soft tone, a narrow noise band, or a tick at a steady rate, outside the engine's band (14.3). Easier to build, but it is one more sound for hours; offer "quiet near the line" (volume rising with |*p*|).
- **Pan law**: equal-power. Test on headphones (Forza's cues are optimized for them) and on speakers.

**Edge cases**:

- **Standing start and very low speed**: the minimum look-ahead distance and the nose direction keep the guide stable.
- **Spin, facing backwards** (heading error past about 90 degrees): the guide hands over to the heading and wrong-way cues (14.4). Never let its pan flip from one side to the other as the car rotates through 180 degrees.
- **Reverse gear**: the velocity points backwards; use the nose, or mute the guide and let the heading cue lead.
- **Off track, reset, rewind**: the target point comes from the nearest *s* after the jump (13.1).
- **AI takeover, auto pit lane, replays**: silent (live guard, 13.1).
- **Racing in traffic**: the guide pulls toward the racing line while the player defends or passes on purpose. Offer lowering its volume while the spotter reports a car alongside (14.4, 15.4), and decide with the user whether that helps.
- **Chicanes and esses**: a long look-ahead cuts through them; the look-ahead is time-based so it shortens at low speed.

**Per device**: a gamepad's stick follows the error almost proportionally, so gamepad drivers can use a finer sensitivity and a shorter look-ahead; keyboard steering ramps, so it usually needs a longer look-ahead and a wider centre band (12.3, 12.4). Store the guide's settings per device, and switch with the device the player is using.

**Settings** (19): on or off; direction (normal or inverted); look-ahead time; sensitivity; centre band; response curve; reference line; what carries it (engine, tone, both); volume and pitch of the tone; quiet near the line; preview.

**Validation**:

- Log *e* and *p* per tick in the lap log. On a clean lap by the game's AI or a replay, the AI's own steering input should follow the normal-mode pan with a lead equal to the look-ahead time. A sign that disagrees means left and right are swapped somewhere (13.3).
- The test driver (21.1) steers on *p* alone (stick = gain × *p*). If it laps the track, the guide carries enough information; if it weaves, the look-ahead or smoothing is wrong; if it runs wide, the curve or sensitivity is.
- Scenario checks in 21.5.
