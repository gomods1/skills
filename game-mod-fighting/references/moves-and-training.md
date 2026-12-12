# Fighting games and boxing/MMA sims: move lists, notation, execution, trials, training mode

Part of **game-mod-fighting**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 15. Moves, notation and learning

### 15.1 The move list

- The move list screen becomes a list per category (the game's own: specials, normals, strings, throws, supers, finishers, partner/assist moves), with a separate list per variation or stance, each entry announced as name then input.
- Details in the buffer (11.1): attack property, damage, frame data, meter cost, cancel rules, the game's description and tips.
- Available **during the fight from the pause menu** and **as a mod list outside it** (so the player can study any character without starting a match).
- The move list's **demonstration videos** are silent to a blind player: describe the demonstration from its move data ("jumps, then kicks down twice, overhead then low").

### 15.2 Notation to words

The command list is images: arrows, button icons, "hold", "charge", "release", "in air", "during stance". Build one converter:

- **Glyph table** from the extracted legend (4.2), in `MOVES.md`, per language.
- **Output styles**, the player chooses in the mod's settings (12.4): **words** ("down, down-forward, forward, punch"), **short words** ("down, down-forward, forward, 1"), **numpad notation** ("236 plus 1", widely used by fighting game players), and **the player's actual keys** ("S, S+D, D, U").
- **Relative directions**: forward and back, never right and left; the facing rule is stated once in help.
- **Motions by name** as an option ("quarter circle forward, punch").
- **Modifiers** in words: hold, charge for N frames if the data says, release, rapidly press, in the air, close to the opponent, during X, after X, on hit only.

### 15.3 Executing on a keyboard

Motion inputs are hard to learn without seeing a visual input display. The mod gives the display's information back:

- **Input readback** (training): a key, or a setting (12.4) that makes it automatic after each attempt, that speaks the last input sequence the game read for the player, from the game's input history ("down, down-forward, forward, punch, 4 frames"). This tells a player *why* a motion failed.
- **Interpretation**: which move the game started, or "no special: motion incomplete" if the history had a partial motion before a button.
- The game's own **simplified inputs** or **auto-combo** settings are the game's assists; point to them in help.

### 15.4 Last move and frame data

In training (and on request after any exchange): each side's last move name, whether it hit, was blocked or whiffed, damage, and **frame advantage** as the game computes it (or from the frame log: the frame each fighter could act again). "Your sweep: blocked, minus 14, punishable." If the game shows frame data on screen, read it from its source.

### 15.5 Trials and tutorials

- **Trials**: announce the trial (number, name), the step list (each step: move name and input), the current step as it advances, and on failure **where the chain broke** ("dropped after step 3; step 4, uppercut, did not come out" or "came out but missed"). A key repeats the current step; the full list is a buffer.
- **Tutorials**: read every instruction; rewrite controller wording into keys; describe demonstrations; announce the success condition and progress ("2 of 3"). Timed tutorial steps: announce time left and, if the game allows, find the untimed option.

## 16. Training mode

### 16.1 Accessible settings

Every settings page as a list: dummy state (stand, crouch, jump, CPU, record/playback), block settings (none, all, after first hit, random), recovery and wake-up options, reversal action, counter-hit settings, meter and health refill, position reset (center, left corner, right corner, swapped sides), game speed if offered, and the display options. Each option speaks name, value and what it does.

### 16.2 Recording and playback

Recording states are announced ("recording, slot 1", "recorded 3 seconds", "playing back slot 1, loop"). A key reads which slots hold recordings and their length.

### 16.3 Drills

Training mode already contains what a blind player needs to learn: set it up for them. Presets that configure the dummy through the game's own settings (or the dummy recording slots), each announced:

- **Block the low / block the overhead / mixed**: the dummy repeats the chosen attack at the chosen range; the player blocks; the mod reports block or hit per repetition and a tally.
- **Anti-air**: the dummy jumps in at intervals; the airborne cue fires; the player anti-airs; tally.
- **Crossup**: the dummy jumps over at intervals; side-switch cue; tally of correct blocks.
- **Punish**: the dummy does an unsafe move; the punish cue fires on block; the player punishes; tally.
- **Spacing**: the dummy walks back and forth; the player hears bands and tries to whiff-punish or sweep at the edge of range.

Drills also serve as the mod's regression tests (21.5).

### 16.4 Display toggles

Hitbox and frame data displays are visual; their information is spoken via 15.4 and the range readout. Input display is spoken via 15.3.
