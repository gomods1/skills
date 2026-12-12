# Screen and play-mode inventory (base §6)

Part of **game-mod-core**. Numbers are sections of the base playbook (map in game-mod-core); "rule N" is a core rule.

## 6. Phase 4: Screen inventory (mandatory)

Create `SCREENS.md` and enumerate **every** screen, window, overlay and modal. Use independent sources, because each one misses things:

1. **Code**: the screen enum/registry, every subclass of the screen/window base class (decompiled source or the RTTI class list), every class named like `*Screen`, `*Dialog`, `*Popup`, `*Panel`, `*Window`, `*Overlay`, `*UI`.
2. **Assets/data**: scene lists, screen prefabs, UI layout files, dialog resources in the exe.
3. **Runtime**: a temporary logging hook on the screen manager's open/show function, then play: start a game, succeed, fail, open every menu. Log every screen that appears, and **screenshot each one**.

Beware of "screens" that are not screens: a results panel may be a component of the gameplay screen rather than a separate entry. Your state tracking must handle those explicitly. Also beware of things outside the game process: launchers, configuration tools, first-run dialogs, which need their own accessibility check (they are often standard Win32 and already readable).

One row per screen:

| Screen | Class / address | Entry function (verified) | Focus model | Info a sighted player sees | Hover-only / spatial-only info | Status |
|---|---|---|---|---|---|---|
| … | … | … | tier A / B / C, plus any mouse-only interactions on it (drag, right-click, hover, world clicks) | … | … | not started / announced / navigable / verified |

Status definitions:

- **announced**: opening the screen says its name and a one-line orientation.
- **navigable**: every interactive element can be reached by keyboard and reads correctly on focus; every piece of visible information is reachable (spoken when it appears, focus and its details buffer, or a HUD hotkey).
- **verified**: tested in the running game with a screen reader, including the edge cases (empty lists, locked items, disabled buttons, not enough currency, interrupted actions).

Prompts to make sure nothing is forgotten (a checklist of *questions*, not the inventory; the inventory comes from the game): launcher and first-run setup, intro videos and how to skip them, main menu, profile/save/load slots, new-game setup (every choice and creator/editor screen), tutorial, the main gameplay view and **each of its modes** (live, build/edit, buy/shop, map, inventory, character/status panels, relationship/skill/quest/journal panels), context and radial menus, targeting and placement modes, queues and notifications, time and speed controls, random events and their choice dialogs, conversations, shops, crafting/upgrading, success and failure summaries, unlocks and meta progression, encyclopedia/collection, statistics, options (every tab, including key rebinding), pause menu, confirmation dialogs, error dialogs, credits, expansion/DLC/news panels, multiplayer lobbies.

**Play modes** are rows in a second table: every way of playing the game has (for example exploring, sneaking, combat with its own turn, the enemy's turn, targeting and placement, dialogue, trading, building, driving, map travel, cutscenes, loading). Each: what a sighted player perceives, which mod keys and cues exist, its help context, status. The genre skills list the modes their genre usually has.

**The mod is not done while any row of either table is below "verified".**

## Genre additions

The genre skills extend this topic. When the game fits a genre, read these too (the genre wins where it differs).

| Genre | Sections | Read |
|---|---|---|
| roguelike | 2 Screen inventory | [menus-and-ui.md](../../game-mod-roguelike/references/menus-and-ui.md) |
| rpg | 6 Screen and play-mode inventory | [recon-and-architecture.md](../../game-mod-rpg/references/recon-and-architecture.md) |
| shooter | 4 Screen inventory | [recon-and-architecture.md](../../game-mod-shooter/references/recon-and-architecture.md) |
| fighting | 6 Screen and fight-state inventory | [menus-and-ui.md](../../game-mod-fighting/references/menus-and-ui.md) |
| racing | 6 Screen and race-state inventory | [menus-and-ui.md](../../game-mod-racing/references/menus-and-ui.md) |
