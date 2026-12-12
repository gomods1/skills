# Fighting games and boxing/MMA sims: cue engine tuning, cue families, attack height, mapping, speech and narration in the fight

Part of **game-mod-fighting**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 14. Audio cues (additions to base §13.6 to 13.8)

base §13.7 holds the cue engine, genny-reloaded, the cue types, the one mapping, the glossary and practice; base §13.8 holds the speech scheduler. This section adds the fighting precedent, tuning and cue families.

### 14.2 The engine: fight tuning

- **Library**: default to **stereo panning** (predictable, works on speakers, and 2D fighters are a left/right world). Offer HRTF (Steam Audio or OpenAL Soft) for [3D] and [boxing], where front, back and lateral positions matter.
- **Smoothing**: ramp parameter changes over about 10 ms.
- **Latency is the whole game.** One frame is about 16.7 ms. Budget from the sim frame in which the event happens to sound leaving the speaker: the hook and snapshot (under 1 ms), the mod thread (under 1 ms), the audio buffer (WASAPI shared mode, 10 ms or less; exclusive or low-latency mode if available). Target **under 30 ms**, i.e. about two frames; measure it (21.6). A reaction cue that arrives five frames late is useless for the very moves it exists for.
- **Voice budget**: at most one continuous voice (spacing), one or two warning voices, and one-shots. Warnings duck the spacing voice.
- **Volume**: recommend in the README that players lower the game's music, not its effects.

### 14.3 Generated cues: fight tuning

- **Pitch sweeps**: up for "rising into the air", down for "coming down".
- **Stay out of the game's way**: hits, blocks, whooshes and voices fill the low and mid range and are loud and transient. Put cues in narrow bands around 1 to 4 kHz, short (20 to 120 ms), with clean attacks, and never resembling the game's own hit, block or UI sounds.
- **Timbre = category** (attack height, projectile, wall, meter, side switch); the rest of the mapping is in 14.6.
- **Fatigue**: a fight lasts minutes and a session hours; every family can be turned off or reduced to "on demand".

### 14.4 Cue families

| Family | What it tells | Trigger and design |
|---|---|---|
| **Spacing** | The gap between the fighters in range bands (13.4) | Options, choose with the user: **(a) band detents**: a short tick when the gap crosses into or out of a band, with a step per band in timbre or loudness (pitch says height, 14.6), panned to the opponent; silent while the band does not change. **(b) spacing pulse**: a soft repeating pulse at the opponent's position whose rate rises as the gap closes (parking sensor), only while neither fighter is attacking. **(c) continuous** (the SF6 and MK1 style): a pulse always playing during the round whose rate (and, as in SF6, pitch) follows the gap; pitch may carry distance here only to match a cue the game itself plays that way (base §13.7), recorded in `CUES.md`. **(d) on demand**: the range key. Detents are the least tiring default; if the game already has a continuous distance cue, add detents only. |
| **Stance** | The opponent crouched, stood up, started or stopped blocking | Soft ticks (MK1 ships these as "ducking" and "blocking" cues). Low value if the game already has them; useful otherwise, because crouching changes which attacks connect. |
| **Your range** | The opponent just entered the reach of one of your key moves | A distinct detent per key move band (for example "sweep range"), on entering only. |
| **Their range** | You just entered the reach of the opponent's best poke or special, while they are outside yours | A low, soft warning tone. This is footsies information a sighted player reads from experience with the character's hitboxes. |
| **Airborne** | The opponent jumped: direction (toward, neutral, away) and height | A rising sweep at jump start, panned to the opponent, pitch following height; a click on landing. A superjump or air dash gets a variant. |
| **Crossup / side switch** | The opponent will land or has landed on your other side; your forward and back have flipped | A warning when the opponent's projected landing point (from velocity) is past you, then a two-tone "swap" cue at the actual side switch. This is the single most disorienting event for blind players. |
| **Incoming attack** | The opponent started an attack, and how you must block it | Fired at the move's **first startup frame** (the move ID changing, not the hitbox appearing), timbre by attack property: **low** (low tone), **mid** (middle tone), **high** (high tone, can be ducked under), **overhead** (a falling sweep), **throw/grab** (a noise burst: cannot be blocked), **unblockable** (a distinct alarm). Only for moves with startup long enough to react to (a setting, 12.4, default around 15 frames); fast normals stay silent, as they are for sighted players. |
| **Projectile** | A projectile exists: where it is, its height, when it will hit | A launch one-shot at the owner, then a quiet beacon at the projectile's position, pitch by height class (low projectiles must be jumped, high ones can be ducked), rate rising as it closes; stops when it hits, is blocked, or is cancelled. |
| **Result** | What your attack did, or what happened to you | Short one-shots, only where the game's own sounds are ambiguous: **counter-hit**, **punish window** (you blocked a move that is unsafe by more than your fastest normal's startup, read from block advantage), **armor absorbed**, **parry/perfect block**, **throw tech**. Plain hit and block are usually clear from the game. |
| **Wall and corner** | How close each fighter is to the wall behind them | A detent when **your back** gets within a band of the wall (and again at the wall), a different timbre when the **opponent** is cornered. On demand via the stage key. |
| **Knockdown and wake-up** | Who is down, when they can act again | A falling cue on knockdown; a rising cue a configurable number of frames before the downed fighter can act (from the game's knockdown timer). |
| **State** | Stun/dizzy, guard break, low health, super activated by the opponent | Distinct one-shots; the opponent's super activation is urgent. |
| **Resources** | Meter bar gained, super ready, assist ready | Soft chimes, between exchanges; the speech names it when the scheduler has room. |
| **Round** | Round live, round over | A tick when the live guard opens and closes (control begins and ends), in case the announcer is missed. |

[3D] add **lateral** (the opponent stepped off-axis: a panned tick left or right) and **ring-out/edge** (distance to a ring-out edge or breakable wall behind you). [boxing] add **ropes and corner** proximity with direction, **opponent guard** (high guard, low guard, open: a soft tone changing with it, or on demand), **punch incoming** by hand and height (left/right pan, head/body pitch), **stamina** threshold chimes, and **clinch**.

### 14.5 Attack-height cues: timing is information

- Take the attack property from the **move data** (4.2) or the live hitbox, not from animation. Multi-hit moves and strings can change height between hits: cue each hit's height at the start of *that* hit's startup, as a string of cues.
- The cue must fire **no later than the frame the move starts**. A sighted player sees the first animation frame. Reading the move ID on that frame and sounding within two frames gives the blind player the same window.
- **Reaction threshold**: human audio reaction is typically around 150 to 200 ms, 9 to 12 frames, plus the input. Moves faster than that cannot be reacted to by anyone; cueing them is noise. Make the threshold a setting; show the player in training which of the opponent's moves are "reactable" at the current setting.
- **Feints and cancels**: if the move is cancelled before its hitbox, play a short "cancelled" tick so the player learns the difference.
- **Throws** are not blocked; their cue says "tech or move", and the game's throw-break timing is a result cue.

### 14.6 One mapping: fight specifics

base §13.7's one mapping applies, with these fighting specifics:

- **Pan** = horizontal position relative to the player's fighter (in 3D and boxing, its bearing).
- **Pitch** = height (airborne height, attack height, projectile height). Higher = above. A side-view fighter is a game where things are above and below the player, so pitch says height there too (base §13.7), and closeness goes to repetition rate and gain.
- **Muffled** = behind: the side the player's fighter faces away from in 2D and 2.5D; behind its back in 3D and boxing.

### 14.7 Practice and presets

- **Practice drills in training mode** (16.3): the dummy repeats a low, an overhead, a jump-in, a projectile, a crossup, at set intervals, so the player learns each cue in the actual soundscape.
- **Presets**, chosen in the mod's settings (12.4): "essentials" (side switch, airborne, attack height, projectile, round), "footsies" (adds spacing bands and range warnings), "everything", "game's own cues only" (mod cues off, speech on).

### 14.8 Speech in the fight

base §13.8 applies; in the fight:

- The **time-to-live** is short: 0.5 to 1.5 seconds; a stale combo summary is dropped, not spoken late.
- **Speak between exchanges**: hold normal-priority fight messages while either fighter is attacking or airborne, and release them in neutral, during knockdowns, and between rounds.
- **Terse phrasing**: "12 hits, 34" rather than "you landed a 12-hit combo for 34 percent damage"; "super ready"; "corner". The long form goes to the Fight log.
- Verbosity levels for the fight, a mod setting (12.4): **off** (cues only), **results** (round results and critical thresholds), **standard** (plus combo summaries, meter ready, knockdowns), **verbose** (plus move names of the opponent's specials as they happen, for learning).

### 14.9 Cinematic narration (guidance)

Guidance, not a rule. The full pattern is in base §13.6. In a fighting game the live round is a reaction test, so there it stays plain (14.8). Narration fills the moments when nobody can act:

- **Supers, critical arts, finishers and fatalities**: these cinematics play while input is locked. Describe what the cinematic shows in one or two sentences, authored per move ID from screenshots, then the damage ("Her fist drives him through three walls into the street below. 38 percent."). Time it to the cinematic's length and drop whatever has not been said when control returns. If the game ships its own descriptive audio for these (14.1), use it and don't duplicate it.
- **Intros, KOs, round and match end, win poses and win quotes**: a line each, between rounds.
- **The stage**: one sentence on the first round (from observation), together with any hazards (17.1).
- **Story mode** (17.2): audio description of cutscenes between spoken lines, into the Story buffer. Say who the player controls next.
- The setting is separate from fight verbosity: `Narration: off / story only / story and cinematics`.
