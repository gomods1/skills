# Fighting games and boxing/MMA sims: snapshots, round flow, spatial model, range model, HUD

Part of **game-mod-fighting**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 13. Fight foundations

### 13.1 Snapshots and events

- **FrameSnapshot** per sim frame (5.3): everything in 4.3 for both fighters, projectiles and the round. The previous snapshot is kept; **events are derived by comparing the two** (state entered/left, move started, hitbox active, health dropped, meter crossed a bar, side changed, landed, knockdown, wake-up), unless a hook on the game's own resolution function gives them exactly (prefer the hook for hit, block, counter-hit, parry, armor and throw results; use the diff for everything else).
- **The live guard** (the fighting equivalent of a preview guard): cues and fight speech only while the round is live and the fighters are under player or CPU control. Silent during intros, win poses, cinematic supers and special cinematics (announce "super, 30 percent" after, from the damage delta), replays, the demo videos in the move list, attract mode, and loading. Centralize in one `LiveGuard`.
- **Rollback and replays**: if the game's rollback machinery runs offline (some games resimulate even against the CPU, and training mode's "replay"/"reset" features restore saved states), a snapshot can jump backwards. Detect a frame counter that moved backwards or jumped, discard derived events that happened in frames that were resimulated, and never play a cue twice for the same frame. Online, the mod is inert anyway (genre rule G1).
- **Hitstop and superfreeze**: the world freezes for several frames on every hit and at super activation. Cues are keyed to sim frames: a continuous spacing cue holds its state through hitstop rather than cutting out; one-shots fire once.
- **Priorities**: *urgent* (incoming attack of a height you must block differently, crossup, opponent's super activation, your health critical), *normal* (hit/block results, combo summaries, meter ready), *ambient* (announcer lines already spoken by the game, round timer ticks). Verbosity drops ambient first.
- **Floods**: a combo is dozens of hit events. The Fight log gets every line; speech gets one summary after the combo ends ("12 hits, 34 percent"); cues carry the per-hit feel if at all (the game's own hit sounds usually suffice).

### 13.2 Round flow

Announce, through `LogEvent`:

- **Before the round**: "Round 2. Scorpion versus Sub-Zero, you are on the left, you lead 1 to 0" (characters, side, score, stage on the first round).
- **Fight start**: a cue (the game's announcer usually covers it; do not double it with speech).
- **Round end**: winner, method (KO, time-out, double KO, draw, perfect, special finish), health left for both, time remaining. Then the round summary into the buffer: damage dealt and taken, longest combo, knockdowns, meter used.
- **Match end**: result, match summary, rewards, and what the next screen is.
- **Finisher windows** (the game asks for a special input sequence at the end of the match, sometimes at a specific distance, within a time limit): announce the window, the time available, the current range in the finisher's own terms ("close", "mid", "far", or the game's distance requirement from the move data), and each finisher's input from the move list; a key lists them. This is exactly where a sighted player reads the screen and a blind player is lost.
- **Mid-match special states** the game announces visually ("comeback" mechanics, stage transitions, a partner or assist becoming available, a timer-based effect ending).

### 13.3 Spatial model

Getting geometry wrong breaks every cue silently: left and right swapped, "toward" and "away" confused after a side switch. Establish **in the running game** and write into `CLAUDE.md`:

- **Axes and units**: which coordinate is horizontal, which is height, sign conventions, the unit (verify by walking against training mode's own distance or position readouts if it has any, otherwise by stage width).
- **Facing and side**: which field says a fighter faces right, how the side (left/right of the opponent) is decided (it is not always "whose x is smaller": many games update facing only on the ground, only between moves, or after a delay). The player's **forward and back inputs follow facing**, not the screen. Read facing from the game.
- **What "distance" means**: sighted players judge the **gap between bodies**, not between centers. Use the game's own collision boxes (push boxes) if available: gap = distance between the facing edges. Record which you use.
- **Pan relative to the player's fighter** (core rule 21): the opponent, a projectile or a wall on the player's right sounds right, whatever the camera shows; in 2D and 2.5D that is simply which side of the player's fighter it is on and how far. "Behind" is the side the player's fighter faces away from.
- **Height**: ground level, jump height, and "airborne" state from the game's state flag, not from height > 0 (some moves hover at ground level, some ground moves lift the body).
- **Walls and corners**: distance from each fighter to the wall behind them, from stage bounds or the camera's scroll limits, whichever the game actually enforces (verify by walking into both walls on several stages). Stages of different widths change everything.
- [3D] **Lateral axis**: the line between the fighters defines "forward"; a sidestep moves off that line. Track the angle between the line and the player's facing, and the opponent's lateral offset: "they stepped to your left" is information a sighted player sees.
- [boxing] **Ring model**: position in the ring (center, near ropes, in a corner, which corner), distance to the opponent in reach terms, relative bearing, and which way each fighter faces. Use the listener = the player's fighter facing the opponent.

### 13.4 The range model

Absolute distance means nothing to a fighting game player. What matters is **"can this move reach from here?"**. The range model turns the gap into the player's own vocabulary:

- **Range bands** built from the move data (4.2): for the **player's** character, the reach of their throw, fastest normal, longest normal, main low poke, sweep, key specials; for the **opponent**, their longest normal and their key specials. Reach = horizontal hitbox extent from the move data plus the movement during startup.
- **Calibration** in training mode: for each band, place the dummy at increasing distances with the frame log running, do the move, and record the largest gap at which it hits. **Measured reach wins over computed reach.** Store per character in `ranges/<character>.json`, with the build.
- **Named bands**, in order, per player and configurable: *throw*, *close*, *poke*, *sweep*, *their poke* (you are inside the opponent's range but outside yours, or the reverse, which is the heart of "footsies"), *mid*, *far*, *full screen*. Keep it to five or six; more cannot be heard.
- **Both directions**: "in your sweep range" and "in their poke range" are different facts and both matter. The cue set encodes the player's bands; a separate warning cue marks "you are in their best poke's range and they are not in yours".
- **Stance and variation changes** switch the band table.
- **Readout key**: speaks the current band for both, the gap in steps (the game's own walk-step distance is a unit players can feel), and the wall distances.
- [boxing] Bands are **reach**: out of range, jab range, power punch range, clinch range.

### 13.5 Status and HUD

Keys and threshold events for everything the HUD shows: health (percent and, if the game shows recoverable health, both), round wins, timer (announce at thresholds: 30, 10, 5 seconds), **every meter by its usable units** ("super: 2 bars", "breaker available", "assist ready", "guard meter low", "stamina 40 percent"), status effects on either fighter (poison, stun build-up, buffs, installs, stance), and character-specific resources (stacks, charges, stances, summoned objects on screen). Threshold crossings are events with a short cue plus speech between exchanges: meter bar gained, super ready, assist ready, your health critical, opponent's health critical, guard about to break, stun about to happen.

Anything the HUD shows only as color or flashing (a bar turning red, a portrait flashing on a status, a "counter" or "punish" text flash, the combo counter) becomes an event, a cue or a Fight log line.
