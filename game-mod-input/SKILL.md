---
name: game-mod-input
description: Keyboard and gamepad input for game accessibility mods: reading keys, routing by mode, choosing keys, suppressing claimed keys from the game, gamepads and button names. Use when adding hotkeys, fixing double actions or leaking keys, or supporting controllers.
---

# Input: keys, suppression, gamepad

> Part of the game-mod skills. Load **game-mod-core** first: it holds the rules, the permissions and the map of every section. Numbers such as 10.4 or "section 11" are sections of the base playbook (that map says which skill holds them); "rule N" is a core rule. Each section keeps its number in its heading, so a reference can be found with a search for `## 10.4` or `### 10.4`.

## 12. Input

### 12.1 Reading keys

[managed/engine] One `InputInterceptor` reads keys in the per-frame update. [native] Read keys where the game does: subclass or hook the window procedure for `WM_KEYDOWN`/`WM_KEYUP`/`WM_CHAR` (gives you key repeat and text input for free), or hook the DirectInput/raw-input read and inspect the buffer there. `GetAsyncKeyState` polling from your per-frame hook is the simple fallback, but gate it on the game window being in the foreground or the mod will react to typing in other applications.

Route **by mode, in strict priority order**: help browser open, then mod lists (the audio glossary, entity or marker browsers), then Ctrl combos, then targeting/placement mode, then review cursor, then plain hotkeys. Ctrl+arrows therefore always reach the review buffers, in every mode. Every modal mode your mod adds must claim its keys *before* lower layers see them.

Baseline key set (adapt letters to the game; all rebindable in the mod's settings, section 16):

| Key | Action |
|---|---|
| Tab / Shift+Tab, arrows, Home / End, Enter, Backspace, Escape | Navigation: sections, items, levels (10.4); the same on every screen and mode, never mapped to the visual layout |
| F1 | Context help for the current screen, as a browsable list |
| one letter | Re-read the focused item's summary |
| one letter each (gameplay) | The standing HUD information: status/meters, resources, current action/queue, time, whatever this game shows permanently |
| Ctrl+letter | HUD information that must **work on every screen** (money, date/time), so read it from global state, not a per-mode cache |
| Ctrl+arrows | Review buffers; Ctrl+Up after focusing anything reads its details (11.3) |

**No read-all key.** A key that reads every text on the screen is a crutch: it pours out labels, numbers and decorations in whatever order the game draws them, and it lets the mod skip deciding what matters. Instead every stage says what is important by itself: a screen or page announces its name and the one message that matters when it opens; each item says its summary on focus and keeps the rest in its details buffer; information that belongs to no button (a statistics panel, a dialog's message, a run summary) is spoken when it appears and lives in the buffer of the thing that owns it (the open tab for its page's figures, the dialog's first button for its message) or behind a HUD key. If the player would need a read-all to find something, that screen has a gap: fix the screen.

**Keep the key set small (rule 17).** A new hotkey is justified only for HUD information or an action. If what you want to put on a key is a fact about something the player can focus, it is a details line in that thing's buffer instead. Verbosity, cue volumes and every other preference are settings (section 16), never keys.

**Before choosing keys, extract the game's default bindings and list them in `CLAUDE.md`.** Sharing a key with a game action that is inert on most screens is acceptable; never share with one that is disruptive. Do not take keys screen readers need (Insert/CapsLock combos, NumPad when used as the review cursor).

### 12.2 Suppression

When your mod claims a key, the game must not *also* act on it, or the player gets double actions and double announcements. The game's input code usually ignores modifiers, so Ctrl+Up still moves the game's selection.

- Find **every** input path (section 2). Hook each; when a claim is active, return the neutral value and skip the original. [managed] In a Unity game the paths are typically (a) the EventSystem input module (`BaseInput.GetAxisRaw` / `GetButtonDown` for legacy input, or the UI input actions for the new Input System) and (b) the game's own control-mapping dispatcher: prefix-patch each and return `0f` / `false` while a claim is active. [native] In a window-procedure hook, swallow the message; in a DirectInput hook, zero the claimed keys in the returned buffer; for `GetAsyncKeyState`-style polling, hook the import (IAT) for the game module only.
- Suppress only what you claim: arrows while Ctrl is held; arrows + confirm + cancel while a mod modal (help list, review cursor) is open; letters for your Ctrl+letter combos while Ctrl is held; a gamepad chord's buttons while its layer button is held (12.4). Leave unclaimed gamepad input and unclaimed keys alone.
- **Key off physical key state, not your mod's state flags**, for the press that *opens* a mode. Execution order between the game's input handling and yours is not guaranteed.
- In tier B/C games the conflict runs the other way too: keys you use for navigation may be bound to game actions that fire *alongside* your handling. Check the game's bindings for each one, and either suppress the game's handling or make your own action idempotent with it.
- When a mod modal closes on Escape/Enter, latch a `ClosedThisFrame` flag so the same key press does not also reach the game.
- **Mouse-driven camera/edge scrolling**: if the mod warps the cursor (10.4), the game may scroll the view when the cursor touches a window edge. Clamp warps away from edges or suppress edge scrolling.

### 12.3 "Is this screen really in front?"

Mode gates like "plain arrows move the world cursor during gameplay" need a reliable answer to *is the gameplay view frontmost and interactable right now*. Use **the game's own notion of interactability** (whatever its UI manager uses to decide who receives input). Two designs that fail in practice: a **denylist of overlay names** (you will miss one), and **"top of the active-screen stack"** (hidden-but-still-registered screens can sit on top forever). Your own `ScreenStateTracker` is fed by screen *open* hooks and does not see screens close, so treat it as a fallback and hook close/hide where a stale value would hurt.

### 12.4 Gamepad

Many blind players play with a gamepad. If the game supports one, the mod supports it too:

- **Read it the way the game does** (section 2): XInput, Windows.Gaming.Input or GameInput, DirectInput or raw HID (DualSense, DualShock, wheels), SDL, or Steam Input, which turns any pad into a virtual XInput pad and applies only when the game is started through Steam (5.1). Then the mod sees the same device and the same buttons. With Steam Input on, the physical pad may also be visible as raw HID: read one of the two, never both, or one press counts twice.
- **Read without taking**: polling XInput or GameInput is shared and costs the game nothing. Never open a device exclusively (DirectInput exclusive cooperative level, exclusive HID).
- **Menus**: the navigation layer (10.4), the review buffers (11) and help use the same grammar as the keyboard: D-pad = arrows (items), bumpers = Tab and Shift+Tab (sections), A or Cross = Enter, B or Circle = Backspace, and a chord (a layer button held plus another) for the review buffers and help. Where the game's own menus already give a button a meaning, follow the game.
- **Spoken button names follow the pad in the player's hands**: "A, B, X, Y" for Xbox-style pads, "Cross, Circle, Square, Triangle" for PlayStation pads, detected from the device (or from the controller type Steam Input reports). Controller wording in the game's prompts is rewritten to match that pad (10.4, 14), not turned into keyboard keys. Help and the README list the gamepad layout next to the keyboard one; whichever device the player used last decides which one help speaks first.
- **Haptics**: never write the controller's rumble while the game drives it. A mod vibration replaces the game's motor values and destroys that channel. A mod haptic cue is acceptable only on a motor the game never uses (verified in the running game), chosen with the user, and off by default.

## Genre additions

The genre skills extend this topic. When the game fits a genre, read these too (the genre wins where it differs).

| Genre | Sections | Read |
|---|---|---|
| roguelike | 6 Input | [menus-and-ui.md](../game-mod-roguelike/references/menus-and-ui.md) |
| rpg | 11 Input | [menus-and-input.md](../game-mod-rpg/references/menus-and-input.md) |
| shooter | 8 Input | [buffers-and-input.md](../game-mod-shooter/references/buffers-and-input.md) |
| fighting | 12 Input | [input.md](../game-mod-fighting/references/input.md) |
| racing | 12 Input | [input-and-gamepad.md](../game-mod-racing/references/input-and-gamepad.md) |

## Pitfalls (from base §18)

- "Screens" that are really panels inside another screen; screens that stay registered after they hide.
- State tracker that only sees opens, never closes.
- Modifier keys ignored by the game's input layer; keys processed twice.
- The key that opens a mod mode racing the game's own handling of the same key.
