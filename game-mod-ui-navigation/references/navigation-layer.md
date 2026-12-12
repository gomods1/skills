# Keyboard navigation layer, part 1: structure, handlers and key grammar (base §10.4)

Part of **game-mod-ui-navigation**. Numbers are sections of the base playbook (map in game-mod-core); "rule N" is a core rule.

## 10.4 Writing a keyboard navigation layer (tier B and C games)

Some games cannot be made accessible by *reading* focus, because there is no keyboard focus to read: the game is played with a mouse (hover, click, right-click, drag and drop, clicking in a world view). Then the mod must **own navigation**: decide what is focusable, move focus with the arrows, keep the game's own pointer state consistent with that focus, and activate things the way a mouse would. This is the largest single piece of work in such a mod, and every item below comes from a bug that shipped at least once. API names are Unity's where an example is needed; the behavior is universal.

### Reuse the game's navigation system if one exists (tier B)

If the game supports a controller, it almost certainly has its own registry of navigable items (grouped in layers for popups, with a "current item" and a "set current item" method). **Drive that system instead of building a parallel one**:

- The game already maintains the item list, enables and disables items as panels open, and scopes them to the active layer/popup. Your `GetItems()` is "the game's available items, filtered and sorted".
- Setting the game's current item gives you its highlight visuals, scrolling-into-view and sounds for free, which also keeps the mod usable by low-vision players and testable by sighted ones.
- The game may only process its navigation in **controller mode** and clear the current item whenever it thinks the mouse is in use. Find that flag and force controller mode whenever you move focus.
- Watch the game's **active navigation layer**. A change means a popup or panel opened inside the same screen: reset focus tracking, re-announce, and let the handler react.

Only in tier C (nothing to reuse) do you build your own registry: `FocusableItem` (label provider, activate action, optional adjust action, anchor position), `FocusContext` (items and ordering for one screen or modal, stackable for popups), `VirtualFocusManager` (current context, movement, activation). In a custom toolkit, `GetItems()` is a walk of the live widget tree from the active window's root, which is why section 4.5 asks for the widget model. Draw a visible focus indicator if you can.

### Per-screen handlers with a generic fallback

When the mod owns navigation, organise it as one **handler object per screen** with `OnEnter` / `OnUpdate` / `OnExit`, and a router that picks the active handler every frame **from game state, not from hooks**: the active screen or window; overlays that open on top without changing it (check these first, in stacking order); flags such as "paused".

- One handler may serve several closely related screens or modes.
- **Register a generic fallback handler** for every screen with no dedicated handler: it names the screen and offers default arrow navigation over whatever is focusable. A screen nobody wrote a handler for must degrade to "clumsy", never to "dead keyboard". It also tells you, through the log, which screens still need a real handler.

A `NavigableScreenHandler` base class runs the standard loop each frame:

1. **Announce the screen once the UI has settled**: `TryAnnounceScreen()` returns false to retry while content is still loading. Add a **timeout** that speaks the plain screen name anyway; a precondition that never becomes true must not leave the screen unnamed forever. The announcement is the screen's name, any message it is showing (dialog text, a notification, a hint), then the focused item; **never the list of its tabs, options or controls** (rule 20). An options screen opens as "Options, Audio tab. Master volume, slider, 80", not as every setting on every tab.
2. Detect navigation-layer changes.
3. Ignore input for a short grace period after entry (a few hundred milliseconds), so the key press that opened the screen does not also act inside it.
4. **Route input through a priority chain**: blocking cinematics/overlays, then help or tutorial popups, then inspect/detail views, then inventory-style overlays, then the handler's own `HandleInput()`. Each stage returns true when it owns the keys this frame.
5. Pump any pending refocus request (below).
6. Announce the focused item if it changed.

Virtual hooks keep handlers small: `GetItems()`, `Navigate(dir)`, `Confirm()`, `DefaultFocusItem()`, `GetItemDescription(item)`, `ShouldAnnounceFocus(item)`, `SuppressFocusAnnouncements`, `OnNavigationLayerChanged(layer)`.

Use **real (unscaled) time** for every timer in this layer. Pause menus and game-speed controls stop or stretch game time, and timers built on it simply freeze.

### Collecting and ordering items

- **Collect**: controls with a real activation or value-change handler (buttons, sliders, toggles, dropdowns, tabs), plus game objects that are meaningful to inspect.
- **Skip**: inactive objects, objects whose parent panel is hidden or non-interactable, decorative elements, and internal containers.
- **Group and order by meaning, never by the screen's layout.** A screen reader user moves through an application by its structure, not by where things are drawn, so the navigation is a ring of **sections** (a tab bar, a list, a grid, a group of buttons, a form, a dialog's message and its answers, a HUD panel) holding **items**, some of which open deeper **levels** (a category's contents, a sub-menu). Take the sections from the game's own structure: the container, list or tab bar that holds a control, the game's data model, the panel it belongs to. Never decide what belongs together, or the order of sections, from x/y coordinates: a flat list sorted top to bottom and left to right interleaves unrelated things that happen to share a row (a menu button, then a promotional card beside it, then the next menu button) and hides every group. Order sections by meaning: the screen's main content and main action first, a tab bar before the page it controls, filters before the list they filter, global toolbars and trays last. Inside a section take the order from the game as well: the container's child order, its layout group, the data list behind it. Coordinates are a last resort for the items of one hand-placed section whose child order means nothing (write that down in `SCREENS.md`), with a stable tie-break (an insertion index); they never decide a group, never cross a section's boundary, and never drive the arrows ("move to whatever is drawn above"). **Checklist for every screen**: (1) the first focus is the main content or the tutorial's target; (2) walking down from it reaches the screen's main action without passing unrelated controls; (3) a control that acts on an item (play, select, buy, upgrade, difficulty) sits right after that item or is where Enter on the item lands; (4) close / back is last; (5) text a sighted player reads around the item is in its announcement or details, not scattered as separate stops; (6) scrolled-out items of a list are in the list (scroll them into view on focus) instead of missing because nothing is drawn there.
- **One key grammar everywhere**, for the game's screens and the mod's own panels alike: Tab / Shift+Tab the next / previous section (wraps); Up / Down the previous / next item of the section (no wrap); Left / Right the cells of a grid (Up / Down then move a row) or the value of a focused slider or drop-down, and otherwise the same as Up / Down; Home / End the first / last item of the section; Enter activates, and on a tab, a category or anything that opens more, focus moves into what it opened; Backspace goes up one level; Escape goes up a level, then closes. Entering a section says its name and size first ("Products, 12 items. Mission chair, 120"); moving inside says the item only; the position ("3 of 12") goes to the details buffer. In a long list (a roster, a catalog, a save list), typing a letter jumps to the next item whose name starts with it (repeat to cycle), as in Windows lists; letters a screen already uses as mod hotkeys keep their hotkey, and a screen full of letter hotkeys puts the same search behind one find key. Never give the same idea different keys in different modes (the next group on Up / Down in one panel, Left / Right in another, Shift+PageDown in a third): the player cannot learn that. New features add sections or items to this model; they never invent their own keys for moving. The one exception is a **spatial tool** whose task is a place (a build cursor on a grid, placing an object, a world or map cursor, aiming): there the arrows move in space, the tool's list of targets goes on Tab / Shift+Tab, and a bigger unit (a floor, a room) on PageUp / PageDown.
- **Never answer a key press with silence.** Nothing focusable: say so ("nothing to navigate here"). At the end of a list: say "first item" / "last item" or repeat the item. A silent arrow key is indistinguishable from a broken mod.
- **Hold-to-repeat**: fire on the first press, then after an initial delay, then at a repeat rate. While Ctrl is held the arrows belong to the review buffers and the real focus must not move.
- **Text-field guard**: while a text input has focus (naming something, a console), all letter hotkeys are inactive.

### Virtual rows

Pages often contain content with **no navigable item at all**: statistics, logs, lists, lore entries. Build virtual rows (spoken text, an optional activate action, an anchor position) and merge them into the section they belong to (a block of statistics is a section of its own; a line of text beside a list joins that list's section), skipping any entry that already has a real item so nothing is read twice.

- While focus sits on a virtual row, **clear the game's hover** so a game-side select cannot click a leftover object.
- Games render tables as a few large text blocks (a names column and a parallel values column). Split the blocks and re-pair the lines into one row per entry.

### Focus recovery and quiet periods

- Overlays that close often leave the game with **no focus at all**. Provide `RequestRefocus()`: for about a second, wait until the default item is available again (the close animation may still own the layer, and focusing too early just nulls the selection again), then focus it and force a fresh announcement.
- The game moves focus by itself while it resolves actions. Track those changes **silently** (`SuppressFocusAnnouncements`) so focus chatter does not bury event narration.
- Offer `SuppressFocusFor(seconds)` so an important announcement is not immediately talked over by the focus echo that follows it.
- Some items are destinations rather than places to browse; `ShouldAnnounceFocus(item)` lets a handler keep them silent.

### Controls announce role, value and how to change it

| Control | Announcement | Keys |
|---|---|---|
| Button | label | Enter |
| Slider | label, "slider", value | Left/Right adjust by the game's own step (or 5-10% of the range); speak the new value |
| Toggle | label, "checkbox", checked / unchecked | Enter flips; speak the new state |
| Dropdown / selector | label, current choice | Left/Right cycle; speak the new choice |
| Tabs | label, "tab", selected state | Enter opens the tab's content; a back key returns to the tab list |
| Text field | label, "edit", current text | Enter starts editing; typed characters echo; Enter/Escape finish |

Label resolution order for unlabeled controls: the game's localization component or string ID, then a parent's title or label, then tooltip text, then the hand-written name map (10.2), then the cleaned internal name.

Continued in [mouse-emulation.md](mouse-emulation.md): focus and hover, activation, drag and drop, polled waits, mouse wording.
