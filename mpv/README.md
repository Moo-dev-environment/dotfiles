# mpv

**mpv** is a minimal, scriptable, GPU-accelerated media player — plays basically
any video/audio file (and streams, via yt-dlp). It's keyboard-driven and
configured with two plain-text files:

- `mpv.conf` — playback **settings** (video output, scaling, audio, subtitles,
  screenshots, caching, window behaviour).
- `input.conf` — **keybindings**.

Files:

- **Live path:** `~/.config/mpv` → symlink → `mpv/` (this dir)
- **Editing here edits the live config.** Changes apply on the **next** mpv
  launch (mpv reads its config at startup; there's no live reload).
- Open something: `mpv video.mkv`, `mpv https://youtu.be/…`, or open files with
  mpv from your file manager.

## Custom speed controls (the headline feature)

mpv's stock `[` / `]` change speed by ±10% *multiplicatively*. This config
overrides them to clean **additive 0.25× steps**, which is far more predictable:

| Key | Action |
|---|---|
| `]` | speed **+0.25×** (faster) |
| `[` | speed **−0.25×** (slower) |
| `Backspace` | reset to **1.0×** (normal) |

So tapping `]` three times from normal → 1.75×; `[` from there → 1.5×.
Pitch stays natural (no chipmunk voices) because `audio-pitch-correction=yes` is
set in `mpv.conf`.

## Custom volume controls

| Key | Action |
|---|---|
| `↑` | volume up **5 percentage points** |
| `↓` | volume down **5 percentage points** |

These replace mpv's default one-minute seeks on the up/down arrows.
The left/right arrows still seek backward/forward by 5 seconds.

## What `mpv.conf` does (highlights)

It's fully commented — open it to read each line. The important choices:

- **`vo=gpu-next` + high-quality scalers** (`ewa_lanczossharp`, sigmoid
  upscaling, debanding, dithering) → sharp, clean video with no colour banding.
- **`hwdec=auto-safe`** → uses the GPU to decode when safe, saving battery/CPU.
- **`save-position-on-quit=yes`** → reopen a file and it resumes where you left
  off.
- **`keep-open=yes`** → the window pauses on the last frame instead of closing.
- **Subtitles** auto-load (`sub-auto=fuzzy`), with a readable white-on-black
  outline.
- **Screenshots** save lossless PNGs to `~/Pictures/mpv` (default key `s`).
- **Streaming cache** buffers up to 256 MiB ahead and waits for roughly three
  seconds of data before resuming after a stall.
- **`ytdl-format=…1080p…`** → prefers up to 1080p via yt-dlp; streams with
  unknown resolution or the fallback may exceed it.
- **`ytdl-raw-options=no-playlist=`** → plays just the video when a link points
  to both a video and a playlist; standalone playlist links still work.

Keep yt-dlp up to date through your package manager so supported streaming
sites continue to work.

## Handy default keys (not overridden here)

| Key | Action |
|---|---|
| `Space` | play / pause |
| `←` / `→` | seek backward / forward 5s |
| `9` / `0` | volume down / up |
| `m` | mute |
| `f` | fullscreen toggle |
| `s` | screenshot (with subtitles) · `S` without |
| `,` / `.` | step back / forward one frame |
| `<` / `>` | previous / next file in playlist |
| `q` / `Q` | quit and save position with this config |

Press `?` in mpv to see active bindings. Default bindings:
<https://mpv.io/manual/stable/#interactive-control>.

## Customising

- **Change the speed step:** edit the `0.25` values in `input.conf`.
- **Change the volume step:** edit the `5` and `-5` values in `input.conf`.
- **Add a binding:** append `KEY command args` to `input.conf`; use
  `mpv --input-keylist` for key names and `mpv --input-cmdlist` for commands.
- **Lower GPU load** (older hardware): set `scale=bilinear` and `deband=no` in
  `mpv.conf`, or `vo=gpu` instead of `gpu-next`.

## Validate after editing

```bash
# Load this config against a 1-frame synthetic clip with null output;
# any bad option in mpv.conf/input.conf prints an error at startup:
mpv --config-dir=$HOME/.config/mpv --vo=null --ao=null --frames=1 \
    av://lavfi:testsrc 2>&1 | grep -iE 'error|not found|invalid' \
    || echo "config OK"
```

## Reference

- Options (mpv.conf): <https://mpv.io/manual/stable/#options>
- Commands & keys (input.conf): <https://mpv.io/manual/stable/#command-interface>
