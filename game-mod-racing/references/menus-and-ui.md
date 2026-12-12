# Racing games: screens and race states, architecture, speech, hooking, focus, buffers

Part of **game-mod-racing**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 6. Screen and race-state inventory (additions to base §6)

Racing game prompts (questions, not the inventory): title and "press any button", profile and login prompts, EULA and first-run settings (including the game's own accessibility setup and difficulty/assist presets), main menu, **car select** (manufacturer grids, class filters, owned/not owned, performance index, stats bars), **car dealer and garage**, **upgrades** (parts with before/after stats), **tuning** (every slider with its unit and the game's help text), liveries and paint (usually cosmetic), **event setup** (track and layout, laps, opponents, difficulty, weather, time, assists, grid position, rules), **career** (calendar, championships, standings, rewards, level-ups), license tests and tutorials, time trial and ghosts (offline only), loading screens with track info, the **race HUD**, pause menu (restart, retire, settings, assists), **pit menu** (fuel, tyres, repairs, strategy), results (finishing order, times, penalties, rewards, experience), replays and photo mode, rally stage select and service park, open-world map and events, options (every tab, including controls, wheel setup and the game's accessibility options), credits, confirmations, errors, disconnect prompts, online menus (inert).

**Race states** are rows in a second table: loading into the track, pre-race intro, grid, countdown, standing start, rolling start and formation lap, green flag racing on a straight, approaching and taking each class of corner, braking zone, side by side with a car on each side, being lapped and lapping, off track (each surface), spin, crash and car reset, wrong way, track-limit warning and penalty, yellow flag, safety car and restart, pit entry, pit lane speed limit, pit stop, pit exit, last lap, finish, cool-down lap, disqualification and retirement, paused, rewind, replay, split-screen. Each: what a sighted player perceives, which cues and speech exist, help context, status.

## 7. Mod architecture (additions to base §7)

Racing adds these folders to base §7's layout. `Core/` also holds the speech scheduler, `Game/` also knows the telemetry formats, `Help/` also tracks race states, `Utilities/` also handles units, and `tools/` also holds the exporters, the telemetry listener, the lap-log recorder, the track builder and the playtest harness.

```
<Game>Accessibility/
├── Sim/           # Per-tick snapshot, event deriver, live guard, online guard, rewind detector
├── Track/         # Track model: reference line, edges, curvature, corners, braking points, pit lane, corner names
├── Race/          # Session tracker, standings and gaps, flags and penalties, race narrator
├── Driving/       # Track position, corner, braking and apex logic; opponents and spotter; co-driver
├── Assists/       # Mod-side assists (off unless chosen), disclosure
└── Meta/          # Career, garage, dealer, tuning, upgrades, open-world map
```

Startup order: base §7's, with the car and track data load right after the keyword glossary, and the telemetry listener (if used) next to the hooks. The track model for the current track is loaded (or built and cached, 13.4) when a session loads.

**Threads**: the physics-tick hook (or telemetry receive thread) copies car, opponent and session state into an immutable `TickSnapshot` and returns; derivation, cue parameters and speech run on the mod's own thread from the snapshot queue; the audio callback owns voices. Never run text building, logging, track queries or allocations inside the physics tick.

## 8. Speech (additions to base §8)

- Log every spoken line with the physics tick (base §8.1).
- **Race speech scheduler** in front of the wrapper (14.9, base §13.8). Menus bypass it.

**The game's own narration and voices** (base §8.1): in the drive, the game's own spotter, co-driver or race engineer voice and the mod's speech compete for the same ears: if the game's voice covers a call, the mod does not repeat it (15.5).

## 9. Hooking (additions to base §9)

- Every hook is fault-isolated (base §9): an exception escaping into the physics tick crashes the race.
- **The physics-tick hook is sacred**: copy the snapshot and return. Measure its cost (target: a few microseconds). Where telemetry exists, prefer it and hook nothing in the tick at all.
- Know whether a hook fires on the **request** or on the **resolution**: a penalty being evaluated vs issued; a lap crossing detected vs the lap time committed; a pit request vs the car entering the pit.

## 10. Reading focus and text (additions to base §10)

### 10.1 Focus polling

Split-screen setup and car select can have one cursor per player; read the one belonging to the blind player.

### 10.2 The extraction chain

The racing domain readers, most specific first: special cases; cars (select grids, dealer, garage, results); tracks and events (calendar, event setup, rally stages); tuning and upgrade controls with value, unit and delta; settings controls with value and state; list entries (championships, standings, rewards); generic label with context; cleaned internal name.

### 10.3 Traps

Beside base §10.3's: the car grid cell holds only a thumbnail (the name lives in a data object or a hidden label); stats are **bars**, not numbers (read the value behind the bar, and the "after upgrade" ghost bar as a delta); lock, owned and "new" markers are icons; units are converted at display; tuning sliders show a value and a unit that depends on the player's unit settings; state is part of the text ("owned", "locked: reach level 12", "equipped", "3 of 24").

### 10.4 Navigation layer (tier B and C)

base §10.4 applies in full. Racing additions:

- An event setup opens as "Event setup. Laps, 5", not as every setting on every tab (core rule 20).
- **Car grids become lists with filters**: manufacturer, class, owned, and a search-by-letter key; each car announces name, class and performance index; Enter selects through the game's own selection call.
- **Stats compare**: on a car or upgrade focus, the stats as numbers and the change against the current car ("handling 6.2, plus 0.4") are details lines read with Ctrl+Up (11.1), never a separate key.
- **Tuning sliders**: every change speaks the new value with unit; the game's help text and the allowed range are details lines under Ctrl+Up (11.1); a key resets to default (an action).
- **Timers on menus**: pre-race and results screens often count down; announce the remaining time and find the setting that disables it.
- **Rewrite controller wording** in prompts into the player's actual keys, per language.

## 11. Review buffers (additions to base §11)

### 11.1 FocusReadout

| Object | Summary | Details (buffer) |
|---|---|---|
| Car | make, model, class, performance index, owned or price | stats as numbers, power, weight, drivetrain, year, upgrades fitted, the game's description |
| Track / layout | name, layout, length | corners count, longest straight, sectors, pit lane, weather and time options, your best time, a short description built from the track model (13.4) |
| Event | name, type, track, laps or duration | car restrictions, opponents, difficulty, rewards, rules (damage, fuel, tyre wear, penalties) |
| Upgrade part | name, slot, price, fitted or not | stat changes, performance index change, the game's description |
| Tuning setting | name, value with unit | range, default, the game's help text, which way does what |
| Championship / career entry | name, progress, position | calendar, standings, rewards |

### 11.2 Buffers

The focused thing's buffer (base §11.3) is the Car, Event or UI buffer. **These keys must not collide with driving bindings** (12.1).

Racing buffer set:

- Focus-fed: **UI**, **Car**, **Event**.
- Event-fed: **Events**, **Race log** (every overtake made and suffered, contact, off-track, penalty, flag, pit stop, lap and sector time, per session), **Lap times** (every lap with sectors and delta), **Radio** (the game's own race engineer or co-driver lines as text, if it has them).
- Refresher-driven: **Status** (position, gaps, lap, times, fuel, tyres, damage), **Standings** (the full order with gaps), **Track** (the current track's corner list, 13.4).

Keep the Race log until the session ends (then archive it).
