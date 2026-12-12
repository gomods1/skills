---
name: game-mod-fighting
description: Genre skill for accessibility mods of fighting games and boxing/MMA sims: frame-accurate state, range, height and spacing cues, move lists, training mode, zero added latency. Use with game-mod-core when the game is a fighting or combat sports game.
---

# Fighting games and boxing/MMA sims

> Load **game-mod-core** first. This skill adds what is specific to fighting games and boxing/mma sims; where it says something different from a base skill, this skill wins. Plain section numbers (section 14, 14.5) point into this skill (map below); "base §10.4" points into the base skills and "core rule N" to the rules (both mapped in game-mod-core). Read only the files the task needs.

This file covers **blind accessibility mods for PC fighting games**: one-on-one versus fighters in 2D, 2.5D or 3D (traditional and anime fighters, tag and assist fighters, weapon fighters, arena fighters), and **boxing and MMA simulations**. It is distilled from shipped screen reader mods and from the blind accessibility features of commercial fighting games, but it deliberately contains **no game-specific facts** about the target: every move ID, frame value and notation glyph for the target game must be discovered by you, from the game itself.

The goal is not "the mod speaks some text". The goal is: **a blind player can pick any character, learn their moves, practice in training mode, fight the CPU and a local human with the same information a sighted player has about spacing, height, attacks and resources, and finish every offline mode to its end (story to the credits, every tower or ladder, every trial) without sighted help.**

A fighting game is two games stacked on top of each other:

| Layer | What the sighted player does | Technique |
|---|---|---|
| **Menus and meta modes** (character select, move list, training settings, customization, towers, story, shops, unlocks) | Reads grids, portraits, icons and dense panels | Screen inventory, focus reading, navigation layer, review buffers (base skills) |
| **The fight** | Watches two bodies on a stage 60 times a second: the gap between them, who is in the air, which attack is coming and whether it hits high or low, where the wall is, how full each bar is | Frame-accurate state reading, audio cues, very little speech (this skill, sections 13 to 17) |

The fight is where this skill differs from all the others. It is the most time-critical situation any accessibility mod faces: a sighted player reacts to a jump or an overhead in about a quarter of a second, and many attacks hit faster than any human can react at all. Speech is far too slow for it. The mod therefore has **three output channels**, and deciding which one carries each piece of information is the central design task:

| Channel | Carries | Speed |
|---|---|---|
| **The game's own audio** | Hits, blocks, whiffs, footsteps, voice lines, character-specific move sounds, stereo position of the fighters | Already there. Blind fighting game players read it expertly. **Never mask it.** |
| **Audio cues** (section 14) | *Where* and *what is coming*: spacing and range, opponent airborne, side switch, attack height, projectiles, wall and corner, meter ready | Fast: one frame to a few frames, several at once |
| **Speech** (Prism, base §8) | *What happened* and *what is available*: round results, combo summaries, meters between exchanges, move names, menus, move lists | Slow: between exchanges, between rounds, on demand |

Rule of thumb: **if it matters within the next second of the fight, it is a cue (or the game's own sound); if it has words in it, it is spoken between exchanges or on request.**

**[managed]** and **[native]** are used as in game-mod-core. Sections marked **[boxing]** and **[3D]** apply to ring-based sims and to fighters with free sidestepping. Unmarked sections apply to everything.

## 0. Rules for fighting games

core rules 1 to 25 apply; the fight is real-time play, so its cues are on by default (core rule 22). These genre rules add to them.

**G1. Offline first** (core rule 25). Until the offline game is done, the mod never acts in an online session: ranked, casual, lobbies, online towers, replays downloaded from others, spectating. It detects one and goes completely inert (no hooks acting, no cues, no memory reads that feed a cue). Online support comes later, only as agreed with the user; anti-cheat is never touched (section 1). Local versus (two players at one PC) is offline and fully supported.

**G2. Traverse every screen and every mode of play** (core rule 2). Build a complete inventory of screens *and* fight states (section 6) and drive each entry to "verified". Character select, stage select, pause menu, move list, training settings, trials, tutorials, towers, story chapters, cutscenes and quick-time events, finisher windows, results and rewards, customization, shops, unlock screens and profile and login prompts all count; so do neutral, jump-in, knockdown, wake-up, cinematic supers, corner pressure and time-out.

**G3. Read the simulation, not the picture.** Fighting games run a fixed-rate simulation (commonly 60 ticks per second, verify it) that is often decoupled from rendering. Read state once per **simulation frame**, from the game's own fighter and projectile objects, and time everything in sim frames. Rendered positions, animation poses and UI bars are one or more frames late, interpolated, or skipped during slowdown.

**G4. Zero added input latency.** The mod never sits between the player and the game's fight input: no per-frame work on the input thread, no suppression of fight keys, no key remapping layer in the input path. A mod that adds one frame of input lag has made the game worse for everyone who uses it. Measure it (section 21).

**G5. Information parity, not automation** (core rule 22). The mod tells a blind player what a sighted player sees: the gap, the jump, the attack's height, the wall, the bars. It does not block, punish or combo for them. Anything that changes how the game plays (auto-block, slow motion, reduced CPU difficulty beyond the game's own settings) is an **assist**: off by default, explicitly chosen, disclosed in the README and, in local versus, announced to both players (section 19).

**G6. Build on the game's own accessibility** (core rule 24). Some fighting games ship blind accessibility features of their own: menu narration, spacing and attack cues, text-to-speech (14.1). Never play a second, different spacing cue on top of the game's own.

**G7. Never mask the game's audio.** Hit, block and whiff sounds, footsteps, jump grunts and move-specific sounds are the primary information channel for experienced blind players. Mod cues are short, sparse, in frequency bands the game's sounds do not fill, and every family can be turned off.

**G8. Review features never change game state** (core rule 7). Status keys, the move list reader, the stage review and the fight log only read. Training-mode helpers that *act* (reset positions, record the dummy) are explicit keys that announce what they did.

**G9. Everything a sighted player learns by looking must be reachable** (core rule 8). In a fighting game that includes health, recoverable health, every meter and its segments, round wins, timer, combo counter and damage, status icons on the portrait, the character's stance or install, the stage position, the command list's glyphs, frame data in training, the colors on the character select grid.

**G10. Use the running game as an instrument** (core rule 10), and above all **use training mode**: it has frame stepping, position resets, dummy recording and often frame data and hitbox displays. It answers in a minute what theorizing cannot in an hour.

**G11. Prefer scriptable, text-producing tools** (core rule 11). Here that includes a Python memory reader that writes a per-frame CSV of both fighters' state (the **frame log**, 5.3): rerunnable, diffable and committed to `tools/`.

**G12. Write down what you learn** (core rule 12). In a fighting game `CLAUDE.md` also holds coordinate conventions and the game's default bindings, `STRUCTS.md` the fighter, projectile, round and meter layouts, and `SCREENS.md` screens and fight states. Two more files: `MOVES.md` (where move data lives, attack property enums, how the command-list notation maps to words) and `CUES.md` (every cue, its meaning, mapping and timing).

**G13. Do not invent game facts** (core rule 13). The frame log, a debugger and training mode's own displays count as observation. Community frame data sites and wikis are leads, not facts, until checked against this build: balance patches change frame data constantly.

**G14. Keep the plan and the progress on disk** (core rule 14). `ROADMAP.md` milestones for a fighting game, for example: M0 foundation and speech, M1 menus and character select, M2 fight state reading and the frame log, M3 fight speech and status keys, M4 spacing and range cues, M5 attack, air, projectile and wall cues, M6 move lists and training mode, M7 story and meta modes, M8 full blindfold pass, M9 release.

**G15. Play the game yourself, all of it** (core rule 15). Drive the running game (section 21): every character through character select, move list and at least one full ladder or tower; the story to the credits; every trial and tutorial; every training option. Then do it again **blindfolded**: only the game's bindings and the mod's keys in, only the speech log and cue log out.

**G16. Server-side progression is not yours** (core rule 16). Unlocks, currencies and progression in modern fighting games are often stored on a server or across the account. A local profile is test material like any save: unlock and progress freely when it can be restored or deleted later, and use debug helpers and memory writes wherever offline testing needs them. Never grant, spend or edit what is stored on a server or across the account, since no reset brings it back. The shipped mod never writes progression at all.

**G17. No obscure keys** (core rule 17). In a fighting game the things the player can focus include a character on the select grid and its archetype, difficulty and key moves; a move in the move list and its frame data; a piece of gear and its stats; a training option and what it does. Their information goes into the review buffers, never on a dedicated hotkey ("read frame data", "read gear stats", "read bio"). Dedicated keys are reserved for **fight HUD information**, the standing state a sighted player reads off the screen during a fight without focusing anything (health, meters, round wins, timer, range, stage position), and for actions.

## Section map

Every section of this genre skill, the file it is in, and the base skill it extends. When working on a feature, read the genre files that extend that feature's base skill.

| Section | Topic | File | Extends |
|---|---|---|---|
| 0 | Rules for fighting games | this file | the core rules |
| 1 | What you may do on this machine | [recon-and-re.md](references/recon-and-re.md) | game-mod-core (base §1) |
| 2 | Reconnaissance | [recon-and-re.md](references/recon-and-re.md) | game-mod-reverse-engineering |
| 3 | Toolbox | [recon-and-re.md](references/recon-and-re.md) | game-mod-reverse-engineering |
| 4 | Static extraction | [recon-and-re.md](references/recon-and-re.md) | game-mod-reverse-engineering |
| 5 | Dynamic analysis | [recon-and-re.md](references/recon-and-re.md) | game-mod-reverse-engineering |
| 6 | Screen and fight-state inventory | [menus-and-ui.md](references/menus-and-ui.md) | game-mod-core (base §6) |
| 7 | Mod architecture | [menus-and-ui.md](references/menus-and-ui.md) | game-mod-architecture |
| 8 | Speech | [menus-and-ui.md](references/menus-and-ui.md) | game-mod-speech |
| 9 | Hooking | [menus-and-ui.md](references/menus-and-ui.md) | game-mod-architecture |
| 10 | Reading focus and text | [menus-and-ui.md](references/menus-and-ui.md) | game-mod-ui-navigation |
| 11 | Concise focus and review buffers | [menus-and-ui.md](references/menus-and-ui.md) | game-mod-review-buffers |
| 12 | Input | [input.md](references/input.md) | game-mod-input |
| 12.4 | Mod settings | [input.md](references/input.md) | game-mod-settings-help |
| 13 | Fight foundations | [fight-foundations.md](references/fight-foundations.md) | game-mod-gameplay |
| 14 | Audio cues (introduction) | [audio-cues.md](references/audio-cues.md) | game-mod-audio-cues |
| 14.1 | Precedent | [audio-precedent.md](references/audio-precedent.md) | game-mod-audio-cues |
| 14.2 | The engine: fight tuning | [audio-cues.md](references/audio-cues.md) | game-mod-audio-cues |
| 14.3 | Generated cues: fight tuning | [audio-cues.md](references/audio-cues.md) | game-mod-audio-cues |
| 14.4 | Cue families | [audio-cues.md](references/audio-cues.md) | game-mod-audio-cues |
| 14.5 | Attack-height cues: timing is information | [audio-cues.md](references/audio-cues.md) | game-mod-audio-cues |
| 14.6 | One mapping: fight specifics | [audio-cues.md](references/audio-cues.md) | game-mod-audio-cues |
| 14.7 | Practice and presets | [audio-cues.md](references/audio-cues.md) | game-mod-audio-cues |
| 14.8 | Speech in the fight | [audio-cues.md](references/audio-cues.md) | game-mod-speech |
| 14.9 | Cinematic narration (guidance) | [audio-cues.md](references/audio-cues.md) | game-mod-narration |
| 15 | Moves, notation and learning | [moves-and-training.md](references/moves-and-training.md) | game-mod-gameplay |
| 16 | Training mode | [moves-and-training.md](references/moves-and-training.md) | game-mod-gameplay |
| 17 | Modes around the fight | [modes-and-assists.md](references/modes-and-assists.md) | game-mod-gameplay |
| 18 | Boxing and MMA sims [boxing] | [modes-and-assists.md](references/modes-and-assists.md) | game-mod-gameplay |
| 19 | Assists | [modes-and-assists.md](references/modes-and-assists.md) | game-mod-gameplay |
| 20 | Text pipeline, keywords, localization | [text-localization.md](references/text-localization.md) | game-mod-localization |
| 21 | Playtesting | [playtesting.md](references/playtesting.md) | game-mod-playtesting |
| 22 | Pitfalls checklist | [pitfalls-and-done.md](references/pitfalls-and-done.md) | game-mod-core (base §18, §19) |
| 23 | Definition of done | [pitfalls-and-done.md](references/pitfalls-and-done.md) | game-mod-core (base §18, §19) |

Before calling a milestone done, check [references/pitfalls-and-done.md](references/pitfalls-and-done.md) (this genre's pitfalls and definition of done) together with the base skills' pitfalls (game-mod-core, references/definition-of-done.md).
