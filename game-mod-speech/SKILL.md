---
name: game-mod-speech
description: Speech for game accessibility mods through Prism: the wrapper, P/Invoke, the 32-bit SpeechHost bridge, never interrupting, the game's own narration, the real-time speech scheduler. Use for anything a mod speaks, its timing, or Prism problems.
---

# Speech through Prism

> Part of the game-mod skills. Load **game-mod-core** first: it holds the rules, the permissions and the map of every section. Numbers such as 10.4 or "section 11" are sections of the base playbook (that map says which skill holds them); "rule N" is a core rule. Each section keeps its number in its heading, so a reference can be found with a search for `## 10.4` or `### 10.4`.

## 8. Speech: Prism

Prism is a C library that abstracts screen readers (NVDA, JAWS, and others) and TTS engines (SAPI, OneCore, …) behind one API and picks the best available backend. It lives at:

```
C:\Users\Nitropc\code\libs\prism\
├── prism-windows-x64\include\prism.h                ← the API. Read it; it is the ground truth.
├── prism-windows-x64\dynamic\release\bin\prism.dll  ← ship this with the mod
└── prism-sdk-v0.18.3\doc\index.html                 ← full manual (conventions, thread safety, backend notes)
```

Two packages are present (`prism-windows-x64` and `prism-sdk-v0.18.3`). Take the header and the DLL **from the same package**. The `tolk.dll` beside it is a Tolk-compatibility shim and is not needed. Windows binaries exist for **x64 and arm64 only** (see 8.3 for 32-bit games). Facts from the header and manual that matter:

- Calling convention is **cdecl**. Strings are **null-terminated UTF-8**; the caller owns them and they only need to outlive the call.
- C `bool` is **1 byte**.
- `prism_init(NULL)` is valid and uses the global backend registry.
- **`PrismConfig` is versioned; mirror it from the header you ship with.** `prism_init(NULL)` sidesteps it. If you pass a config (for the screen reader availability callback), get it from `prism_config_init()` and declare the struct field for field from the *current* `prism.h`: 0.18.3 is `PRISM_CONFIG_VERSION 4`, which appended `availability_baseline_callback` (a pointer) after `availability_auto_power_manage`. `prism_config_init` returns the struct by value and writes its full native size, so a binding copied from an older mod with a shorter struct corrupts memory and `prism_init` later calls a garbage pointer: the game dies before its first frame with an access violation at a tiny address and nothing in the mod log. Whenever Prism is updated, diff `prism.h` (and `prism_version.h`) against your binding before building.
- `prism_registry_create_best(ctx)` returns the highest-priority backend that initializes, **already initialized**; do not call `prism_backend_initialize` on it. The manual recommends `create_best` over `acquire_best` unless you need to share backend state.
- Pointers returned by the library (backend name, error strings) are library-owned: **never free them**. The context and the backend are the two things you *do* release (`prism_backend_free`, then `prism_shutdown`).
- **A backend instance is not thread-safe.** Call it from one thread only.
- `prism_backend_output` = speech + braille where the backend supports both. Check `prism_backend_get_features` for `PRISM_BACKEND_SUPPORTS_OUTPUT` (bit 5) / `SPEAK` (bit 2) / `BRAILLE` (bit 4) / `STOP` (bit 7).
- Most functions return `PrismError`; `0` is `PRISM_OK`. `prism_error_string` gives readable text for the log.

### 8.1 The wrapper (`ScreenReaderOutput`), any engine

- **Initialize**: load `prism.dll` by full path (mod folders are not on the DLL search path), `prism_init`, `prism_registry_create_best`. Log the backend name. Announce "`<Mod>` loaded" so the player knows speech works. Handle "DLL missing" and "wrong bitness" with a clear log message.
- **Speak(text, interrupt = false)**: bail on empty text or missing backend; run the text through the cleanup pipeline (section 14); call `prism_backend_output` if supported, otherwise `prism_backend_speak` (+ `prism_backend_braille` if enabled in the mod's settings). On a non-OK result, log `prism_error_string`, and (rate-limited) free the backend and `create_best` again. That is how the mod recovers when the player starts or restarts their screen reader after the game.
- **One thread**: if any hook can fire off the main thread, enqueue and drain from the per-frame function (or from the snapshot worker, section 7, if that is the thread that owns Prism).
- **Real-time channels**: gameplay messages go through the speech scheduler (13.8) with a channel key, priority and time-to-live, so a stale message is replaced or dropped before it is ever spoken. Menu speech bypasses it.
- **The game's own narration** (rule 24): if the game has menu narration or text-to-speech, the player may run both. Decide per screen with the user whether the mod speaks there (usually where the game's narration is missing or incomplete; a mod setting lets the player choose "mod everywhere"). Never let both read the same focus change. Built-in game TTS typically has no speech-rate control and reads slowly, a top complaint of blind players, so speaking through the player's own screen reader at their rate is worth offering even on screens the game already narrates.
- **Log every spoken line verbatim** ("Spoke: …") behind a debug category. A report of "it read this wrong" is undiagnosable if the log has nothing to match it against.
- **Two entry points**: `Say` for focus echoes and on-demand readouts, `SayEvent`/`LogEvent` for unsolicited announcements (game events, story, popups, screen changes). Only the second is recorded in the Events buffer; recording focus echoes would bury the events under navigation chatter.
- **LogEvent(text)**: append to the Events buffer and to a plain-text event log file next to the mod (overwritten each launch). The file is invaluable for bug reports from blind players.
- **Shutdown**: stop, `prism_backend_free`, `prism_shutdown`.
- Some mod loaders try to load *every* DLL in a mod folder as a managed assembly and choke on a native one. In that case ship `prism.dll` elsewhere (the game root, for example) and load it by full path.

### 8.2 and 8.3: bindings per engine tier

| File | Sections | Read when |
|---|---|---|
| [references/managed-pinvoke.md](references/managed-pinvoke.md) | 8.2 | [managed] The C# P/Invoke declarations, `bool` marshalling, UTF-8 encoding for old Mono runtimes |
| [references/native-and-32bit-bridge.md](references/native-and-32bit-bridge.md) | 8.3 | [native] Direct use from a 64-bit mod; the x64 `SpeechHost.exe` named-pipe bridge for 32-bit games |

## 13.8 Speech timing in real time

Rule 4 stands: the mod does not interrupt the screen reader by default. In real-time play it controls instead what it hands over and when:

- **Mod-side scheduler** in front of the speech wrapper. Each gameplay message has a **channel key** (a newer message on the same key replaces an unsent older one: "left in 50" replaces "left in 100"), a **priority**, and a **time-to-live** (a message that could not be spoken within its TTL is dropped, not spoken late).
- The mod cannot know when the screen reader has finished speaking. Estimate each message's duration from its length and a configurable speech-rate factor, and pace sends so the screen reader's own queue stays short.
- **Terse phrasing in real-time modes**: "left, 50" rather than "turn left in 50 meters"; "grenade, left" rather than "a grenade has landed to your left". Keep the long form in the buffer. Let the verbosity setting choose.
- **Speak in the lulls**: hold normal-priority messages while the action is at its densest and release them when it pauses. The genre skills say where the lulls are.
- Only the urgent channel may interrupt, and only if the player enables it.
- If a message would need to repeat more than about once a second to stay useful, it belongs in a cue.

## Genre additions

The genre skills extend this topic. When the game fits a genre, read these too (the genre wins where it differs).

| Genre | Sections | Read |
|---|---|---|
| rpg | 18 Audio cues and speech timing | [audio-text-config.md](../game-mod-rpg/references/audio-text-config.md) |
| shooter | 6 Speech | [recon-and-architecture.md](../game-mod-shooter/references/recon-and-architecture.md) |
| fighting | 8 Speech | [menus-and-ui.md](../game-mod-fighting/references/menus-and-ui.md) |
| fighting | 14.8 Speech in the fight | [audio-cues.md](../game-mod-fighting/references/audio-cues.md) |
| racing | 8 Speech | [menus-and-ui.md](../game-mod-racing/references/menus-and-ui.md) |
| racing | 14.9 Speech in the race | [audio-cues.md](../game-mod-racing/references/audio-cues.md) |
| racing | 15 Co-driver and spotter | [codriver-spotter.md](../game-mod-racing/references/codriver-spotter.md) |

## Pitfalls (from base §18)

- `interrupt = true` anywhere.
- Prism called from two threads; `bool` marshalled as 4 bytes; wrong-bitness `prism.dll`; freeing library-owned strings.
- Stale real-time speech ("left in 100" spoken after the turn); directions and subtitles talking over each other.
- The 32-bit speech bridge blocking the game's main thread on pipe I/O; orphaned `SpeechHost.exe` after the game exits.
