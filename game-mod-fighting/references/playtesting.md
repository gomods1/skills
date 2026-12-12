# Fighting games and boxing/MMA sims: playtesting harness, coverage, edge cases, latency measurement

Part of **game-mod-fighting**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 21. Playtesting (additions to base §17)

### 21.1 The harness

base §17.1's harness, with these fighting rows:

| Need | Implementation |
|---|---|
| **Eyes** | Shots named by sim frame: `shots/<session>/<frame>_<label>.png`. |
| **Hands** | `SendInput` with **scancodes**, held for whole frames, scheduled by the game's frame counter (motions and links need frame-accurate timing). Training mode's own recording/playback is often a better way to make the dummy act. |
| **Ears** | The speech log and the **cue log** (cue name, parameters, sim frame, audio timestamp), tailed per step. |
| **State probe** | The frame log (5.3): the ground truth for positions, states, moves and results. |
| **Memory** | `PLAYTEST.md`: sessions (date, build, mode, characters, findings with shot and frame references) and the coverage map. |
| **Reset** | Training's position reset, a menu script back to character select, kill-by-PID and relaunch on a hang. |

Harness rules as in base §17.1; in addition, never send keys unless the mode is offline.

### 21.2 Coverage map

- **Fight states**: every row of the fight-state table, from both sides of the screen, against the CPU and in training.
- **Characters**: every character (and variation, stance, partner): select screen entry, move list reading (every move's notation converted and checked against the game's image), range calibration (13.4), attack property of every move in the attack cue table, one arcade/tower run.
- **Stages**: every stage: width and walls verified, transitions, hazards, interactables, and any stage-specific sounds that could be confused with cues.
- **Modes**: story to the credits, every tower/ladder type, every trial, every tutorial, every training setting, every meta mode.

A row is covered when it has a screenshot or frame-log excerpt, a speech and cue log excerpt, and a verdict.

### 21.3 Save and profile library

Keep copies of milestone profiles (fresh profile, story chapter starts, towers unlocked) outside the game folder with a note of build and state (base §17.3). Server-side progression is not yours to reset or manufacture (genre rule G16): plan routes that reach states naturally.

### 21.4 Edge-case matrix

**Menus**

- Character select with every variation, locked characters, random select, both cursors moving, the select timer running out.
- Move lists with the longest notations (charge moves, multi-stance strings, conditional follow-ups); every glyph type spoken correctly in every notation style and language.
- Pause during a super, during a combo, during a finisher window; unpause into a live round.
- Controller disconnected prompts, keyboard as P2, rebinding keys (the mod rereads bindings).

**Fight**

- Side switches: crossups, jump-overs, throws that switch sides, sidesteps in 3D, corner escapes, a round starting with swapped sides.
- Corners and walls on the narrowest and widest stages; stage transitions; ring-outs [3D]; ropes and corners [boxing].
- Simultaneous events: trades, clashes, both fighters airborne, two projectiles at once, a projectile and a jump-in together, a partner/assist attack plus the main fighter's attack.
- Every attack property: high, mid, low, overhead, throw, unblockable, multi-hit strings that change height, armored moves, feints and cancels, supers and their cinematics.
- Hitstop, superfreeze, slowdown on the final hit, and pause: cues hold or resume correctly and never repeat.
- Knockdowns of every kind (soft, hard, wall splat, ground bounce), wake-up options, and the opponent's wake-up.
- Round endings: KO, time-out, double KO, draw, perfect, comeback states; the finisher window and its success and failure.
- Rollback or state restore in training (reset, replay): no repeated or phantom cues.

**Timing and robustness**

- Cue latency (21.6) at the game's supported frame rates and at the lowest graphics settings; with and without vsync.
- The mod's sim-tick cost and input latency (genre rule G4) measured, before and after the mod.
- The game patched: build gate announces it; move data and range calibration marked stale.

### 21.5 Scenario checks

Run from a debug key in training, each with an expected result against the frame log:

- "Dummy at the edge of your sweep's measured reach → band is 'sweep'; one step back → 'mid'."
- "Dummy jumps over the player → crossup warning before landing, side-switch cue on the frame facing changes, `forward` in speech now means the other direction."
- "Dummy does its overhead → overhead cue within 2 frames of the move ID change; no cue for a jab."
- "Dummy fires a low projectile → launch cue, beacon panned to the projectile, pitch 'low', stops on block."
- "Player blocks an unsafe move → punish cue; blocks a safe one → no cue."
- "Player walks back to the wall → 'near wall' detent at the configured distance, 'at wall' at contact, on both sides of the screen."
- "Super cinematic plays → no spacing cues during it; damage spoken after."

Rerun all after every change to the spatial model, the range model, the event deriver or the cue engine.

### 21.6 Latency measurement

- **Cue latency** (base §13.7's loopback method, run alongside the frame log): mark the sim frame of each triggering event (move start, jump start) and report the distribution in frames. Target: two frames or less (14.2).
- **Input latency**: compare the frame at which the game reads an injected input with and without the mod loaded, over many samples; any difference is a bug (genre rule G4).
- **Speech**: time from event to the speech call; how many messages the scheduler dropped by TTL per round (too many means the fight verbosity is too high).

### 21.7 Sighted pass, then blindfold pass

**Sighted pass (mapping)**: play with screenshots and the frame log, to learn each screen, character and stage and fill the inventories. Every mismatch between what the screenshot shows and what the mod said or cued is a finding.

**Blindfold pass (proof)**: using only the game's bindings and the mod's keys, and deciding only from the speech and cue logs (you cannot hear; read the cue log as the player would hear it, in order, with timing), navigate from the main menu to a character, learn two special moves from the move list, pass the drills (16.3), and win fights against the CPU. The user (or a blind tester) must do their own monitor-off sessions at each milestone: perception of cues, masking by the game's sounds and fatigue can only be judged by ear.

Order: sighted pass of a character or mode → fixes → blindfold pass → fixes → next. Keep going until a blindfold run has covered story mode to the credits, a full tower or ladder with several characters, and every trial type.

### 21.8 Debug loop

In addition to base §17's loop:

- Launch offline.
- Wrong cue or range: find the frame in the frame log, compare with the snapshot the mod used, fix the model, rerun the scenario checks.
- **Development helpers** behind a debug flag, acting offline only and never on server-side progression (genre rule G16).
- Ask the user to confirm what was actually heard whenever timing, masking, ordering or screen reader behavior matters.
