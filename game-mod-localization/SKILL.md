---
name: game-mod-localization
description: Text cleanup and localization for game accessibility mods: markup, icon tags, glyphs, leaked keys, placeholders, encodings, mouse wording, mod strings in every language the game supports. Use when speech contains junk or when translating a mod.
---

# Text pipeline, keywords, localization

> Part of the game-mod skills. Load **game-mod-core** first: it holds the rules, the permissions and the map of every section. Numbers such as 10.4 or "section 11" are sections of the base playbook (that map says which skill holds them); "rule N" is a core rule. Each section keeps its number in its heading, so a reference can be found with a search for `## 10.4` or `### 10.4`.

Rule 19: a release ships the mod's strings in every language the game supports.

## 14. Text pipeline, keywords, localization

All speech passes through one cleanup function:

1. Decode correctly: know the game's string encoding (UTF-16, UTF-8, a legacy code page per language) and convert once, at the boundary.
2. Convert inline icon tags and control codes to words, using the icon list from the asset export. Controller button glyphs become the player's actual keys, or the button names of the pad they hold (12.4).
3. Strip markup (rich text tags, color codes, the game's own escape sequences).
4. Resolve leaked localization keys and unexpanded format placeholders (detect the game's pattern; localize or fill them; never speak `%s` or `{0}`).
5. Rewrite mouse and controller wording into the mod's keyboard model (end of 10.4).
6. Collapse whitespace; drop empty results.

A `SplitIntoSpeechItems(text)` helper (sentence and line boundaries) turns any long text into buffer items and help entries.

**Localization**: find the game's single "get string" entry point and wrap it in `TryLocalize(keyOrId)`. Prefer asking the game for the final display string of an object (`GetName()`-style accessors) over assembling it yourself: try `GetName()` / `GetDescription()` first; if the result still looks like a key, fetch the key getter and localize it; fall back to a cleaned type name. Your mod's *own* strings (announcements, role words such as "slider" and "checkbox", help text, hints, settings labels, the glossary, rewritten mouse wording) are centralized in one table from day one, keyed, with English as the fallback, and never concatenated from fragments in code (word order differs between languages; use format strings with named placeholders).

- **Every language the game supports, not one** (rule 19). List the game's languages in `CLAUDE.md` during recon (from its language setting and its string tables). Developing in English only is fine; **releasing is not**: a release ships the mod's table translated into every one of those languages.
- **Follow the game's language setting**, read at startup and again whenever it changes; the mod's settings may offer an override, never a requirement. If the game separates text and voice language, follow the text language.
- Test every language at least once in the running game before release: strings that overflow, encodings that break, plural forms, units and number formats, and rewrite patterns (10.4) that only match English.
- A missing key in a language falls back to English **and logs a warning**; the release check fails if any language has missing keys.

**KeywordManager**: build the glossary of mechanics **from the game's own strings at runtime** (tooltips, encyclopedia, status descriptions) so it stays correct across languages and patches. Hardcode a small fallback dictionary only for mechanics the game never explains in text, which in older games can be most of them: then the glossary is original writing, and it goes through the same localization table.

## Genre additions

The genre skills extend this topic. When the game fits a genre, read these too (the genre wins where it differs).

| Genre | Sections | Read |
|---|---|---|
| roguelike | 8 Text pipeline, keywords, localization | [menus-and-ui.md](../game-mod-roguelike/references/menus-and-ui.md) |
| rpg | 19 Text pipeline, keywords, localization | [audio-text-config.md](../game-mod-rpg/references/audio-text-config.md) |
| shooter | 14 Text pipeline, keywords, localization | [text-help-config.md](../game-mod-shooter/references/text-help-config.md) |
| fighting | 20 Text pipeline, keywords, localization | [text-localization.md](../game-mod-fighting/references/text-localization.md) |
| racing | 20 Text pipeline, keywords, localization | [config-and-text.md](../game-mod-racing/references/config-and-text.md) |

## Pitfalls (from base §18)

- Mod strings only in English at release; strings concatenated from fragments; a rewrite pattern that only matches English.
- Assuming strings are UTF-8 or UTF-16 when the game uses a legacy code page (breaks on the first accented character or non-English install).
