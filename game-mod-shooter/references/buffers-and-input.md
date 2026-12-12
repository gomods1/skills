# Real-time 3D action: review buffers and input

Part of **game-mod-shooter**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 7. Review buffers (additions to base §11)

In the details buffer (base §11.1), a weapon in a shop or loadout says its name and price on focus; Ctrl+Up reads its damage, the next Ctrl+Up its fire rate, then range, magazine size and so on. A vehicle in a garage works the same way.

base §11.3's default buffer shape, for action games:

- Focus-fed, besides **UI** and **Events**: **Combat** (the raw per-event lines: hits, kills, damage taken with direction, weapon events; high volume, so the coalesced announcements go through `LogEvent` to Events and the raw lines stay here), **Directions** (every navigation instruction spoken, so a missed one can be re-read), **Story** (subtitles, dialogue, objective text, mission results), **Prompts** (context prompts and help text, newest first), and one buffer per inspectable object type (**Weapon**, **Vehicle**, **Item**).
- Gameplay-only, refresher-driven: the standing state a sighted player reads off the HUD and the minimap (**Status**: health, armor, weapon, ammo, wanted level, money, time; **Vehicle**: speed, damage, gear; **Nearby**: the closest entities by category with distance and direction; **Markers**: the map markers by distance; **Objective**: the current objective and distance to it).

## 8. Input (additions to base §12)

### 8.1 Reading keys (additions to base §12.1)

base §12.1's routing order applies; here the mod lists are the audio glossary and the entity/marker browser, and the review cursor is the map review cursor. While a mod list is open in gameplay, the world keeps running: say so in its help, and consider offering the game's pause as part of opening it.

Gameplay keys specific to real-time 3D games (sections 9 to 13), in addition to base §12.1's baseline key set:

| Key | Action |
|---|---|
| status keys | Health/armor, weapon and ammo, wanted/alert state, location (zone, street, interior, facing), vehicle status |
| objective | Repeat current objective with distance and direction to it |
| navigation target | Announce the current guidance target; cycle target source (objective, waypoint, last scanned, nearest of a category) |
| face target | Turn the camera toward the next path point or current target (an action, core rule 7) |
| camera snap | Turn the camera by fixed steps (45°, 90°, 180°) and to compass directions, announcing the new facing |
| scan | Enhanced-listen style scan (11.5); modifiers or separate keys per category |
| browser | Open the nearby-entity / marker browser (lists, 11.5) |
| target cycle | Next / previous hostile (12.2) |
| silence cues | Silence all cues at once and bring them back (a momentary action, not saved; which cue families are on is a setting, section 16) |
| autopilot | Start/stop walk or drive to the guidance target, if enabled (11.3, 13.3) |

**Keep the key set small** (base §12.1): a weapon's statistics in a shop, a vehicle's figures in a garage and what a perk does are details lines in that thing's buffer; cue families and volumes, direction style and assists are settings (section 16), never keys.

**Before choosing keys** (base §12.1): action games bind most of the keyboard (movement, weapons, vehicle controls, phone, camera), so free keys are scarce: use a small set of keys the game leaves unbound, or one modifier held as a layer. Sharing a key with a game action that is inert in the current mode is acceptable (a vehicle-only key reused on foot); never share with one that is disruptive (fire, jump, enter vehicle).

**Controllers** (base §12.4): many blind players of action games use a gamepad. Every mod function should be bindable to a gamepad chord (a held button plus the d-pad or a face button), read through the game's own input layer or XInput. Suppressing the chord's buttons from the game while the layer button is held is part of suppression (base §12.2, section 8.2).

**Camera without a mouse**: mouse-look is precise for sighted players and nearly useless without visual feedback. Give the keyboard fixed-step camera turns, "face north/east/south/west", "turn around", and "face target", all through the game's camera heading setter, each speaking the resulting facing. Continuous turning with a key should play a detent tick every 45° (or on crossing the path direction, 11.3).

### 8.2 Suppression (additions to base §12.2)

- **Never suppress held movement, aim or throttle input by accident.** Action games read held keys every frame; a suppression that leaks onto W or the accelerator stops the character or the car with no explanation. Suppress per key, only on the frames a claim is active, and release the claim on key-up even if the mod's state changed in between.
- Mod keys used during combat or driving should be claimable without releasing movement keys (modifier layers must not require moving the hand off the movement cluster, or offer a gamepad chord).
