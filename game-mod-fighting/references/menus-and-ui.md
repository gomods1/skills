# Fighting games and boxing/MMA sims: screens and fight states, architecture, speech, hooking, focus, buffers

Part of **game-mod-fighting**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 6. Screen and fight-state inventory (additions to base §6)

Fighting game prompts (questions, not the inventory): title and "press any button", profile and login prompts, EULA and first-run settings (including the game's own accessibility setup), main menu, **character select** (grid, variations/loadouts, partner/assist choice, costume/palette, random, P1/P2 cursors, "ready", timers), stage select, versus/loading screen, the **fight HUD**, pause menu, **move list** (per variation/stance/partner, with details and demo video), **training mode** (every settings page, dummy recording, display toggles, position reset), **trials/combo challenges**, **tutorials** (each lesson, its prompts and its demonstrations), arcade/ladder/tower selection and progress, **story** (chapter select, cutscenes, fight intros, quick-time events, character switches), finisher windows and their results, results and rewards, rematch/character reselect, meta modes (board or map-based modes, exploration hubs, shops, loot, unlock trees, daily challenges), **customization** (gear, cosmetics, intros, victory poses, palettes, gear stats and abilities), profile and statistics, gallery/extras, options (every tab, including controls and key rebinding and the game's accessibility options), credits, confirmations, errors, disconnect prompts, online menus (inert).

**Fight states** are rows in a second table: pre-round intro, round start ("fight"), neutral at each range, player attacking, player blocking, opponent airborne, crossup, knockdown and wake-up (both sides), hitstun and combo (both sides), throw and throw escape, projectile exchange, cinematic super or special cinematic (both sides), corner (both sides), dizzy/stunned, armor and parry exchanges, clash/tie mechanics, round end (KO, time-out, double KO, draw), finisher window, match end, paused, training paused, training frame advance, dummy playback. Each: what a sighted player perceives, which cues and speech exist, help context, status.

## 7. Mod architecture (additions to base §7)

base §7's layout, with these fighting folders:

```
<Game>Accessibility/
├── Sim/           # Per-sim-frame snapshot, event deriver, live guard, online guard
├── Fight/         # Round tracker, spacing and range model, threat reader, meters, fight narrator
├── Moves/         # Move data, notation to words, move list reader, "last move" analyzer
├── Training/      # Training settings readers, dummy helpers, drills, trial tracker
└── Meta/          # Story, towers, board/map modes, shops, customization
```

`Core/` also holds the speech scheduler, `Help/` the fight-state tracker, and `tools/` the move exporter, the frame-log recorder and the playtest harness.

Startup order: base §7's, with the move data load right after the keyword glossary.

**Threads** (base §7's snapshot worker): the sim-tick hook copies the fighter and projectile state into an immutable `FrameSnapshot` and returns; derivation, cue parameters and speech run on the mod's own thread from the snapshot queue; the audio callback owns voices. Never run text building, logging or allocations inside the sim tick.

## 8. Speech (additions to base §8)

The `ScreenReaderOutput` wrapper is base §8.1's, with two additions:

- Log every spoken line verbatim with the sim frame number behind a debug switch.
- **Fight speech scheduler** in front of the wrapper (14.8). Menus bypass it.

**The game's own narration** (base §8.1): fighting games that narrate their menus usually do it without speech-rate control, a top complaint of blind reviewers (14.1). Offer "mod everywhere, game narration off" in the mod's settings (12.4).

## 9. Hooking (additions to base §9)

- **The sim-tick hook is sacred**: copy the snapshot and return. Measure its cost (target: a few microseconds).
- Know whether a hook fires on the **request** or on the **resolution**: a move starting vs its hitbox becoming active; a hit being checked vs damage applied; a super being activated vs its cinematic ending.

## 10. Reading focus and text (additions to base §10)

### 10.1 Focus polling

**Two cursors**: character select, stage select and local versus menus often have one cursor per player; read the one belonging to the blind player's side, and announce the other player's choices as events.

### 10.2 The extraction chain

The domain readers of `GetTextForElement(element)`, most specific first: special cases; characters (select grid, profile, story); moves (move list, trials, tutorial steps); settings controls with value and state; gear and cosmetics with stats and lock state; list entries (towers, chapters, rewards); generic label with context; cleaned internal name.

### 10.3 Traps

In addition to base §10.3: the grid cell holds only a portrait image (the name lives in a data object or a hidden label); lock state and "new" markers are icons; the move list's input column is images, not text (section 15.2).

### 10.4 Navigation layer (tier B and C)

base §10.4 applies; in fighting game menus, additionally:

- Character select opens as "Character select, player 1. Scorpion, variation 1", not as the whole roster (core rule 20).
- **Grids become lists**: character select is a grid a sighted player scans by portrait. The arrows walk the roster in the game's own order (its data list, never the portraits' positions), the game's cursor follows the focus so a sighted helper sees the same thing, and every move announces name, variation and lock state; letters jump through the roster (base §10.4's first-letter jump), and there is a list view of all characters (Enter selects through the game's own selection call).
- **Random select** is a named entry.
- **Timers on menus**: character select and results screens often have countdowns. Announce the remaining time at intervals, and find the setting that disables them (offline modes often have one).

## 11. Concise focus and review buffers (additions to base §11)

### 11.1 FocusReadout

| Object | Summary | Details (buffer) |
|---|---|---|
| Character (select) | name, variation/loadout, locked or new | style/archetype as the game describes it, difficulty rating if shown, key moves, bio last |
| Move (move list) | name, input in words | attack property (high/mid/low/overhead/throw), damage, startup, block advantage, meter cost, cancel/follow-up rules, description, how to use it (the game's tips) |
| Trial step | step number of total, move name, input | exact notes from the trial (link, cancel, timing), whether completed |
| Gear/cosmetic | name, slot, equipped or locked | stats or ability changes, unlock requirement, rarity |
| Training setting | name, value | options list, what it does |
| Tower/chapter entry | name, progress, difficulty | opponents, modifiers, rewards |

Read *current* values from runtime objects (frame data changes with patches; your extracted data is a fallback).

A character on the select grid says its name on focus; Ctrl+Up reads its archetype, the next Ctrl+Up its difficulty. A move says name and input; Ctrl+Up reads its attack property, then damage, then startup (base §11.1, genre rule G17).

### 11.2 Buffers

**The buffer keys must not collide with fight bindings** (12.1); in the fight, buffers are for between rounds and pauses, while in menus (character select, move list, customization), where no fight input is live, Ctrl+arrows are the default (still checked against the game's menu bindings).

Fighting buffer set:

- Focus-fed: **UI**, **Character**, **Move**.
- Event-fed: **Events**, **Fight log** (every hit, block, whiff, counter-hit, punish, throw, tech, knockdown, meter spend, with move names and damage, per round), **Round summaries**, **Story** (cutscene subtitles, chapter text).
- Refresher-driven: **Status** (both fighters' health, meters, rounds, timer), **Move list** (current character, current variation/stance), **Last move** (training, 15.4).

Keep the Fight log until the match ends (then archive the last match).
