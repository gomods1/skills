# Fighting games and boxing/MMA sims: text pipeline, keywords, localization

Part of **game-mod-fighting**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 20. Text pipeline, keywords, localization (additions to base §14)

In base §14's cleanup function, inline glyph tags turn into words (directions, buttons, "hold", meter icons, attack-property icons) through the notation converter (15.2) in the player's chosen style, and controller wording is rewritten (10.4).

**Numbers**: health as percent (or the game's own unit if it shows one), frame advantage with sign ("minus 14", "plus 3"), damage as the game shows it.

**Localization**: the mod's own strings (base §14) also include band names, cue names, notation words per style, rewritten controller wording and fight speech phrasing; terse fight lines like "12 hits, 34" use format strings with named placeholders too. The fighting game vocabulary (poke, footsies, punish, crossup, okizeme) is the player's language: use it, translate it the way each language's community does, and explain each term once in the glossary.

- Testing every language in the running game (base §14) includes plural forms ("1 hit", "12 hits"), notation glyph words (15.2), and controller-wording rewrite patterns (10.4) that only match English.

**Keyword glossary** sources (base §14): tutorials, the move list legend, the game's glossary.
