# Keyboard navigation layer, part 2: mouse emulation (base §10.4)

Part of **game-mod-ui-navigation**. Numbers are sections of the base playbook (map in game-mod-core); "rule N" is a core rule.

Second half of base §10.4 (first half: [navigation-layer.md](navigation-layer.md)). The bugs here are the ones where the item the player heard is not the item the game acts on.

## Focus is hover is the armed target

The most dangerous class of bug in a navigation layer: **the item the player heard is not the item the game will act on.** Mouse-driven games act on whatever is *hovered* when the select input fires. If focus moves but the game's hover does not follow, Enter activates something the player never heard: a button behind the open menu, the previously focused object, a leftover tab.

- After every focus move, push the game's hover state onto the focused item. Make this idempotent and call it freely.
- **Unhover the old object first, then hover the new one.** If the game then refuses the new hover (not a legal target), the previous target must not stay armed. Clearing first makes a refused hover **fail closed**. Game event systems often send pointer-enter to the new object without pointer-exit on the old one, so do the exit yourself.
- In a tier B game, after every mod-driven focus move, verify that the game's own cursor actually moved.
- If the focused item has nothing to hover, **clear** the stale hover.
- **Clear the UI framework's own "selected/pressed" state** after any simulated pointer-down. [Unity] uGUI marks the pressed `Button` as selected, and Submit then re-clicks that old button on every later Enter, invisibly. If you do not use uGUI selection for navigation, keep it empty (except while a text field is being edited).
- **A real mouse hovers everything under the cursor**: the object, the slot or tile beneath it *and* the container behind it. If the game's logic reads a hovered slot or container, mirror the focus onto those as well, through the game's own hover methods so its legality gates still apply. A single hover call reaches only the first handler it finds.
- The game also moves focus on its own. Re-sync the hover when you *describe* the focused item, not only when you move it.
- If the only way to hover is to **move the real mouse cursor** (the game polls cursor position), do it deliberately: warp the cursor to the item's screen rectangle center, and treat "window lost focus" and "user moved the mouse" as events that invalidate the armed target.

## Activation ladder

Try these in order and use the first that works for that kind of object:

1. **The game's own handler** for the action (the function a click ultimately reaches). Best option: sounds, validation and side effects all run.
2. **A simulated pointer sequence** delivered to the widget: pointer-down now, pointer-up and click **on the next frame**. Many buttons need the full sequence, and same-frame down+up is often ignored. [Unity] `ExecuteEvents.ExecuteHierarchy` with `pointerDownHandler` now, then `pointerUpHandler` and `pointerClickHandler` on the next frame (a coroutine).
3. **The object's press/release path**, for objects that only track hover and rely on a global "select" input while hovered. Mirror what the game's own update loop does: set the hovered entity, press now, release next frame, and check on release that the game's own input polling has not already released it, so the action never fires twice.
4. **Synthetic OS input at a screen position** (warp cursor, `SendInput` click). Last resort: it breaks when the window moves, loses focus or scales, and cannot work while the player is alt-tabbed.

**Ask before pressing.** If the game can refuse an action (a tutorial gate, an illegal choice, not enough money), call its validation first and **speak the refusal**, including the game's prompt text when there is one. The game's own refusal feedback is usually a visual shake or a sound with no words.

## Drag and drop becomes pick up and place

Re-express dragging as a two-step keyboard action built on the game's own drag state:

- **Enter picks up** the focused object (put the game into its real "dragging this entity" state).
- Arrows move across the possible destinations. While something is held, the focus description switches to a **target-aware** form: position, the occupant, and an explicit **"not a valid target"** whenever the game would refuse the drop. Ask the game's own legality check (the same call its release code makes); do not reimplement the rules.
- Focus may still rest on illegal destinations, because browsing them is how the player learns the layout. They must be *labelled*, or the object ends up somewhere the player never chose.
- **Enter places** (run the game's release path against the mirrored hover). **Escape cancels** and returns the object.
- Actions that need no target should execute from anywhere without demanding a destination.

Right-click and hover-to-inspect map to a dedicated **inspect key** that opens the game's own inspect view when it has one (then route input to that view while it is open). Where the game has no inspect view, there is no key: the details are already in the focused thing's buffer under Ctrl+Up (rule 17). **Context menus and radial menus** that appear at the cursor become plain vertical lists: read the options from the menu object, arrows move, Enter chooses, Escape dismisses; nested levels push and pop.

## Polled waits and blocking overlays

- **Polled input waits**: cinematics and reveal sequences that spin on "is Select pressed?" where that action is bound only to mouse or gamepad. A keyboard player is hard-stuck there. Fix it with a small simulator: hook the game's single input-poll function so that, for a **two-frame armed window**, it reports the action as pressed. Arm it only from code that knows the game is waiting, **clear all hover state first** (a true "select" also clicks whatever is hovered), and respect the game's own input-disabled flag.
- **Blocking overlays that are not screens** (full-screen sequences layered over the active screen): a watcher detects them cheaply (a shared visual marker first, throttled object searches second) and **owns the keyboard while they run**. Enter answers the prompt; arrows are swallowed so they cannot drive the invisible screen underneath.
- **Videos**: announce "video playing, press X to skip", and make sure X works.

## Rewrite the game's mouse and controller wording

Tutorials and help popups teach mouse controls ("right click the item", "drag it onto the slot"). Read verbatim, they teach a blind player controls they do not have. Add a text pass that rewrites them into the mod's model: "right click" becomes the inspect key, "click" becomes Enter, "drag X onto Y" becomes "select X and place it on Y" (keep the verb form: "dragging" becomes "selecting … and placing"), and append a one-line keyboard how-to whenever a drag sentence was rewritten. Prompts and button glyphs written for a controller ("press A", a glyph tag) become the player's actual keys, or the button names of the pad in their hands when they play with one (12.4). Bound each pattern by sentence punctuation so a stray "to" in a later sentence cannot swallow text, and do it **per supported language**.
