# Fighting games and boxing/MMA sims: permissions, reconnaissance, toolbox, extraction, dynamic analysis, frame log

Part of **game-mod-fighting**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 1. What you may do on this machine (additions to base §1)

The mod is offline accessibility work (genre rule G1). base §1 applies, with these limits and additions.

**Allowed without asking each time**, within these limits:

- Attach debuggers, read the game's process memory, inject DLLs and scripts (Frida, your own) **in offline modes**, after section 2's anti-cheat question is answered.
- Write the game's memory for tests in offline modes (dummy health, meter and position in training mode; rare states elsewhere), as long as nothing it changes is stored on a server (genre rule G16).

**Ask first**, in addition:

- Installing a driver, virtual gamepad drivers included.
- Anything at all if the game ships an **anti-cheat** that is active in offline modes too (a service, a driver, a protected process). Stop, tell the user what you found, and decide together; many such games have an official offline launch path or setting.
- Running the game with network access if it syncs progression to a server at startup: find out what it sends before injecting anything, and prefer the game's own offline mode if it has one.

**Not allowed**, in addition:

- Touching anti-cheat, online modes, matchmaking, lobbies, replays of other players, or leaderboards. Never launch an online mode yourself, not even to "check the menu": announce online menus as inert from their screen inventory entry and code (section 6).
- Granting, spending or editing currency, unlocks, items or progression stored on a server or across the account (genre rule G16). Debug helpers (infinite health, meter, frame freeze) exist only in the debug build and never act online.

## 2. Reconnaissance (additions to base §2)

Add these questions to base §2's; record every answer in `CLAUDE.md`.

| Question | How to find out |
|---|---|
| **Anti-cheat and online** | Anti-cheat DLLs, services or drivers in the install and in the launcher; whether they load in offline modes; whether the exe refuses to start or reports tampering when a DLL is injected. How the game separates online from offline (a mode enum, a session object, a network manager state). Whether the game can start fully offline. **Answer before injecting anything** (section 1). |
| **The game's own accessibility** | Every accessibility option in its menus, and the patch notes, developer blogs and community reports about them: menu narration, text-to-speech, audio cues for spacing, attack height, projectiles, walls, jumps; audio description; subtitles; simplified controls. Also check the audio mix presets, the per-category volume sliders and any map-mode navigation sounds. Record exactly what each covers and, by playing, what it misses (14.1). This decides the scope of the mod (genre rule G6). |
| Exact build | Fighting games patch often for balance: record the patch number; the mod checks at startup (base §9.2). |
| **Simulation model** | Fixed tick rate? Decoupled from render rate (the game keeps 60 ticks per second at any frame rate)? Is the simulation single-threaded and where is its tick? Does the game use **rollback netcode**, and does the rollback machinery (state save/restore, resimulation) also run offline? Answered in 4.3 and 5.3; start with strings and imports. |
| Dimensionality | 2D plane (positions on one horizontal axis plus height), 2.5D (3D rendering, 2D gameplay), 3D with free sidestep (a lateral axis that matters), or a boxing/MMA ring (full 3D footwork, ropes, corners). Decides the spatial model (13.3). |
| Rules data | Where move data lives: data tables (Unreal DataTables, ScriptableObjects, JSON, binary per-character files) or code. What a move record holds: startup, active and recovery frames, damage, **attack property** (high, mid, low, overhead, throw, unblockable), hit and block advantage, hitbox extents, cancel rules, meter gain and cost. |
| Command list | Where the move list's text and input notation come from: localized names, descriptions, and a notation string or glyph sequence per move. Whether it is per variation, per stance, per assist/partner. |
| Training mode features | Frame data display, hitbox display, input display/history, dummy settings (stance, block, recovery, reversal), recording and playback, position reset, frame advance, game speed. Each one is both something to make accessible and a free instrument for you. |
| UI framework and navigation tier | UMG, Scaleform/Gameface, uGUI, custom. **Tier B** is typical: the game has controller-style focus navigation that the keyboard partly drives. Decide per screen. |
| Input paths | How keyboard bindings are stored (config file in the user profile, a settings save). Whether the keyboard is a first-class fight device (rebindable directions and buttons) and how the game resolves opposite directions pressed together (SOCD). Fight input and menu input are often separate paths. |
| Local versus | How two local players are assigned (controller/keyboard to P1/P2); whether keyboard can be P2. The blind player can be either side. |
| Meta modes | Story, arcade, towers/ladders, board-game or map-based modes, exploration hubs, shops, customization, daily challenges. Which require a server connection even though you play the CPU (decide with the user whether the mod is active in those; default inert, genre rule G1). |
| Saves and profile | Local profile path and format, cloud sync, what is stored server-side. |
| Community knowledge | Frame data sites, hitbox viewers, training-mode mods, memory tables and "cheat tables" with fighter struct layouts, Unreal SDK dumps, speedrun or TAS tooling. All leads to verify (genre rule G13). |

## 3. Toolbox (additions to base §3)

For an Unreal fighter, base §3's SDK dumper (fighter classes, move data assets, the HUD widgets) and pak/IoStore extractor apply. Latency is measured with the frame log (5.3), the cue log with timestamps and base §3's loopback capture (section 21.6).

## 4. Static extraction (additions to base §4)

### 4.1 Code

- [native] base §4.3, and: search strings for move names, state names ("Hitstun", "Blockstun", "Knockdown", "Crouch", "Jump", "Wakeup", "Throw", "Guard", "Counter"), round flow ("RoundStart", "KO", "TimeOver", "Perfect"), and training labels ("Frame Advantage", "Startup", "Hitbox"): they lead to the enums and the functions that use them.
- [Unreal] Dump the SDK: fighter pawn and component classes, the move/attack data asset classes, the round/match manager, the HUD widgets and their bound properties.

### 4.2 Data

Extract and convert to text (base §4.4), in particular:

- **String tables** for every shipped language: move names and descriptions, character names and bios, tutorial and trial text, menu labels, tips on loading screens.
- **Move data**: per character (and per variation, stance, partner or assist), every move's ID, name, input, attack property, frame data, damage, meter, cancel rules and hitbox extents. Build `tools/moves_export.py` that writes one JSON per character. This is the backbone of range cues (13.4), move lists (15) and attack cues (14.5).
- **Command-list notation**: how the game encodes inputs in the move list (glyph tags, icon IDs, a notation string) and its legend. Map every glyph to words in `MOVES.md`.
- **Character and stage rosters**: display names, variations, stage names, **stage widths and wall positions** if stored as data, stage transitions and interactables.
- **Trials, tutorials and challenges**: step lists and their text.
- **Game audio banks' event names** (not the sounds): the names of the game's own accessibility cue events, if any, show what it cues and when.

### 4.3 Build a map of the game

Locate and document in `CLAUDE.md` and `STRUCTS.md`, in addition to base §4.5:

- The **simulation tick**: the function that advances one fight frame, the **frame counter**, and whether hitstop, superfreeze and slowdown freeze that counter or only the fighters.
- The **fight manager**: round phase (intro, fight, KO, round end, match end, finisher window, cinematic), round number, rounds won per side, timer, winner and win method.
- The **fighter object**, per side: position (x, height, and z for 3D), velocity, **facing**, side, health and recoverable/grey health, every meter (super, assist/partner, guard, stamina, character-specific resources), current **state** (standing, crouching, airborne, jumping and jump direction, dashing, hitstun, blockstun, knockdown, wake-up, dizzy/stunned, throw, armor, invulnerable, cinematic), current **move ID** and **move frame**, active hitboxes, combo counter and combo damage, character ID and variation/stance.
- The **projectile list**: owner, position, velocity, height class, hits remaining.
- **Stage bounds**: left and right wall positions (or the ring's ropes/corners, the arena's walls and ring-out edges), stage transitions, interactables.
- **Hit resolution**: the function that decides hit, block, counter-hit, parry, armor or whiff and applies damage. Hooking it gives exact events with attacker, defender, move and result.
- **Input**: the per-frame input read for each side, the input buffer/history (the source of training mode's input display), and the motion interpreter ("this sequence became a special move").
- The **camera** (for 2.5D and 3D: which side of the screen each fighter is on; the game pans its own sounds by this).
- **Training mode settings** and dummy state; recording and playback state.
- **Menus**: where the move list and character select data come from.
- **Online state**: the object or flag that says "this match is online".

## 5. Dynamic analysis (additions to base §5)

### 5.1 Running the game

base §5.1 applies: launch the game's own exe, not through Steam, and fall back to Steam only with the user. In addition:

- **Offline first**: confirm the game is offline (or in its offline mode) before injecting; record how you confirmed it.
- **Drive input** with `SendInput` scancodes at realistic hold times; motions need correct timing between steps, so script them frame by frame from the frame log's clock, not with sleeps.

### 5.2 Training mode is the laboratory

- **Freeze and step**: pause and frame advance let you read memory at a known frame.
- **Controlled changes**: walk forward one step and see which float changed (position); jump (height, airborne flag); crouch; let the dummy hit you (health, recoverable health); build meter; switch sides (facing, side). Set the dummy to block high, block low, stand, crouch, jump, and record a sequence.
- **Known values**: the training HUD's frame data display and damage readouts are ground truth for your struct reading. When your reader and the game's display disagree, your reader is wrong.
- **Move IDs**: perform each move and watch the move ID and move frame fields; match against the extracted move data (4.2).

### 5.3 The frame log

Build this in the first week. It is the single most useful instrument in a fighting game mod.

- A recorder that, once per simulation frame, writes a CSV row: frame counter, round phase, timer, and per fighter: position, velocity, facing, health, meters, state, move ID, move frame, hitbox active, combo count; plus projectiles and walls.
- First version: an external Python reader polling memory fast enough to catch every frame (verify no frames are missed by checking the frame counter increments by one). Final version: the mod's own sim-tick hook writes it (debug build only).
- Pair it with a screenshot per N frames and with the mod's cue log and speech log, all keyed by frame number.
- Everything later (range calibration, event derivation, cue timing, scenario checks) is checked against the frame log.

### 5.4 Debuggers and RAM

Write breakpoints (base §5.2) on health catch the hit resolution function; on position, the movement integrator; on the move ID, the move starter.
