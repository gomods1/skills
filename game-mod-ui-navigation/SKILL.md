---
name: game-mod-ui-navigation
description: Reading focus and UI text, and keyboard navigation for game menus: readers, text traps, tiers A/B/C, per-screen handlers, the one key grammar, hover synced with focus, activation, drag and drop. Use when a game screen or menu is unread, misread or not keyboard navigable.
---

# Reading focus and text, and the keyboard navigation layer

> Part of the game-mod skills. Load **game-mod-core** first: it holds the rules, the permissions and the map of every section. Numbers such as 10.4 or "section 11" are sections of the base playbook (that map says which skill holds them); "rule N" is a core rule. Each section keeps its number in its heading, so a reference can be found with a search for `## 10.4` or `### 10.4`.

## 10. Reading focus and text

### 10.1 Focus polling

If the game has a keyboard focus concept, poll it every frame and, when it changes, extract text and speak it. Polling (rather than hooking every widget) catches focus changes from every source: keys, mouse, and game code. In uGUI this is `EventSystem.current.currentSelectedGameObject`; in a custom toolkit it is whatever "focused widget" or "hovered widget" pointer the UI manager holds.

If the game tracks some selections **outside** the UI focus system (the selected unit, the active character, the selected inventory slot, the selected map node), poll that game state too. Do not rely on key detection alone: the game changes selection on its own.

### 10.2 The extraction chain

`GetTextForElement(element)` tries **domain readers in priority order**, most specific first, and falls through:

1. Special cases that would otherwise be misread (scrollbars, dialog buttons, opening screens)
2. Rich game objects (whatever this game's equivalents of items, characters, units, cards, catalog entries are)
3. Map/world nodes, settings controls (dropdown / slider / toggle, *with current value and state*), generic toggles
4. Encyclopedia / collection / stats entries
5. New-game setup elements (pickers, *locked* state and unlock requirement)
6. Tooltip-only elements, dialogue or event choices
7. `GetTextWithContext()`: generic label handling
8. A cleaned internal name: last resort, so that *something* is always spoken

To support a new UI element: add a reader and insert it at the right priority. One reader per UI domain.

**MVVM UIs** (NoesisGUI, XAML-like frameworks): read the element's **data context / view model**, not its visual children. The view model holds the item handle, the ability ID, the "is enabled" flag and the tooltip data; the visual tree holds only what is currently drawn. Pooled list items reuse view models: check the view model belongs to the entry you are reading.

`GetTextWithContext()` heuristics that generalize well: text of 1-2 characters is probably an icon glyph, so use the cleaned element name instead; 3-4 characters or empty means look up the hierarchy for a label, **skipping container names** (container, panel, holder, group, content, root, layout, wrapper, …).

**Icon-only buttons** are the norm in older and mouse-first games: the widget has an image ID and no text at all. Sources for a label, in order: the widget's tooltip string; the string the game shows in a status/help line on hover; a mapping from the handler function or image ID to a name, which you write by hand and verify with a screenshot of each one. Keep that mapping in one data file, localizable.

### 10.3 Traps in UI text extraction

- **The focused element is usually a child.** The component that knows what the thing *is* sits on an ancestor. Always search self **and parents**.
- **References point down.** A parent referencing a child button will not be found by searching up from the parent: read the field by reflection, or search the children.
- **Displayed text can differ from stored text.** [Unity] If the game sets text through `TMP_Text.SetText(...)` (directly or via an extension), the rendered buffer updates but the `text` property may still hold the **prefab's design-time placeholder**. Provide a helper that prefers `GetParsedText()` and falls back to `.text`. But `GetParsedText()` is one frame stale for labels set this frame, so focused-item readers that run right after the game sets text use `.text`-based reads, while texts read from a whole panel (a screen's announcement) use the rendered text with **no** `.text` fallback (or placeholders resurface). [native] The widget may hold a string ID, a format string plus arguments, or text in a legacy code page; find the function that produces the final string and call or hook that.
- **Hidden things keep their text.** Check enabled/visible state on the element *and its ancestors* before trusting it.
- **Placeholder filter**: keep an `IsPlaceholderText()` for design-time junk ("New Text", "Lorem", "12345", …) found in this game.
- **State is part of the text**: selected/unselected, on/off, locked (and why), disabled, affordable/unaffordable, "3 of 7". Sighted players get these from color, icon frames and position; you must say them.
- **Hooked draw calls have no structure.** If the fallback of hooking text rendering is ever used, you get strings with screen coordinates in draw order, redrawn every frame. Deduplicate per frame, sort by position, and use the result only for what a screen announces when it opens, never as focus.

### 10.4 Writing a keyboard navigation layer (tier B and C games)

Kept in two files. Read both before building or changing a navigation layer (tier B and C games); read the key grammar in the first one for any screen, tier A included.

| File | Sections | Read when |
|---|---|---|
| [references/navigation-layer.md](references/navigation-layer.md) | 10.4, part 1 | When and why the mod owns navigation; reusing the game's own navigation system (tier B); per-screen handlers with a generic fallback and the `NavigableScreenHandler` loop; **collecting and ordering items, and the one key grammar for every screen and mode**; virtual rows; focus recovery and quiet periods; how controls announce role, value and how to change it |
| [references/mouse-emulation.md](references/mouse-emulation.md) | 10.4, part 2 | Focus is hover is the armed target; the activation ladder; drag and drop as pick up and place; the inspect key, context and radial menus; polled waits, blocking overlays and videos; rewriting the game's mouse and controller wording |

The key grammar in short (exact rules and the one exception, spatial tools, in navigation-layer.md): Tab / Shift+Tab sections, Up / Down items, Left / Right grid cells or the focused control's value, Home / End, Enter activates or moves into what it opened, Backspace up one level, Escape up a level then closes, a typed letter jumps in long lists. Order by meaning, never by screen position (rule 9).

## Genre additions

The genre skills extend this topic. When the game fits a genre, read these too (the genre wins where it differs).

| Genre | Sections | Read |
|---|---|---|
| roguelike | 4 Reading focus and text | [menus-and-ui.md](../game-mod-roguelike/references/menus-and-ui.md) |
| rpg | 9 Reading focus and text | [menus-and-input.md](../game-mod-rpg/references/menus-and-input.md) |
| fighting | 10 Reading focus and text | [menus-and-ui.md](../game-mod-fighting/references/menus-and-ui.md) |
| racing | 10 Reading focus and text | [menus-and-ui.md](../game-mod-racing/references/menus-and-ui.md) |

## Pitfalls (from base §18)

- Game changes selection without a key press; poll state.
- Focus is on a child; the component is on a parent. A reference is on a parent; the target is a child.
- Displayed text differs from stored text (placeholders, format strings, one-frame staleness).
- Hidden or disabled elements still holding text.
- A screen's opening announcement reading every tab and option on it.
- A notification, tooltip or hint that appears on screen and is never read.
- Timers on game time frozen by pause or stretched by game speed.
- Navigation layer: focus moved but the game's hover did not (Enter hits something the player never heard); old hover left armed after a refused hover; the framework's pressed/selected state left armed after a simulated pointer-down; container under a focused object never hovered; silent arrow keys on empty screens; focus left null after an overlay closes; a polled "press Select" wait with no keyboard binding; tutorial text teaching mouse controls; cursor warps triggering edge scrolling.
- MVVM: reading the visual tree instead of the view model; a view model reused by a pooled list item and read for the wrong entry.
