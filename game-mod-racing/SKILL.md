---
name: game-mod-racing
description: Genre skill for accessibility mods of racing games (sim, arcade, kart, rally, drift, motorcycles, open world): track model, telemetry, Steering Guide and track cues, co-driver and spotter, gamepad driving. Use with game-mod-core for racing or driving games.
---

# Racing games

> Load **game-mod-core** first. This skill adds what is specific to racing games; where it says something different from a base skill, this skill wins. Plain section numbers (section 14, 14.5) point into this skill (map below); "base §10.4" points into the base skills and "core rule N" to the rules (both mapped in game-mod-core). Read only the files the task needs.

This skill is for a **blind accessibility mod for a PC racing game**: circuit racing simulations and "sim-cade" racers, arcade racers, kart racers, rally and rally-raid, drift and drag, motorcycle racing, and open-world racing games. It is distilled from shipped screen reader mods and from the blind accessibility features of commercial racing games. Like the base skills, it contains **no game-specific facts** about the target: every track ID, car ID, spline format and telemetry field for the target game must be discovered by you, from the game itself.

The goal is not "the mod speaks some text". The goal is: **a blind player can choose a car and a track, set up the car, drive a clean lap, race the AI on every track in the game with the same information a sighted player has about the road ahead, their position on it, the cars around them and the state of the race, and finish the career or campaign to its end without sighted help.**

A racing game is two games stacked on top of each other:

| Layer | What the sighted player does | Technique |
|---|---|---|
| **Menus and meta modes** (garage, car dealer, career calendar, event setup, tuning, upgrades, liveries, settings, results) | Reads dense panels of numbers, grids of car thumbnails, calendars, sliders | Screen inventory, focus reading, navigation layer, review buffers (base §6, 10 and 11) |
| **The drive** | Watches the road 60 or more times a second: where the next corner is and how tight, where the car sits between the edges, how fast it is going compared to how fast the corner allows, where the other cars are, what the mirrors and the position board say | Track model, telemetry reading, audio cues, a spotter and a co-driver made of speech (this skill, sections 13 to 18) |

The drive is where this skill differs from all the others. A sighted driver reads the road one to three seconds ahead and corrects the car's line many times a second; at racing speed a car covers 30 to 90 meters every second. Speech is far too slow to steer by. The mod therefore has **three output channels**, and deciding which one carries each piece of information is the central design task:

| Channel | Carries | Speed |
|---|---|---|
| **The game's own audio and haptics** | Engine note and revs, tyre squeal (the grip limit), surface noise (kerbs, gravel, grass), wind, collisions, other cars' engines with their stereo position, the game's own spotter or co-driver if any; on a gamepad, the game's rumble and trigger rumble (kerbs, grass, wheelspin, lock-up, ABS, impacts) | Already there. Blind racing players read tyre squeal, engine pitch and rumble expertly. **Never mask or override it.** |
| **Audio cues** (section 14) | *Where the car is and what the road does next*: lateral position on the track, the next corner's direction and severity, when to brake, turn in, apex and accelerate, the track edge, cars alongside, the pit entry | Fast: tens of milliseconds, several at once, continuous |
| **Speech** (Prism, base §8) | *What the race is*: position and gaps, lap and sector times, flags and penalties, corner names, pit instructions, menus | Slow: on straights, at lap ends, on demand |

Rule of thumb: **if the driver must act on it within the next two seconds, it is a cue (or the game's own sound); if it has words in it, it is spoken on a straight or on request.** The one exception is the co-driver: a very short, fixed vocabulary of corner calls ("left 3", "hairpin right") spoken well ahead of the corner (section 15).

The most important cue of all is the **Steering Guide** (14.5): a continuous pan that tells the player, many times a second, which way and how much to steer. And the device the player steers with matters as much as the cue: many blind racers drive with a **gamepad**, not the keyboard, because the analog stick and triggers give far finer control (12.4).

**[managed]** and **[native]** are used as in game-mod-core; most racing games are [native]. Sections marked **[sim]**, **[arcade]**, **[kart]**, **[rally]** and **[open world]** apply to those kinds of racing game. Unmarked sections apply to everything.

## 0. Rules for racing games

core rules 1 to 26 all apply; the drive is real-time play, so its cues are on by default (core rule 22). These are added for racing games, numbered G1, G2, … so they never collide with the core rules' numbers.

- **G1. Offline first** (core rule 25). Until the offline game is done, the mod never acts in an online session: ranked or casual multiplayer, lobbies, leaderboard-submitting time trials, ghosts downloaded from other players, clubs and online championships. It detects one and goes completely inert (no hooks acting, no cues, no assists, no memory reads that feed a cue). Online support comes later, only as agreed with the user; anti-cheat is never touched (section 1). Local split-screen against another person is offline and supported, with assists disclosed (section 16.4).
- **G2. Traverse every screen and every mode of play** (core rule 2, extended to race states). Build a complete inventory of screens *and* race states (section 6) and drive each entry to "verified". Garage, dealer, career calendar, event setup, tuning, upgrades, livery and photo mode, replays, results and rewards, license tests and tutorials, profile and login prompts, credits and error dialogs all count; so do the grid, rolling starts, formation laps, the pit lane and pit stops, safety car and yellow flags, penalties, spins, crashes and resets, off-track excursions, the last lap, the finish and the cool-down lap.
- **G3. Read the simulation, not the picture** (core rule 6, for racing). Racing games run a physics simulation at a fixed rate (commonly 60 to several hundred ticks per second, verify it), usually decoupled from rendering. Read car state from the game's own vehicle and race objects, or from its **telemetry output** if it has one (2, 4.4), timed by the physics clock. Rendered positions are interpolated; HUD values are rounded and late.
- **G4. Zero added input latency.** The mod never sits between the player and the car's controls unless the player has turned on an assist that must (16.3): no per-frame work on the input thread, no suppression of driving keys, no remapping layer in the input path. Steering that reacts a frame late is a worse car for everyone. Measure it (section 21).
- **G5. Information parity, not automation.** The mod tells a blind player what a sighted player sees: the road ahead, the car's position on it, the braking point, the cars around. It does not steer, brake or accelerate for them. Anything that changes how the car is driven (mod steering assist, auto-braking beyond the game's own, speed limiters, auto-pit) is an **assist**: chosen with the user, disclosed in the README, and announced in local multiplayer (section 16). The game's own driving assists (braking line, ABS, traction control, stability control, automatic gears, steering assist, rewind) are the game's; make them reachable and explain them.
- **G6. Build on the game's own accessibility** (core rule 24). Some racing games ship blind accessibility features of their own: audio cues for track position, corners, braking and apex, menu narration, text-to-speech, spoken co-drivers (14.1). Never play a second, different track-position tone on top of the game's own.
- **G7. Never mask the game's audio or override its rumble.** The engine note (how fast, which gear, when to shift), tyre squeal (at the grip limit), kerb and gravel noise (off line), and other cars' engines (who is near and on which side) are the primary information channel for experienced blind racing players; on a gamepad, so is the game's vibration. Mod cues are short, sparse, in frequency bands the engine and tyres do not fill, and every family can be turned off. The mod never writes the controller's motors while the game drives them (12.4).
- **G8. Actions are explicit keys.** Status keys, the track reader, the standings board and the race log only read (core rule 7). Features that *act* (reset to track, restart the race, call the pit, rewind) are explicit keys that announce what they did, and use the game's own functions.
- **G9. Everything a sighted player learns by looking must be reachable** (core rule 8). In a racing game that is: position, gaps ahead and behind, lap and lap count, current, last and best lap, delta to best, sector times and their colors, speed, gear, revs and shift light, fuel, tyre wear and temperature, damage, flags, penalties and warnings, the minimap (track shape and where the other cars are), the braking line's colors, the tuning sliders, the car's stats bars, the leaderboard.
- **G10. If the keyboard or the gamepad cannot reach it, build the path** (core rule 9 and its navigation rules, for the gamepad as well as the keyboard). Racing game menus are usually controller-first (tier B, base §10.4): drive the game's own navigation system; build the missing parts.
- **G11. Use the running game as an instrument** (core rule 10), and above all **use free practice and time trial**: a car alone on a track, restartable in seconds, is the laboratory for every measurement in this skill.
- **G12. Write down what you learn** (core rule 12), with the racing specifics: `CLAUDE.md` also holds coordinate conventions and the game's default bindings; `STRUCTS.md` holds the car, race, session and opponent layouts; and `TRACKS.md` (where track data lives, spline formats, how the mod's track model is built, per-track notes and corner names) and `CUES.md` (every cue, its meaning, mapping and timing) are kept as well.
- **G13. Keep the plan and the progress on disk** (core rule 14). A racing `ROADMAP.md` has milestones such as: M0 foundation and speech, M1 menus, garage and event setup, M2 car state reading and the lap log, M3 track model on one track, M4 track position, corner and braking cues, M5 race speech and status keys, M6 opponents and the spotter, M7 every track, M8 career and meta modes, M9 full blindfold pass, M10 release. `STATUS.md` also records the game's patch and which save or profile is used.
- **G14. Drive the game yourself, all of it** (core rule 15): every track through at least a clean lap with the mod's cues, every event type, the career to its end. Then do it again **blindfolded**: only the game's bindings and the mod's keys in, only the speech log and cue log out (section 21).
- **G15. Server-side progression is not yours** (core rule 16). Credits, cars, unlocks and progression in modern racing games are often stored on a server or across the account. A local profile is test material like any save: unlock and progress freely when it can be restored or deleted later, and use debug helpers and memory writes wherever offline testing needs them. Never grant, spend or edit what is stored on a server or across the account, since no reset brings it back. The shipped mod never writes progression at all.
- **G16. The gamepad is a first-class device.** Many blind racers drive with a gamepad for its finer control: proportional steering on the stick, partial throttle and brake on the triggers, the game's rumble in their hands. Every mod function a player needs during a race (drive-time queries, mute) and in menus (navigation layer, review buffers, help, settings) is reachable from the gamepad on buttons the game leaves free, and every cue, the Steering Guide first, is tuned with the device the player actually drives with (12.4, 14.5).

## Section map

Every section of this genre skill, the file it is in, and the base skill it extends. When working on a feature, read the genre files that extend that feature's base skill.

| Section | Topic | File | Extends |
|---|---|---|---|
| 0 | Rules for racing games | this file | the core rules |
| 1 | What you may do on this machine | [recon-and-tools.md](references/recon-and-tools.md) | game-mod-core (base §1) |
| 2 | Reconnaissance | [recon-and-tools.md](references/recon-and-tools.md) | game-mod-reverse-engineering |
| 3 | Toolbox | [recon-and-tools.md](references/recon-and-tools.md) | game-mod-reverse-engineering |
| 4 | Static extraction | [static-and-dynamic.md](references/static-and-dynamic.md) | game-mod-reverse-engineering |
| 5 | Dynamic analysis | [static-and-dynamic.md](references/static-and-dynamic.md) | game-mod-reverse-engineering |
| 6 | Screen and race-state inventory | [menus-and-ui.md](references/menus-and-ui.md) | game-mod-core (base §6) |
| 7 | Mod architecture | [menus-and-ui.md](references/menus-and-ui.md) | game-mod-architecture |
| 8 | Speech | [menus-and-ui.md](references/menus-and-ui.md) | game-mod-speech |
| 9 | Hooking | [menus-and-ui.md](references/menus-and-ui.md) | game-mod-architecture |
| 10 | Reading focus and text | [menus-and-ui.md](references/menus-and-ui.md) | game-mod-ui-navigation |
| 11 | Review buffers | [menus-and-ui.md](references/menus-and-ui.md) | game-mod-review-buffers |
| 12 | Input | [input-and-gamepad.md](references/input-and-gamepad.md) | game-mod-input |
| 13 | Race foundations | [race-foundations.md](references/race-foundations.md) | game-mod-gameplay |
| 14 | Audio cues (introduction) | [audio-cues.md](references/audio-cues.md) | game-mod-audio-cues |
| 14.1 | Precedent | [audio-precedent.md](references/audio-precedent.md) | game-mod-audio-cues |
| 14.2 | The engine | [audio-cues.md](references/audio-cues.md) | game-mod-audio-cues |
| 14.3 | Generated cues | [audio-cues.md](references/audio-cues.md) | game-mod-audio-cues |
| 14.4 | Cue families | [audio-cues.md](references/audio-cues.md) | game-mod-audio-cues |
| 14.5 | The Steering Guide | [steering-guide.md](references/steering-guide.md) | game-mod-audio-cues |
| 14.6 | Timing is information | [audio-cues.md](references/audio-cues.md) | game-mod-audio-cues |
| 14.7 | One mapping for the whole mod | [audio-cues.md](references/audio-cues.md) | game-mod-audio-cues |
| 14.8 | Glossary and practice | [audio-cues.md](references/audio-cues.md) | game-mod-audio-cues |
| 14.9 | Speech in the race | [audio-cues.md](references/audio-cues.md) | game-mod-speech |
| 15 | Co-driver and spotter | [codriver-spotter.md](references/codriver-spotter.md) | game-mod-speech, game-mod-gameplay |
| 16 | Driving assists | [assists-modes-vehicles.md](references/assists-modes-vehicles.md) | game-mod-gameplay |
| 17 | Modes around the race | [assists-modes-vehicles.md](references/assists-modes-vehicles.md) | game-mod-gameplay |
| 18 | Motorcycles, trucks, and other vehicles | [assists-modes-vehicles.md](references/assists-modes-vehicles.md) | game-mod-gameplay |
| 19 | Configuration | [config-and-text.md](references/config-and-text.md) | game-mod-settings-help |
| 20 | Text pipeline, keywords, localization | [config-and-text.md](references/config-and-text.md) | game-mod-localization |
| 21 | Playtesting | [playtesting.md](references/playtesting.md) | game-mod-playtesting |
| 22 | Pitfalls checklist | [pitfalls-and-done.md](references/pitfalls-and-done.md) | game-mod-core (base §18, §19) |
| 23 | Definition of done | [pitfalls-and-done.md](references/pitfalls-and-done.md) | game-mod-core (base §18, §19) |

Before calling a milestone done, check [references/pitfalls-and-done.md](references/pitfalls-and-done.md) (this genre's pitfalls and definition of done) together with the base skills' pitfalls (game-mod-core, references/definition-of-done.md).
