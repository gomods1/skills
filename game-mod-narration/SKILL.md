---
name: game-mod-narration
description: Audio description of scenes, cutscenes, cinematics and on-screen events for game accessibility mods, written from the game's assets and screenshots, plus cinematic narration of actions. Use whenever a game has cutscenes, videos, story scenes, visual novel or adventure scenes or set pieces, or when adding narration or audio description to a mod.
---

# Scene description and cinematic narration

> Part of the game-mod skills. Load **game-mod-core** first: it holds the rules, the permissions and the map of every section. Numbers such as 10.4 or "section 11" are sections of the base playbook (that map says which skill holds them); "rule N" is a core rule. Each section keeps its number in its heading, so a reference can be found with a search for `## 10.4` or `### 10.4`.

Two things live here. **13.9, describing what scenes and cinematics show, is required** wherever the game has them (rule 26): a blind player gets the picture the way audio description gives it for film. **13.6, narrating actions and events in a richer voice, is guidance** to decide with the user. They share the grounding rules and the speech timing, and have separate settings.

## 13.9 Scene and cinematic description (audio description)

A blind player hears the dialogue, music and sound of a scene and misses everything else: who walked in, what exploded, the look on a face, where it all happens. Film and television solve this with audio description: a describer watches the picture and voices what matters in the gaps between dialogue. The mod does the same for every scene and cinematic it can see. This is for immersion as much as understanding, in every genre: a racing career's cutscenes and a fighting game's story mode count as much as an RPG's.

- **What counts**: pre-rendered videos (intro, ending, chapter cinematics); in-engine cutscenes and scripted sequences; scene changes in visual novels and adventure games (a new background, an event image or CG, a character entering, leaving or changing expression); set pieces and scripted events during play (a bridge collapses, a boss arrives, the sky turns red); title, loading and chapter screens with story art; credits imagery that tells something. In moments decided by reaction time, gameplay information wins (13.4, 13.8): describe in the next lull.
- **Look at the material yourself.** You can read images; descriptions come from seeing the picture, not from guessing it from a name, from memory of the story, or from wikis and videos (user, 2026-12-08: "you will of course need to look at the artwork. don't guess"). No capture or image, no description. Sources, best first:
  1. **The assets**, extracted in section 4: background, CG, sprite, portrait and key-art images; storyboards; the scene, timeline or sequence files that say which image, character, animation and camera shot appears when; for pre-rendered videos, frames extracted with `ffmpeg` when it decodes the format (sample at scene changes with the `select='gt(scene,0.3)'` filter, plus a fixed interval for slow shots). Asset and animation names (`bg_harbor_night`, `anim_embrace`) say what a picture is meant to show; open the image to confirm and to see what the name leaves out.
  2. **Screenshots of the running game** while the scene plays (17.1): in-engine cutscenes and everything composed at runtime (camera, lighting, where the characters stand, what they wear now), and a check that what an asset shows is what the player actually sees.
  3. **The game's own words**: an audio-description track if it ships one, subtitles, scene and chapter names, stage directions and scene descriptions in the script or data.
- **Write like an audio describer.** Present tense. What is seen, not what it means: who, what, where, how; no motives, no interpretation, no foreshadowing, and camera language only when the framing itself matters. Names only once the game has revealed them. Short sentences, the most important thing first, because a description may be cut short. A scene's first description sets the place in two or three sentences; later ones say only what changed. Expressions and gestures matter when they carry the scene (a smile at a funeral); say them plainly.
- **Read visible text word for word** (user, 2026-12-09: "make sure the descriptions you write read any visible text, like in the note"): notes, letters, cards, signs, posters, graffiti, labels, screens. Say where it is and how it looks (printed, handwritten, in red), then the text exactly as shown, copied from the full-size image; mark what is illegible as illegible. If the game has its own text for a readable document (a Read option, a text ID), speak the game's text after the description instead of transcribing it, so it arrives in the player's language. When the look of a text carries meaning the words do not (glitched, garbled, stained, an odd layout), describe the look too.
- **Never transcribe dialogue or subtitles**: the player already hears them.
- **People before names.** Until the game names a character on screen, describe them ("a woman with short auburn hair"); after that, use the game's own localized name. Follow the game's point of view: where the game calls the player "you" (most visual novels), so do the descriptions.
- **Hard moments plainly**: graphic or disturbing moments are described plainly and briefly, without dwelling and without softening.
- **Leave out rather than talk over.** Where dialogue leaves no gap, the moment stays undescribed. A fight that plays as gameplay gets one line for the setting; the fight itself belongs to cues and gameplay speech. A game-over sequence where nothing new is shown needs nothing.
- **The game's own description first** (rule 24): when the game ships audio description (a descriptive track for its pre-rendered cinematics, say), those are not described again; check only that nothing around them is missing.
- **Timing.** Speak in the gaps between voiced lines, never over them. Get the gaps from the cutscene's timeline or animation events, the subtitle timings, or, for a video, timestamps of its dialogue (the transcribe skill gives word-level timings for an extracted audio track). Key each description to its cutscene ID and timestamp, or to its scene, background, image or event ID, so the mod can trigger it from the game's own playback position or scene change (find these in the game map, 4.5). If a gap is too short, move the line to the nearest gap before the moment or condense it. Descriptions pause and skip with the cutscene and go through the speech scheduler with a time-to-live (13.8), so a stale one is dropped, never spoken late. A line waits until the current voiced line ends and the previous description has had time to be spoken; a scene is not described again within a long cooldown, because deaths and checkpoint retries replay it.
- **Where they live.** In the localization table like every mod string (rule 19), and in `NARRATION.md`: for each entry its key, the timing, and the asset, frame or screenshot it was written from. Rule 13 applies: if a detail cannot be pointed to in an asset, frame or screenshot, cut it. Extracted frames and screenshots are working material, kept with the other extracted material, out of the repo and the release (section 1).
- **Reading them again.** Every description also goes to the Story buffer (11.3), so the player can review a scene after it played, and a key repeats the last description.
- **In practice**: triggers for 3D games and visual novels, capturing frames, data layout, timing numbers, and examples from two shipped mods (tlou1, a 3D action game; ddlc, a visual novel) are in [references/scene-description-practice.md](references/scene-description-practice.md). Read it before writing a project's first description.
- **Setting.** Scene description is on by default, with a setting to turn it off or to keep only the first description of each place. It is independent of the narration setting of 13.6.
- **Check it** in the blindfold pass (17.5): with the screen off, does the player know where the scene is, who is in it and what happened? Compare each description against the screenshot of the same moment, and check from the spoken-line log that none was spoken over a voiced line.

## 13.6 Cinematic narration (guidance)

Guidance, not a rule: decide with the user where it pays. It suits games whose appeal is the story and the world: adventure, RPG, roguelike, story campaigns, a fighting game's story mode. It does not suit games where the facts are the experience (racing, sports, rhythm, most puzzle and management games), or any moment decided by reaction time. Describing what scenes and cinematics show is not part of this choice: it is required in every game that has them (rule 26, 13.9).

A sighted player does not only learn that the goblin hit for 6. They see it leap from the ledge, see torchlight in the crypt, see the boss tear off its mask. Speech that reports only the numbers is accurate but flat. Narration gives the blind player the scene as well.

- **Add narration on top of the facts; never replace them.** Rule 5 still decides what the player must hear: the number, the outcome, the state. Narration wraps those facts. Put the fact in the same place every time (last, worded as the plain line words it) so the player learns where to listen, and keep the plain line in the Events buffer. Make it a setting in the mod's settings (`Narration: plain / cinematic`). Cinematic is a good default for a narrative game.
- **Grounded, never invented** (rule 13 applies to speech too). Every detail comes from the game: the ability or animation that played, the weapon and damage type, the creature type and its codex text, the surface, the size of the result relative to max HP, the area's description, lighting and weather, what a cutscene shows. The wording is yours, but it may not add events, motives, plot, or anything the player could not perceive (fog of war, undetected traps, a name not yet revealed). If you cannot point to the field, text or screenshot a detail came from, cut it.
- **Sources, best first:**
  1. **The game's own words**: descriptions, codex and bestiary entries, narrator lines, loading-screen text, flavor text, and any audio-description track the game ships.
  2. **Composed from state**: a small grammar of phrase fragments keyed by event × action × damage type × outcome × severity, filled with the game's names, with a few variants per slot and no immediate repeats, so the fortieth hit does not sound like the first.
  3. **Authored from observation**: you can see the game. Watch every cutscene and visit every area through screenshots, and write short descriptions of what is shown. Key them by cutscene ID and timestamp, or by area or room ID, store them in the localization table (rule 19), and list them in `NARRATION.md` with the screenshot they came from. Most cutscenes, first appearances and set pieces can only be described this way (13.9 has the method).
- **What to narrate:**
  - **Arriving somewhere new**: two or three sentences on shape, light, sound and what stands out, then stop. The scan and browser hold the inventory. Shorter on revisits.
  - **Cutscenes**: described as in 13.9, in the gaps between spoken lines, never over voiced dialogue; this happens whether or not cinematic narration is on.
  - **Actions**: who did what, how, and the result. Intensity follows magnitude (graze, solid hit, devastating blow, by share of max HP). Misses and blocks get described too.
  - **First appearances**: a creature or character described on first sight; after that, the name is enough.
  - **Set pieces**: boss phase changes, deaths, transformations, a vault door grinding open, a level-up.
- **Timing beats atmosphere.** Urgent events come first and plain. In real time, narrate in lulls and keep live action terse; the speech scheduler's channel and time-to-live drop narration that has gone stale. Coalesce bursts into one sentence per actor. Keep each event to one or two sentences. A player who must wait through prose to learn whose turn it is will switch narration off.
- **Example.** Plain: "Goblin archer hits Shadowheart, 6 piercing, 14 of 20." Cinematic: "From the ledge, the goblin archer looses an arrow into Shadowheart's shoulder. 6 piercing, 14 of 20."
- **Check it** in the blindfold pass (17.5): can you picture the scene from speech alone? Can every detail be traced to a source? Read a long fight's log and listen for repeated phrasing.

## Genre additions

The genre skills extend this topic. When the game fits a genre, read these too (the genre wins where it differs).

| Genre | Sections | Read |
|---|---|---|
| roguelike | 7.1 Cinematic narration | [battle-and-map.md](../game-mod-roguelike/references/battle-and-map.md) |
| rpg | 14 Dialogue and narrative (cutscenes); 14.1 Cinematic narration | [dialogue.md](../game-mod-rpg/references/dialogue.md) |
| shooter | 9.4 Prompts, objectives, subtitles and messages (cutscenes); 9.6 Cinematic narration | [gameplay-foundations.md](../game-mod-shooter/references/gameplay-foundations.md) |
| fighting | 14.9 Cinematic narration (guidance) | [audio-cues.md](../game-mod-fighting/references/audio-cues.md) |
| fighting | 17.2 Story (cutscenes) | [modes-and-assists.md](../game-mod-fighting/references/modes-and-assists.md) |
