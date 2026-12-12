# Fighting games and boxing/MMA sims: input, local versus, mod settings

Part of **game-mod-fighting**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 12. Input (additions to base §12)

### 12.1 Keys

Fight input is the game's; the mod's keys must stay out of its way.

- **Extract the game's default keyboard bindings first** (base §12.1), and read the player's current bindings at runtime: fighting game players rebind.
- **No mod key during the fight may share a key with any fight binding**, not even an inert-looking one: a direction or button pressed "for the mod" is also a move input.
- **No modifiers held during motions**: a mod layer key held with the left hand while the right hand does motions breaks execution. Put fight-time mod keys on a block the player's hands do not use (function keys, the numpad if the player does not play on it, keys near the screen reader's own keys), rebindable.
- **Fight-time mod keys are read-only queries**: health and meters, range readout, round and timer, "where is the wall". They speak through the scheduler and never pause the game.
- Menu-time and pause-time keys (help, buffers, move list reader, glossary) can use the richer key set.

Fight keys in addition to base §12.1's baseline (all rebindable in the mod's settings, 12.4):

| Key | Action |
|---|---|
| status | Both fighters: health percent, recoverable health, meters and bars ready, rounds, timer |
| range | Current gap in the range model's words ("sweep range, 3 steps to your wall") |
| stage | Position on stage: distance from each fighter to their wall, who is cornered |
| last move | Training: last move performed by each side, result and frame advantage (15.4) |
| review buffers | Ctrl+arrows (outside fights, or on keys free of fight bindings); Ctrl+Up after focusing anything reads its details (11.2) |

Fight verbosity, cue presets, cue volumes, notation style and every other preference are settings (12.4), never keys (base §12.1, genre rule G17).

### 12.2 Suppression

The mod suppresses nothing in the fight. In menus, suppress per key only while a mod claim is active (the mod's own list views), using the input paths found in section 2, and never on the fight input path (genre rule G4).

### 12.3 Local versus

Know which side the blind player is on: read it from the game's own device-to-player assignment where possible; otherwise a mod setting ("my side: player 1, player 2, follow the keyboard"), changed in the mod's settings (12.4), never with a key or a file edit. All cues and speech are from that side's point of view. Two blind players at one PC need two cue sets and headphone routing per player: treat it as a later milestone and design the audio engine so a second output device is possible.

### 12.4 Mod settings (additions to base §16)

Settings in addition to base §16's: fight verbosity (14.8), cue presets (14.7), per-family enable and volume, master cue volume (base §13.7), spacing cue style (14.4), attack cue reaction threshold (14.5), range band selection (13.4), notation style (15.2), player side (12.3), game narration vs mod speech (section 8).

- The mod's tab in the game's own settings UI (base §16) often sits next to the game's own accessibility tab.
- Reachable from the pause menu during a match too (through the game's options if the pause menu opens them, otherwise through the mod's entry), so a player can adjust cue volumes or fight verbosity without leaving the match.
