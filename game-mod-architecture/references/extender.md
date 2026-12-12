# [extender] Script extenders and split-runtime mods (base §7.3, §9.3)

Part of **game-mod-architecture**. Numbers are sections of the base playbook (map in game-mod-core); "rule N" is a core rule.

## 7.3 [extender] Getting in through a script extender, and split-runtime mods

The mod loads through the extender's own loader and script folder, the way its other mods do. When the gameplay-facing part must be written in the extender's scripting language (which usually cannot load native libraries or play audio), the mod has two halves:

- a **script half** (Lua or similar) that reads game state, subscribes to events, handles keys and issues commands;
- a **native bridge** (a small DLL loaded by a community native loader or a proxy DLL) that owns Prism and the audio engine.

Between them, a **one-way message channel** (script → native) with a tiny line protocol (`say <interrupt> <channel> <ttl> <text>`, `cue <name> <x> <y> <z>`, `listener <x> <y> <z> <yaw>`, `stop`). Find the lowest-latency channel the sandbox allows (a file write the native side intercepts or watches, a log/print sink the native side hooks, a shared memory region if the extender offers one) and **measure** its latency and failure modes before building on it. Keep the channel behind one interface on both sides so it can be replaced when the extender changes.

Frameworks the player installs themselves (the extender, its loader) are linked from the README, not redistributed unless their licenses allow it.

## 9.3 [extender] Scripting events

Subscribe by event name; check at startup that each event exists and log if it does not; wrap every callback (`pcall` or the language's equivalent). Record verified scripting calls and events in `PATCH_TARGETS.md` with the game build and extender version they were verified on.
