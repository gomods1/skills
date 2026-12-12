# Fighting games and boxing/MMA sims: modes around the fight, boxing and MMA, assists

Part of **game-mod-fighting**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 17. Modes around the fight

### 17.1 Arcade, towers and ladders

The ladder as a list: each opponent (name, variation), modifiers, rewards, progress ("fight 4 of 8"). Before each fight: opponent and any modifiers ("the floor is lava: stage hazard on the left third"). Modifiers that affect the fight (hazards, projectiles falling from above, buffs) get cues from the same families (projectiles, walls) or a dedicated "hazard" family.

### 17.2 Story

- **Cutscenes**: announce start and the skip key; speak subtitles with speaker names into the Story buffer; describe what is shown between the lines (base §13.9); announce when a fight begins, which character the player controls in it, and who the opponent is (story modes switch characters constantly).
- **Quick-time events**: announce the prompt immediately with the required key, the time available, and the result. If the game uses directions relative to the camera, translate them to the player's keys.
- **Chapter select**: chapters and fights as a list with completion state.
- **Branches**: choice points announced with their options.

### 17.3 Tag, assist and partner systems

- Which character is active, the partner's health and availability, assist cooldowns or meters as they become ready (chime + speech between exchanges).
- A **partner call** has the same threat semantics as a move: the opponent's partner entering the screen is an attack cue with its own property and position.
- Tag-ins and tag-outs change the active character: announce the name; switch the move list and range bands.

### 17.4 Meta modes

Board-game or map-based modes, exploration hubs, shops, loot and unlock trees are menu work (base skills) and, for exploration hubs in 3D, spatial work (game-mod-shooter or game-mod-rpg techniques: scan, browser, path guidance). Each node, shop item, reward and unlock gets a FocusReadout; each fight launched from a meta mode states its modifiers first. Server-side currencies are read, never written (genre rule G16).

### 17.5 Customization

Gear with gameplay effects (stats, move changes, abilities) is a list per slot with the effect in the summary. Purely cosmetic choices (skins, palettes, intros, poses) are a list of names with an honest "cosmetic" label; never block progress on them; offer "random" and "default".

## 18. Boxing and MMA sims [boxing]

Boxing and MMA games are fighters with a different shape: a 3D ring, footwork instead of a lane, two hands, guard positions, stamina, damage by body region, and rounds that are judged.

- **Ring awareness**: the ring model (13.3) drives a listener at the player's fighter facing the opponent. Cues: opponent position by bearing (pan) and reach band (rate); **ropes** behind or beside you (proximity detent with direction); **corner** (a distinct cue, and which corner); circling direction.
- **Opponent state**: guard (high, low, open, turtle), stance (orthodox, southpaw, switch), stamina and damage as the game reveals it (wobbling, cut, swelling), and their punch **incoming** (pan by hand, pitch by head or body, timbre for power punches) with the same timing rules as 14.5.
- **Player state**: stamina (thresholds), damage by region, the game's own "rocked"/"hurt" state (urgent), and the punch output result (landed, blocked, slipped, countered).
- **Knockdowns and the count**: announce the count as the referee gives it; get-up minigames (timing, mashing, stick alignment) must be keyboard-reachable and described (what to press, how you are doing, how much time is left), or bypassed through the game's own setting.
- **Clinch and referee breaks**: state announcements.
- **Between rounds**: the corner's advice (speak it), damage report, the judges' scorecards if shown, and the round summary (punches thrown, landed, percent, power punches).
- **Decisions**: the full scorecard reading at the end.
- [MMA] Ground game and submissions: position names (mount, guard, side control), transition prompts and submission minigames, each an explicit state with its own help and cues.
- **Career mode**: calendars, contracts, training camps and sparring minigames, fighter creation (attribute points with remaining points spoken on every change), rankings and belts: menu work with care for any minigame that is visual timing.

## 19. Assists (additions to base §13.4)

Optional, switched on in the mod's settings (12.4), disclosed (genre rule G5), decided with the user. Prefer the **game's own** mechanisms: difficulty and CPU behavior settings, simplified inputs and auto-combos, training game speed, any "accessibility" gameplay options the game offers. Mod-side candidates, off by default: slow motion in training (the game's own speed setting first), auto-block in training drills, a longer punish window in training. In **local versus** against another human, the mod announces to both players which assists are on at the start of each match, and assists never run silently. Information (cues, speech, range bands, frame data) is not an assist and is on by default.
