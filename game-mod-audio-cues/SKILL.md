---
name: game-mod-audio-cues
description: Audio cues for game accessibility mods: miniaudio stream, latency, stereo/HRTF, genny-reloaded cue sounds, CUES.md, beacons, proximity sensors, scans, detents, one mapping, audio glossary. Use when adding, tuning or debugging any sound cue or spatial audio in a game mod.
---

# Audio cues

> Part of the game-mod skills. Load **game-mod-core** first: it holds the rules, the permissions and the map of every section. Numbers such as 10.4 or "section 11" are sections of the base playbook (that map says which skill holds them); "rule N" is a core rule. Each section keeps its number in its heading, so a reference can be found with a search for `## 10.4` or `### 10.4`.

Two core rules govern every cue: rule 21 (every cue sounds where its thing is, relative to the player's character; never where the player should go) and rule 22 (cues are on by default in real-time play, opt-in through the preset elsewhere; assists are separate and opt-in). Speech timing in real time (13.8) is in game-mod-speech. Render cue sounds with the genny-reloaded skill.

## 13.7 Audio cues

Speech says one thing per second at best. Anything a sighted player tracks continuously (where things are, how close, what is coming) needs feedback within tens of milliseconds, about several things at once. That is the job of **audio cues**: short sounds the mod plays itself. In menu-driven and turn-based games they are an extra for spatial tasks, opt-in through the recommended preset; in real-time games they carry most of the moment-to-moment information and are on by default (rule 22). The genre skills say which cue families the genre needs, how fast they must be, and what commercial games and audio games did before.

**The engine**

- **Play cues through the mod's own audio stream**, not the game's mixer. The game ducks, pauses and filters its mixer during menus, cutscenes, slow motion and damage effects, and hooking a native game's audio middleware is a large reverse-engineering job. A separate output stream mixed by Windows is independent of all that.
- **Library**: miniaudio (single header, vendored) is enough for output, mixing and synthesis. Its built-in spatialization is panning, distance attenuation and doppler, with no HRTF. For headphone users who want front/back and elevation localization, add HRTF rendering (Steam Audio on top of miniaudio, or OpenAL Soft, which includes HRTF). Offer **stereo panning (default; works on speakers and is the most predictable)** and **HRTF (headphones)** as a setting where front and back matter. Check each library's license and ship its text.
- **Threading**: the audio callback thread owns the voices. The game thread sends parameter snapshots (positions, pitches, gains, which voices are active) through a lock-free queue or atomic double buffer. Never lock, allocate, log or call the game from the callback. Never block the game thread on audio.
- **Smoothing**: ramp every parameter change over about 10 to 30 ms, and fade voices in and out over a few milliseconds. Unsmoothed changes click and crackle at frame rate, which reads as noise, not as information.
- **Latency**: use a short buffer (WASAPI shared mode, around 10 to 20 ms) and **measure** the time from a game event to the cue: record the output with a WASAPI loopback capture while the event log runs, mark the frame or tick of each triggering event and the first sample of its cue, and report the distribution. Each genre skill sets its budget; a reaction cue that arrives late is useless for the very thing it exists for.
- **Do the spatial math yourself**: each frame, compute each source's direction and distance (and, in 3D, elevation) relative to the player's character in the current mode's reference frame, then map them to pan, pitch, gain, filter and repetition rate with the documented mapping below. Relying on a library's 3D model makes the mapping implicit and hard to tune; feed it listener-relative positions if you use it at all.
- **Voice budget and priority**: at most three or four continuous or repeating voices plus one-shots at any moment. Each cue has a priority; an urgent cue ducks the others. Which voices are active depends on the play mode.
- **Volume**: master and per family, set in the mod's settings (16), plus an instant **silence-all key** (a momentary action, not a saved setting). Recommend in the README that players lower the game's music volume in its own settings; the mod does not change game audio.
- **Device changes**: headphones unplugged or the default device changed → restart the stream on the new default device, log it, keep going.
- **32-bit games**: miniaudio compiles for x86, so cues run in-process; only speech needs the bridge (8.3).

**Generated cues (genny-reloaded)**

Render every cue's sound with the **genny-reloaded** skill (`genny-reloaded` CLI), never plain genny, as short `.wav` files shipped in the mod's `cues/` folder. The mod loads them at startup and shapes them at runtime (pan, pitch, gain, repetition rate, filter), so every parameter can still be tuned from a data file during development. Record the exact genny-reloaded request behind each file in `CUES.md` so any cue can be regenerated.

- **Building blocks** to ask genny-reloaded for: oscillators (sine, triangle, pulse, saw), filtered noise (white, pink), ADSR envelopes, FM synthesis for bell-like and metallic timbres, pitch sweeps (rising and falling chirps), clicks (a few milliseconds of filtered noise) for ticks and detents.
- **Definitions in data** (`cues.json` or an ini next to the mod): name, family, file, base pitch, duration, repeat rule, gain, filter. A debug-build reload key applies edits in game while tuning with the user. Players never edit this file: what they can change (families, volumes, presets) is in the mod's settings (16). Keep `CUES.md` in sync.
- **Timbre identifies the category** before location is even processed (for example: a beacon a soft sine ping, a hostile a harsh buzz, a pickup a bright bell, a wall filtered noise, danger a descending alarm). These are examples to start from, not a specification: tune them with the user.
- **Cut through the game**: find where the game's own sound sits (most action, engines and music fill the low and low-mid range) and put cues where it is not, usually somewhere between 500 Hz and 4 kHz, short, with sharp attacks. Never make a cue that resembles the game's own UI, weapon, hit or engine sounds.
- **Front and back**: stereo panning cannot tell them apart, and HRTF only partly can. Encode "behind" explicitly: a low-pass "muffled" variant, a lower-pitched variant or a double pulse.
- **Distance**: loudness alone is ambiguous (quiet because far, or a quiet cue?). Combine gain with **repetition rate** (faster = closer, like a parking sensor) and optionally low-pass filtering for far sources.
- **Fatigue**: players listen to these for hours. Prefer soft, short sounds; repeat only while the information changes or the player asks; make every repeating cue stop when it is not needed (arrived, target lost, mode changed).

**Cue types**

| Type | Behavior | Examples |
|---|---|---|
| One-shot | Plays once, positioned where the event happened | Hit confirmed, pickup collected, interaction available |
| Beacon | Repeating ping at a position; rate grows as it gets closer | Next path point, scanned target, a guidance waypoint |
| Continuous tone | Sustained, parameters updated every frame | Aim error, lane position, spacing to an opponent |
| Proximity sensor | Beep rate grows with closeness, positioned in the direction of the obstacle | Walls, drop-offs, a vehicle ahead |
| Scan sweep | A burst of positioned one-shots in distance order after a key press | "What is around me" scan |
| Detent | Short tick when crossing a boundary | Cursor crossing a tile edge, facing a compass direction, entering a lane |

**One mapping for the whole mod**

Each acoustic parameter means one thing everywhere, in every mode:

- **Pan** = horizontal direction of the thing, relative to the player's character.
- **Pitch** depends on whether anything can be above or below the player (user, 2026-11-16, refined 2026-12-01). In a **flat 2D** game (top-down, a flat field like BALL x PIT) nothing is above or below the player, so **pitch = closeness** (higher = closer). In a **3D** game, and in a **2D side view** where things jump, fly and attack high or low (a fighting game, a platformer), **pitch = height** relative to the player (higher = above; human elevation localization is weak, so pitch carries it, as The Last of Us Part II does), and closeness goes to repetition rate and gain. Record the choice in `CUES.md`.
- **Repetition rate** (and gain) = closeness.
- **Timbre** = category.
- **Muffled** = behind.
- **Position, never instruction** (rule 21): every parameter describes where the thing is relative to the player's character, never which way to go. No "guide pan" that moves a cue to the side to walk or dodge to, no dead zone that centres an off-centre thing.

A mapping that changes between modes forces the player to relearn it in the middle of play. If the game ships its own accessibility cues and the player uses them, align the mod's cues with the game's convention rather than contradict it. Document the mapping in `CUES.md`, in the help (15) and in the glossary.

**Glossary and practice**

- **Audio glossary** (a mod list on the navigation layer, 10.4): every cue by name, with its meaning, and Enter previews it at example positions (left, right, ahead, behind, above, below, near, far, as the game's mapping allows).
- **Practice**: a key or a mode that plays a cue at a chosen relative position, or uses the game's own practice or training mode, so the player learns the cues in the actual game soundscape.
- **Per-family enable and volume** in the mod's settings tab (16), with the glossary reachable from the same tab. Changing a family's setting plays a preview of its cue.
- A **preset** in the settings that turns on the recommended set in one step, and a short spoken introduction to it on first launch.
- **Listening sessions with the user** decide everything that is a matter of perception: which cue sounds are distinguishable over the game's own sound, how terse spoken directions should be, how much assistance feels right. Expect several rounds of tuning; that is why cues and thresholds live in data files. Record the outcome in `CUES.md`.

## Genre additions

The genre skills extend this topic. When the game fits a genre, read these too (the genre wins where it differs).

| Genre | Sections | Read |
|---|---|---|
| rpg | 15 Exploration | [exploration.md](../game-mod-rpg/references/exploration.md) |
| rpg | 18 Audio cues and speech timing | [audio-text-config.md](../game-mod-rpg/references/audio-text-config.md) |
| shooter | 10 Audio cues | [audio-cues.md](../game-mod-shooter/references/audio-cues.md) |
| shooter | 11 Navigation assistance | [navigation-assistance.md](../game-mod-shooter/references/navigation-assistance.md) |
| fighting | 14 Audio cues (introduction); 14.2 The engine: fight tuning; 14.3 Generated cues: fight tuning; 14.4 Cue families; 14.5 Attack-height cues: timing is information; 14.6 One mapping: fight specifics; 14.7 Practice and presets | [audio-cues.md](../game-mod-fighting/references/audio-cues.md) |
| fighting | 14.1 Precedent | [audio-precedent.md](../game-mod-fighting/references/audio-precedent.md) |
| racing | 14 Audio cues (introduction); 14.2 The engine; 14.3 Generated cues; 14.4 Cue families; 14.6 Timing is information; 14.7 One mapping for the whole mod; 14.8 Glossary and practice | [audio-cues.md](../game-mod-racing/references/audio-cues.md) |
| racing | 14.1 Precedent | [audio-precedent.md](../game-mod-racing/references/audio-precedent.md) |
| racing | 14.5 The Steering Guide | [steering-guide.md](../game-mod-racing/references/steering-guide.md) |

## Pitfalls (from base §18)

- Locking, allocating, logging or calling the game from the audio callback; blocking the game thread on audio.
- Unsmoothed cue parameters: clicks and zipper noise at frame rate.
- Front and back indistinguishable because only stereo pan encodes direction.
- Cues in the same frequency range as the game's loudest sounds, masked in exactly the moments they matter.
- Too many simultaneous repeating cues: noise instead of information; cues that keep repeating after arrival or after the mode changed.
- A cue mapping that changes meaning between modes.
