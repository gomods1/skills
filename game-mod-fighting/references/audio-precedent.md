# Fighting games and boxing/MMA sims: audio cue precedent in commercial and audio games

Part of **game-mod-fighting**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 14.1 Precedent

Several commercial fighting games have shipped blind accessibility features, usually designed with blind competitive players. Their designs are the reference for this section. What follows was collected from official accessibility pages, patch notes and reviews by blind players (sources in the list at the end of this subsection). It describes those games, **not the target game**. Verify every detail you rely on in the target game itself (genre rule G13).

**Mortal Kombat 1 (2023)** has the most complete set in the genre. It was designed with blind competitor Carlos Vasquez and accessibility consultant Brandon Cole.

- **Menus and narration**
  - **Screen reader**: built-in TTS narration of menu items. The first launch guides the player toward it. The only setting is volume: no speech rate, no voice choice.
  - **Descriptive audio**: narration of story cinematics and of finishing moves (Fatalities and Fatal Blows).
- **Extra Audio Feedback**: four presets, and a separate volume slider for each cue.
  - **Distance between fighters**: a repeating clicking cue whose rate and volume change with the distance.
  - **Health meter**: a sound at 75%, 50%, 25% and critical health.
  - **End of fight line**: a sound when a fighter reaches the end of the arena (wall and corner).
  - **Ducking**: a sound when a character crouches and stands up.
  - **Blocking**: a sound when a character starts and stops blocking.
  - **Hit type**: distinct sounds for high, mid, low and overhead hits.
  - **Kameo form**: a sound for the assist-character system, added in a later patch.
- **Audio mix presets**: Default, Light, Medium and Heavy Support. Heavy mutes music and ambience and turns on every cue.
- **Other audio options**: per-category volume sliders (hit/block, fighter movement, vocalization, special moves, environment, HUD) and a stereo or surround directional mix.
- **Map mode (Invasions)**: navigation "sonar". On arriving at a node, four sounds play in sequence for up, right, down and left, and each sound's timbre means objective, available, locked or no path.
- **Practice and fatality training**: a fatality practice mode without the time limit.
- **Other options that help**: full remapping, and a toggle that removes button mashing from the Test Your Might minigame.

**Gaps blind reviewers reported in Mortal Kombat 1**

- **Missing from the cue set**:
  - No dedicated cue for an airborne opponent or a jump.
  - No cue for a crossup or side switch. Side comes only from stereo positioning.
  - No cue for projectiles.
  - No cue for meter or super readiness. The game's own sound effects carry some of this, and the mod should cover it explicitly.
- **Speech**: the TTS is slow and cannot be sped up, which makes long lists tedious.
- **Move list**: reads inputs as "left directional button" rather than forward/back or numpad notation.
- **Tutorials**: combo tutorials do not read the required inputs.
- **Hard to follow by ear**: the tab-based main menu, and the map mode's room contents and instructions.
- **Unnarrated screens**: parts of the store, rewards, customization, chapter progress, and the instructions for minigames.

**Mortal Kombat 11 (2019)**, for comparison, read only the main menu and some audio options, and had one gameplay cue: a repeating tone when an interactable stage object was usable. Blind players nevertheless played it competitively on its sound design alone: stereo positioning of the fighters, a sound for every meter gain and for Fatal Blow availability, and looping signature sounds on character buffs. Its move list, pause menu, practice options and combo tutorials were not narrated.

**Street Fighter 6 (2023)** was developed with a Japanese company that organizes blind tournaments and was playtested by blind players. Its sound accessibility options:

- **Distance to opponent**: a continuous sound. **The farther the opponent, the lower the pitch and the longer the interval; the closer, the higher and faster.** It is panned, so it also tells the player which side they are on.
- **Cross-up attack hit sound.**
- **High/mid/low attack hit sounds.**
- **Health and super gauge notification**: on demand, from a dedicated button.
- **Drive Gauge status sound**, and an indicator for super meter use.
- **Character and stage select narration**: timing configurable, on cursor move or on button press.

Its gaps: none of the cues were on by default, general menu narration was missing at launch, and the tutorials and single-player adventure modes were inaccessible.

**Killer Instinct (2013)** documented an audio-first mix, designed with feedback from blind players:

- About a thousand bespoke sound effects per character, identifiable without looking.
- The arena split into three zones (left, center, right) with hard panning when a fighter crosses from one zone to the next.
- Footsteps, jumps and landings raised in the mix.
- Distinct HUD tones for meter gains and combo breakers.
- Ducking of the music under impacts.
- Music states for combo, low health and super.
- After feedback, it added more meter and state cues.

**Tekken 8 (2024)** reportedly shipped no menu narration and no blind cues: side comes from stereo-panned voices, and its super-like mode activation has a sound. No boxing sim with blind features was found.

**What blind players rely on**, in their own descriptions:

- Opponent footstep volume for distance.
- Stereo position for side.
- Punch, impact and projectile sounds for what is happening.
- Training mode drills against a dummy repeating one action, such as jumping over and over to practice anti-airs.
- The most requested missing pieces: attack height, menus and move lists in traditional notation, adjustable speech rate, and narrated tutorials.

**Lessons for this skill**

- The game's own sound design is already rich, and the best official designs *add clarity* to it rather than replace it (genre rules G6 and G7).
- Distance works as a continuous or repeating cue whose rate (and in SF6, pitch) follows closeness.
- Attack height is the most valued combat cue.
- The documented gaps are jumps, crossups, projectiles, meter readiness, notation and menus. That is where a mod adds the most, even on top of a game with good official features.

Sources:
- Mortal Kombat 1 official accessibility page (WB Games support, article 19435787154963) and patch notes (for example article 26821881579539).
- Mortal Kombat 11 official accessibility page (article 360023370494).
- SightlessKombat's reviews of Mortal Kombat 1, Mortal Kombat 11, Street Fighter 6 and Tekken 8.
- Can I Play That's Mortal Kombat 1 beta and full reviews, its Mortal Kombat 11 blind review and its Street Fighter 6 review.
- Inverse on Mortal Kombat 1's accessibility.
- AUTOMATON and ePARA on Street Fighter 6's sound accessibility.
- Game Developer's Killer Instinct audio postmortem.
- Dot Esports on a blind Street Fighter 6 player.
