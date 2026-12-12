---
name: game-mod-review-buffers
description: What game accessibility mods say on focus versus on demand: FocusReadout, Ctrl+arrow review buffers, the focused thing's buffer, Events and HUD buffers, no per-fact hotkeys. Use when building or fixing focus announcements or Ctrl+Up/Down details.
---

# Concise focus and review buffers

> Part of the game-mod skills. Load **game-mod-core** first: it holds the rules, the permissions and the map of every section. Numbers such as 10.4 or "section 11" are sections of the base playbook (that map says which skill holds them); "rule N" is a core rule. Each section keeps its number in its heading, so a reference can be found with a search for `## 10.4` or `### 10.4`.

## 11. Concise focus + review buffers

### 11.1 FocusReadout

Readers for rich objects return three views of the same thing:

```csharp
public class FocusReadout
{
    public string Summary;                            // spoken on focus: name plus the one or two numbers that matter
    public List<string> Details = new List<string>(); // one buffer item each: type, stats, description, each keyword, modifiers, lore
    public string FullText;                           // everything in one string, for non-focus callers (help, logs)
}
```

Decide per object type what belongs in the summary by asking what a sighted player takes in at a glance: name, price and affordability for shop goods; name and current action for a character; name, state and whether it can be used for a world object. Read *current* values from the runtime instance, not the definition. Where an action is unavailable, say why.

`Details` is the **only** home for the rest (rule 17). Every statistic, property, description, requirement and position a focusable thing has is a line in its details buffer, reached with Ctrl+Up straight after focusing it. A character with statistics on a select screen says its name on focus; Ctrl+Up reads its first statistic, the next Ctrl+Up the next. Never add a hotkey that reads one of those facts.

**Keyword and mechanic explanations live only in buffer content, never in live announcements.** Do not build "explain it the first time only" tracking; it is unpredictable for the player. Give description builders a `bool includeKeywords` parameter: buffers pass true, hotkey reads and event announcements pass false.

### 11.2 AnnouncementBuffer

A named list of strings with a cursor:

- Items are stored in **review order**: index 0 is the current/top item (the newest event, or the first detail line).
- The cursor starts at **-1** ("before the top"), so the first *next* press reads the top item. A focused thing's buffer is the exception: it starts at 0, on the name just spoken (see *The focused thing's buffer*).
- `MoveDeeper()` (Ctrl+Up) goes to older events / further detail lines; `MoveTowardTop()` (Ctrl+Down) goes back. **No wrap**; at either end, repeat the item or say "top"/"end".
- `Add(item)` inserts at 0, shifts the cursor so a player mid-review stays on the same item, and trims past `maxItems`.
- Optional `Refresher` rebuilds content from game state on demand; returning nothing marks the buffer unavailable. **Reset the cursor only when the content actually changed**; otherwise re-reading the same focus resets the player's position.
- `FollowLatest` (Events buffer): focusing the buffer returns the cursor to the newest item.

### 11.3 BufferManager

Owns the ordered buffer list. Ctrl+Up/Down move within the current buffer; Ctrl+Left/Right switch buffers, **skipping empty ones**, announcing "Name, N items". **When focus moves to something, its buffer becomes the current buffer, holding that thing and nothing else, with the cursor on line 0, its name** (the summary just spoken). The first Ctrl+Up after focusing reads that thing's first detail line and Ctrl+Down always comes back to its name, without the player switching buffers first. See *The focused thing's buffer* below. A good default shape:

- Focus-fed: **UI** (details of whatever generic thing has focus), **Events** (every game event, capped at around 200), one buffer per major object type the game has (**Item**, **Character/Unit**, **Reward**, …), **Story** (dialogue and narrative text).
- Gameplay-only, refresher-driven: the standing state a sighted player reads off the HUD (**Status/Needs**, **Queue**, **Resources**, **Nearby**, or **Hand/Board** for a card game).

**The focused thing's buffer holds that thing only.** A mod got this wrong: an item's buffer was its own lines, then
the game's tooltip, then every text on the screen, so Ctrl+Up walked from the item's description into the names of
the items next to it, and the player heard the buffer "jumping to other items". With no name at the top, Ctrl+Down
had nothing to come back to either.

- Line 0 is the thing's name and summary, then its own detail lines, then the game's tooltip or hover panel for it
  if it has one. Nothing else: never the other texts of the screen, never a neighbour's label, never a parent
  panel's whole text dump. The screen's own texts (a dialog's message, a panel's heading) are spoken when the screen
  opens and belong to the buffer it gets then, before anything is focused, or to the one item that owns them
  (the open tab for its page's figures); never append them to every item.
- A tooltip added lazily (on the first Ctrl+Up, once the game has filled it) must be the one for this thing: the
  game's hover panel can still describe what the real mouse is over. Check what it describes, or leave it out.
- Ctrl+Down at line 0 says "top" and the name again; Ctrl+Up past the last line says "end" and repeats it. The player
  never leaves the thing they focused by reviewing it.
- A HUD key pressed while a menu item is focused (money, health) speaks its answer but leaves the focused thing's
  buffer alone, or the next Ctrl+Up reads the HUD line instead of the item. Outside menus a HUD readout may fill the
  buffer with its lines.
- Test it on a screen full of items: focus one, press Ctrl+Up until "end". Every line heard must be about that one
  item.

**Clear focus-fed content on screen change and on leaving gameplay**, or stale details will be read on the wrong screen.

## Genre additions

The genre skills extend this topic. When the game fits a genre, read these too (the genre wins where it differs).

| Genre | Sections | Read |
|---|---|---|
| roguelike | 5 Review buffers | [menus-and-ui.md](../game-mod-roguelike/references/menus-and-ui.md) |
| rpg | 10 Concise focus and review buffers | [menus-and-input.md](../game-mod-rpg/references/menus-and-input.md) |
| shooter | 7 Review buffers | [buffers-and-input.md](../game-mod-shooter/references/buffers-and-input.md) |
| fighting | 11 Concise focus and review buffers | [menus-and-ui.md](../game-mod-fighting/references/menus-and-ui.md) |
| racing | 11 Review buffers | [menus-and-ui.md](../game-mod-racing/references/menus-and-ui.md) |

## Pitfalls (from base §18)

- Keyword explanations leaking into live announcements.
- A hotkey per fact ("read stats", "read price") for something the player can focus, instead of a details line under Ctrl+Up.
- Ctrl+Up after focusing something reads the previous buffer, because the focused thing's buffer was not made current.
- Stale buffer content after a screen change.
