# Racing games: configuration, text pipeline, localization

Part of **game-mod-racing**. Plain section numbers point into this genre skill (map in its SKILL.md); "base §N" points into the base skills and "core rule N" to the rules (map and rules in game-mod-core).

## 19. Configuration (additions to base §16)

Racing settings: cue families, volumes and presets, the Steering Guide (direction, look-ahead, sensitivity and the rest of 14.5, per device), reaction time and lead times, severity scale and wording, units (meters or feet, km/h or mph), verbosity per channel, co-driver timing, speech-on-straights threshold, spotter range, key bindings (keyboard, gamepad, wheel), assists (each off by default), the "mod everywhere" narration switch.

- The mod's tab in the game's options sits next to the game's audio and accessibility tabs.
- Cue settings play a preview as the value changes (14.8). Settings that matter mid-race (verbosity, cue families, presets) are reachable from the pause menu.
- Key and gamepad bindings are rebound here, with the same check against the game's keyboard and controller bindings as 12.1 and 12.4. The whole settings screen works from the gamepad.

## 20. Text pipeline, keywords, localization (additions to base §14)

In the cleanup function, inline glyph tags include button icons, currency and unit symbols and class badges, and the rewrite step rewrites controller wording (10.4).

**Numbers**: race gaps in seconds with one decimal ("plus 1.2"), lap times as minutes, seconds and tenths or thousandths as the player chooses ("1 34.512"), speeds and distances in the player's units, positions as "P5" or "5th" as set in the mod's settings, deltas with sign.

**Localization**: prefer the game's own display strings for cars, tracks, corners and events over assembling them. The mod's own strings include corner severity words and modifiers, co-driver and spotter calls, cue names and rewritten controller wording. The racing vocabulary (apex, turn-in, lift, trail braking, understeer, oversteer, draft, box) is the player's language: use it, and explain each term once in the glossary.

- **Co-driver and spotter calls are mod strings too**: translate the severity scale, the modifiers ("tightens", "don't cut") and the spotter calls ("car left", "clear") into the racing and rally vocabulary each language actually uses; where the game has its own co-driver, match its words in that language. Keep calls short in every language: a call that finishes before turn-in in English may not in another (14.9, 15.1).
