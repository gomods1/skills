# Racing games: audio cue precedent in commercial and audio games

Part of **game-mod-racing**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 14.1 Precedent

Several commercial racing games have shipped blind accessibility features, and one of them made circuit racing fully playable without sight. Their designs are the reference for this section. What follows was collected from official support pages, developer announcements and reviews by blind players (sources at the end of this subsection). It describes those games, **not the target game**. Verify every detail you rely on in the target game itself (core rule 13).

**Forza Motorsport (2023, Turn 10 Studios)** is the reference design for the whole genre. It won Innovation in Accessibility at The Game Awards 2023. Its **Blind Driving Assists** were announced in April 2023 and shipped with the game at launch in October 2023, not in a later update. Turn 10's audio and accessibility teams built them over about two years, with blind accessibility consultant Brandon Cole and other blind and low-vision players. Turn 10 describes them as "a set of features, rather than a mode", "never intended to be an easy mode". The stated goal was to give blind players "as much information as sighted players have".

- **General design**
  - Every cue has its own on/off toggle, volume and pitch.
  - The accessibility menu describes each cue and plays a **preview** of it.
  - The cues "heavily rely on stereo panning" and are optimized for headphones.
  - Cue volumes are separate from the main mix: the game's sound effects slider does not turn them down.
  - The first-run setup offers a starter set, which the player then tunes.
- **Steering Guide**: a continuous "waypoint" that **pans the player's own car's engine and tyre sound** toward the intended position on track, most likely the suggested racing line.
  - Default: the sound pans toward the direction to steer; the player steers until it is centred again.
  - An **invert** option flips this, so the player "pulls the car back" to centre instead.
  - A **lookahead offset** makes it react earlier or later to changes in the track. Cole on tuning it: "You need to have enough time to react, but you don't want to have too much time, because then you'll turn too early."
- **Deceleration Cues**: a repeating indicator while approaching a turn the car must slow for. **The faster it repeats, the harder to decelerate**: from easing off the throttle up to full brakes. It has its own lookahead offset.
- **Turn Navigation**: a spoken pace note before each turn, giving direction, sharpness and length.
  - The scale is **1 to 6, lower is sharper**: "Left 1" is tight and needs a big speed reduction; "Right 6" can be taken without slowing.
  - The sharpest turns are "Hairpin Left" and "Hairpin Right".
  - Longer turns get a suffix: "Left 3 Long".
  - Turn data is **hand-authored per track**. The deceleration and shift cues are computed by the system.
- **Turn Cues**
  - On approach, a **three-tone countdown**, each tone higher, ending at the start of the turn.
  - Inside the turn, three cues mark **start, apex and end**; the end cue is higher.
  - A series of linked turns plays the countdown only before the first turn, and the final end cue is pitched **higher still** to mark the end of the series.
- **Track Limit Cues**
  - Panned **hard left or hard right** toward the edge the car is nearing.
  - Pitch and repetition rate rise with closeness, becoming a **constant tone** very near the edge.
  - With three or more wheels over the limit, the proximity cues stop and **two quick cues** say "out". The same two play **in reverse** on re-entry, and proximity resumes.
- **Wrong Way Cues**: start when the car points more than 90 degrees from the race direction, repeat until it faces the right way, then a confirmation sound.
- **Shift Up / Shift Down Cues**: for manual gears, at the right revs; up and down toggle separately.
- **Gear Indicator**: speaks the gear just engaged, through the Screen Narrator voice.
- **AI Takeover Cues**: announce when the game's AI takes control of the car (typically the pit lane) and when it hands it back.
- **Screen Narrator**
  - Reads all UI, and is on by default at the start screen.
  - Rate, pitch, volume and voice (any installed system voice) are adjustable.
  - On a new screen it reads the title, the first item, context and button hints.
  - Verbosity options: control type, list position ("3 of 7"), group and selected value (never, as needed, always), and button hints after a configurable delay.
- **In-race activity feed**: configurable notifications (personal best, tyre and fuel wear such as "5 laps of fuel left", disqualifications and more), plus a spoken notice of the player's own time penalties and disqualifications.
- **Other**: audio description of cutscenes, text-to-speech and speech-to-text for voice chat, and per-category sliders including **opponent cars** and **impacts**.
- **Controller**: full remapping of every in-race action; dead zones, vibration and force feedback customizable per type of controller; controller haptics tell blind players when the car runs onto grass.
- **Driving assists, freely combined with the audio cues** ("One Touch Driving" is the marketing name for the combination):
  - suggested line (full, braking only, off);
  - braking: fully assisted (also brakes to avoid rear-ending cars), partially assisted (corners only), ABS on or off;
  - throttle assist;
  - steering: fully assisted ("strong guidance" to the line), partially assisted, normal, simulation;
  - Pit Entry Assist, which drives the car into the pits; Reset to Track (not in multiplayer);
  - traction control, stability control, automatic or manual gears;
  - single-player collision-off or ghost AI cars.
- **What the game's own sound design already carries**, according to blind reviewers: alternating kerb thumps before grass or dirt; light and heavy collisions, told apart and positioned; opponents' engines.

**Gaps and criticism of Forza Motorsport**

- **Onboarding is steep**: with everything on at once, reviewers heard "a cacophony". Blind players recommend headphones, lowering ambient audio, and adding cues one at a time. Cole: "not pick-up-and-play".
- **No dedicated opponent cue**: nearby cars come only from the ordinary spatial engine sounds.
- **No documented on-demand keys** for position, lap or gap, and no documented automatic announcement of position changes.
- **No documented verbosity or timing setting for Turn Navigation**.
- Livery design is likely inaccessible.
- Cues reportedly do not play in replays (unconfirmed).
- Blind players nevertheless rate it the benchmark: "this is not easy, but it's not supposed to be".

**Forza Horizon 5 (2021)** had menu narration, a waypoint assist and auto-steer and auto-brake assists, but **no audio navigation cues**. Brandon Cole's review found:

- the narration was partial;
- the map and the race results were not narrated;
- a blind player's only option was to enable every assist and "hold the right trigger".

Forza Motorsport's assists were built to answer exactly that. **Forza Horizon 6 (2026)** reportedly returned to auto-drive and auto-steer without the audio cues, and blind reviewers held it up against Forza Motorsport. **Gran Turismo 7 (2022)** has no menu narration and almost no blind accessibility.

**Top Speed 3** (Playing in the Dark) is an audio-only racing game built for blind players:

- the stereo position of the player's own engine shows lateral position on the road;
- a co-pilot calls "easy", "normal", "hard" or "hairpin" left or right, optionally earlier at higher speed;
- surfaces have distinct sounds (asphalt, gravel, water, sand, snow);
- **info hotkeys**: gear, lap, race percent, lap percent, elapsed time, and keys that identify each opponent car.

**Lessons for this skill**

- **The player's own engine is the best position cue.** Panning the car's own sound (Forza, Top Speed) reuses a sound the player already follows and adds nothing to the mix. If the mod can pan the game's engine voice (through the game's audio parameters or its 3D listener), consider it as the track-position option before a synthesized tone (14.4).
- **Speech carries the corner, cues carry the timing.** A short spoken grade ("Left 3 Long") says what the corner is. Tones (countdown, start, apex, end) say *when*, with the pitch rising toward the event. A repetition rate says how hard to brake.
- **Everything is individually toggleable, previewable, tunable in volume, pitch and lookahead**, and introduced gradually. The biggest complaint is overload, not missing information.
- **The Steering Guide's direction is personal.** Some players hear the sound as the road to follow, others as the car to pull back. Forza ships both (normal and invert); so does this skill (14.5).
- **Track edges get their own cue**, separate from the line guide, with an unmistakable "out" and "back in" pair.
- **Hand-authored corner data beats computed data** where it exists. A computed track model (13.4) must be checked corner by corner against the game's own map.
- **The documented gaps**:
  - opponents and the spotter role;
  - on-demand race information (position, gaps, lap);
  - automatic race announcements;
  - timing control for the spoken calls;
  - everything off the track (liveries, the open-world map, results in other Forza games).

  This is where a mod adds the most, even on top of a game with excellent official features. On a game with none of them, the Forza design is the target to match.

Sources:
- Forza Motorsport Accessibility Support, the official Forza support article (support.forzamotorsport.net, article 20964254277267; archived copies from September 2023 and January 2024 are identical on the Blind Driving Assists).
- Xbox Wire, "Forza Motorsport accessibility features: blind driving", 27 April 2023.
- Can I Play That: the Forza Motorsport blind accessibility announcement coverage, the accessibility preview, and the support-article summary (April and September 2023).
- Access-Ability's Forza Motorsport accessibility review (October 2023).
- Kotaku, Inverse (quotes from Brandon Cole and Turn 10's Neha Chintala), GTPlanet and Engadget coverage.
- Victor Dima's review, Blind Gaming Club and AppleVis forum posts on Forza Motorsport.
- The Game Awards 2023 nominees and winners.
- Brandon Cole's Forza Horizon 5 review.
- SlashGear's coverage of Forza Motorsport's accessibility features (controller haptics on grass).
- SightlessKombat's Forza Horizon 6 review.
- Can I Play That's Gran Turismo 7 review.
- The Top Speed 3 manual (playinginthedark.net).
