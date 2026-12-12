---
name: game-mod-narration
description: Cinematic narration for game accessibility mods: grounded descriptions of places, actions, cutscenes and first appearances on top of the plain facts. Use when adding narration, scene or cutscene description, or audio description to a game mod.
---

# Cinematic narration

> Part of the game-mod skills. Load **game-mod-core** first: it holds the rules, the permissions and the map of every section. Numbers such as 10.4 or "section 11" are sections of the base playbook (that map says which skill holds them); "rule N" is a core rule. Each section keeps its number in its heading, so a reference can be found with a search for `## 10.4` or `### 10.4`.

## 13.6 Cinematic narration (guidance)

Guidance, not a rule: decide with the user where it pays. It suits games whose appeal is the story and the world: adventure, RPG, roguelike, story campaigns, a fighting game's story mode. It does not suit games where the facts are the experience (racing, sports, rhythm, most puzzle and management games), or any moment decided by reaction time.

A sighted player does not only learn that the goblin hit for 6. They see it leap from the ledge, see torchlight in the crypt, see the boss tear off its mask. Speech that reports only the numbers is accurate but flat. Narration gives the blind player the scene as well.

- **Add narration on top of the facts; never replace them.** Rule 5 still decides what the player must hear: the number, the outcome, the state. Narration wraps those facts. Put the fact in the same place every time (last, worded as the plain line words it) so the player learns where to listen, and keep the plain line in the Events buffer. Make it a setting in the mod's settings (`Narration: plain / cinematic`). Cinematic is a good default for a narrative game.
- **Grounded, never invented** (rule 13 applies to speech too). Every detail comes from the game: the ability or animation that played, the weapon and damage type, the creature type and its codex text, the surface, the size of the result relative to max HP, the area's description, lighting and weather, what a cutscene shows. The wording is yours, but it may not add events, motives, plot, or anything the player could not perceive (fog of war, undetected traps, a name not yet revealed). If you cannot point to the field, text or screenshot a detail came from, cut it.
- **Sources, best first:**
  1. **The game's own words**: descriptions, codex and bestiary entries, narrator lines, loading-screen text, flavor text, and any audio-description track the game ships.
  2. **Composed from state**: a small grammar of phrase fragments keyed by event × action × damage type × outcome × severity, filled with the game's names, with a few variants per slot and no immediate repeats, so the fortieth hit does not sound like the first.
  3. **Authored from observation**: you can see the game. Watch every cutscene and visit every area through screenshots, and write short descriptions of what is shown. Key them by cutscene ID and timestamp, or by area or room ID, store them in the localization table (rule 19), and list them in `NARRATION.md` with the screenshot they came from. Most cutscenes, first appearances and set pieces can only be described this way.
- **What to narrate:**
  - **Arriving somewhere new**: two or three sentences on shape, light, sound and what stands out, then stop. The scan and browser hold the inventory. Shorter on revisits.
  - **Cutscenes**: description in the gaps between spoken lines, keyed to the timeline or animation events, never over voiced dialogue. It pauses and skips with the cutscene.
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
| rpg | 14.1 Cinematic narration | [dialogue.md](../game-mod-rpg/references/dialogue.md) |
| shooter | 9.6 Cinematic narration | [gameplay-foundations.md](../game-mod-shooter/references/gameplay-foundations.md) |
| fighting | 14.9 Cinematic narration (guidance) | [audio-cues.md](../game-mod-fighting/references/audio-cues.md) |
