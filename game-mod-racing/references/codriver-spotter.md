# Racing games: corner calls, braking calls, pacenotes, spotter

Part of **game-mod-racing**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 15. Co-driver and spotter

Real racing already solved "drive a car fast without seeing the road ahead": rally drivers race on roads they cannot see beyond the next crest, guided by a co-driver reading pacenotes, and oval and GT drivers rely on a spotter for cars they cannot see. The mod reuses both vocabularies.

### 15.1 Corner calls

- **Scale**: a fixed severity scale, chosen with the player and explained in help. Common forms: numbers (Forza Motorsport uses 1 to 6 with lower = sharper, plus "hairpin" and a "long" suffix; some rally games number the other way round, so match the game's own co-driver if it has one, and state it), or words (Top Speed uses easy, normal, hard, hairpin; others use "flat", "easy", "medium", "sharp", "hairpin", "square"). Grade from the track model's radius and target speed (13.4).
- **Modifiers**: "tightens", "opens", "long", "into" (the next corner follows immediately), "chicane left-right", "over crest", "don't cut", "narrow", "caution" for a wall at the exit or an unsighted apex.
- **Timing**: speak the call a **lead time** (a setting: Forza documents none for its calls, a gap blind players notice) before the corner's braking point or turn-in, computed from speed so the call finishes with reaction time to spare. Chain corners that follow closely into one call ("left 3 into right 4"). Never speak a call after its corner has started: drop it (14.9).
- **Distance words**, optional: "100", "50", the distance to the braking point, rounded, in the player's units.
- **Names**, at verbose level: "Turn 1, left 2", or the famous name of a corner from the string tables, on the straight before it.
- **Recorded speech is faster**: speaking corner calls through the screen reader works, but a short fixed vocabulary can also be pre-rendered once through the player's TTS (or a local TTS) into cached clips (one set per language, section 20) and played on the cue stream with exact timing. Offer both; the player's screen reader rate may already be fast enough.

### 15.2 Braking and speed calls

At learning verbosity the co-driver can add the target: "brake 100, second gear" or "lift" for a corner taken with a small speed loss. Gear numbers come from the recorded lap or the AI line's gear hints for this car, not guesses.

### 15.3 [rally] Pacenotes

Rally games usually ship their own co-driver with recorded pacenotes. The mod's job there is small: make sure the co-driver is on and loud, read the stage and service park menus, and **add what the game's co-driver omits** for a blind driver: continuous track position, the edge and drops at the side of the road, and the car's heading after a spin. If the game stores pacenotes as data (4.3), use them as the mod's own call list for the text log (Radio buffer), and for recovery after an off ("back on the road, next: right 4 over crest").

### 15.4 Spotter

- **Side by side**: "car left", "car right", "three wide", "still there", "clear left", "clear" with the audio cue layer (14.4) giving the continuous version.
- **Closing and gaps**: "car behind, closing", "gap 0.8" when defending or attacking; blue flag "let him by" when being lapped.
- **Incidents ahead**: a stopped or slow car on the line ahead, a yellow flag sector, debris if the game models it.
- **Positions**: "P4" after an overtake settles; who is ahead and behind by name at standard verbosity.

### 15.5 The game's own voices

If the game has a spotter, race engineer or co-driver, find its events (4.2, 4.5). Where it already says a call (for example "car left"), the mod suppresses its own speech for that call and keeps only its cue. Put the game's lines as text in the Radio buffer when they are available as strings.
