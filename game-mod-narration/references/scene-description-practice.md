# Scene description in practice (base §13.9)

Part of **game-mod-narration**. Numbers are sections of the base playbook (map in game-mod-core); "rule N" is a core rule.

How two shipped mods do what 13.9 asks: **tlou1** (a 3D action game with in-engine cutscenes and scripted moments during play) and **ddlc** (a visual novel driven by a script of backgrounds, sprites and event pictures). The examples show style and method; the game facts in them belong to those games only.

## Triggers: what the mod can detect

Key every description to something the mod can see in the game's own state, never to a timer from the start of play.

**3D games with in-engine scenes** (tlou1):

- A cutscene or sequence ID, plus a time or frame inside it.
- A story task or objective becoming active. tlou1 keys most scenes to the game's task names (found in its dev menu), with each line at a number of seconds after the task starts.
- An area being entered.
- A scripted animation starting: the small moments during play (picking up a card, opening a door, boosting a partner over a wall). The game's animation names are an inventory of every such moment (tlou1 listed 6,439 of them, named `<scene>--<actor>`, from the game's archives and its dev log).
- A scene triggered by a task replaces the queue of waiting descriptions; a small moment joins it.

**Visual novels and other script-driven games** (ddlc):

- A background shown (`scene bg ...`): a location, announced only when the location actually changes, starting with "Scene:".
- An event picture (CG) shown: starting with "Picture:".
- A sprite shown: only special sprites and expression changes that carry the scene, not every pose change.
- Screen effects (tears, inversions, glitches), each with a short cooldown.
- One-off moments keyed to an exact script line (block and line index), with the statement expected on that line stored next to the key. A script checks every key against the decoded game script, so a game update that moves lines is caught instead of firing descriptions in the wrong place.
- A cooldown per description (ddlc: 20 seconds by default, ten minutes for pictures the script shows over and over), so the same picture is not described twice in a row.

**Anything else**: whatever the game's state names: a room or level ID, the background image currently drawn, the chapter loaded.

## Capturing the picture

- **Jump straight to each scene**: the dev menu, debug commands, chapter select or the save library (17.3).
- **Capture a burst of frames** across the scene at an interval (tlou1: one every 1.5 seconds for 45 seconds), make a contact sheet to find the scripted span, then open the key frames **at full size** to write. Text in a frame is copied from the full-size image only.
- **Capture in batches**: a scripted walk that plays every scene of a chapter in order captures dozens in one run; a recorder that watches the game's log saves frames whenever a named moment starts.
- **Turn off visual modes that change the picture** while capturing. tlou1's high-contrast mode draws characters as solid blue silhouettes, which hides exactly what descriptions need.
- **Pictures that are files** (visual-novel backgrounds, CGs, sprites, poem paper) are opened straight from the extracted assets.
- **Keep a list of what was skipped and why**: frames that show the pause menu because the game lost focus, a fight, a game over, a moment already covered, a moment that needs an interaction to trigger. Nothing goes missing silently.
- **No capture, no entry.** Each entry lists the frames it was written from (kept out of the repo, section 1).

## Data layout

**tlou1** (one file per chapter, `data/narration/<chapter>.json`):

```json
{
  "id": "bil-warehouse-snare-intro",
  "trigger": { "task": "bil-warehouse-snare-intro" },
  "timing": "dialogue 2.1-11.3, 12.3-14.3, 15.1-17.0, 19.1-23.9, 33.9-35.8",
  "captures": ["captures/scenes/bil-warehouse-snare-intro/f-004-t006.0.jpg", "..."],
  "lines": [
    { "at": 11.3, "text": "narration.bil-warehouse-snare-intro.1" },
    { "at": 17.0, "text": "narration.bil-warehouse-snare-intro.2" },
    { "at": 24.0, "text": "narration.bil-warehouse-snare-intro.3" }
  ]
}
```

- Lines start where the measured dialogue spans (`timing`) leave a gap. A line can also be `{"at": 0.4, "game_text": "<id>"}`: the game's own text for a readable document, spoken right after the description of what it looks like.
- An optional `patience` per scene: how long a line may wait for a gap.
- Strings live in the localization table under `narration.<scene-id>.<n>`. English is written first; the other languages come from the localization tool in one pass (rule 19).
- `NARRATION.md` holds the rules, the workflow, a checklist of every scene per chapter (ticked when captured and described), and a dated progress log of what was written, skipped and still open.

**ddlc** (two rule files read by the describer):

- `SceneRules.txt`: generic rules, one per line, `kind:name = key [| cooldownSeconds]`, where the kind is `scene:` (a background), `show:` (a sprite or image), `regex:` (sprite names matching a pattern) or `expr:` (an effect used in a script statement).
- `SceneEvents.txt`: one-off events, `block:lineIndex | expected content | key`, checked against the decoded script by `tools/validate_scene_events.py`.
- Strings in the localization files under `bg.`, `cg.`, `spr.`, `ev.` and `fx.` keys.

## Timing numbers that worked

- A line waits until the current voiced line has ended (tlou1 hooks the subtitle display, which gives each line's duration) plus about 0.4 seconds, and until the previous description is estimated to have finished (about 25 characters per second).
- Patience: a line that found no gap within 6 to 8 seconds is dropped and logged, never spoken late.
- A scene is not described again within 10 minutes; deaths and checkpoint retries replay it.
- Where the dialogue runs without a gap (a car conversation, say), the moment is left undescribed.

## Examples

**tlou1**, in-engine scenes and moments, written from screenshots. The user approved this level of detail ("The detail is perfect").

Arriving somewhere:

> A sun-dappled woodland trail between mossy boulders, thick with ferns and low branches. Ellie walks ahead.

A place with visible text, then the action:

> At a wooden guardrail stands a weathered sign reading Entering Lincoln, and a rusted water tower rises above the treetops. Joel swings over the rail and drops down the leafy slope; Ellie follows him into the trees.

An action beat during play:

> At a high wall of stacked wooden planks strung with yellow Caution tape, Joel cups his hands and boosts Bill up. Then he lifts Ellie after him, and she scrambles over the top.

One scene in three lines, each saying only what changed:

> Pouring rain over an empty country road, rusted cars sinking into the grass beside it.
>
> The pickup comes along the road through the downpour.
>
> Inside, Joel drives one-handed, rubbing his tired eyes.

A readable note: what it looks like, then the game's own text for it:

> In the dark kitchen, Sarah takes a yellow note down from the fridge door. It was held up by a round blue magnet that says Defenders Youth Soccer. The note is handwritten:

**ddlc**, a visual novel told in the second person, written from the game's images.

A location, and the same location altered:

> Scene: the Literature Club room, a sunlit classroom with desks, a chalkboard and a supply closet at the back.
>
> Scene: the Literature Club room. Something about it is subtly wrong: the desks and chairs are not quite where they should be, as if the room had been rearranged overnight.

An event picture:

> Picture: Natsuki sits on the floor beside you, leaning against the wall by the closet, a volume of manga open in her lap so you can both read it.

An expression change, a sprite glitch and a screen effect:

> Yuri's expression turns unhinged: wide, shining eyes with tiny pupils, flushed cheeks and a manic grin.
>
> Natsuki's image glitches: it stretches, repeats and jerks up and down several times before snapping back to normal.
>
> The screen tears apart into shifting horizontal slices, glitching.

What they share: present tense; the place and the people first; light and weather in a few words; visible text quoted as shown; one or two sentences per moment, two or three on arriving; follow-ups that add only what changed; nothing the picture does not show.

## The full sets

- tlou1: `C:\Users\Nitropc\code\mods\tlou1\NARRATION.md`, `data\narration\*.json`, `data\loc\eng.json` (keys `narration.*`), `src\narration\`, and the capture tools in `tools\`.
- ddlc: `C:\Users\Nitropc\code\mods\ddlc\SceneDescriptions\` (`SceneRules.txt`, `SceneEvents.txt`, `SceneDescriber.cs`), `Localization\en-us.txt` (keys `bg.`, `cg.`, `spr.`, `ev.`, `fx.`), `Utilities\PoemVisualDescriptions.cs` (describing how a poem looks when its look carries meaning) and `tools\validate_scene_events.py`.
