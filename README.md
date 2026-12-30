# Doom Emacs Config

Unified Doom Emacs configuration for macOS, Linux, Windows, and Android/Termux.

The config uses runtime platform detection in `config.el`, then loads a small platform overlay from `platforms/`. The goal is one branch and one shared config instead of separate branch-per-platform copies.

## File Structure

| Path | Purpose |
|------|---------|
| `config.el` | Shared Doom config, common UI, behavior, key chords, functions, and file associations |
| `platforms/macos.el` | macOS-only paths, server startup, scrolling, toolbar, and font size |
| `platforms/linux.el` | Linux-only server startup, touchpad scrolling, toolbar, and font size |
| `platforms/windows.el` | Windows server startup, scrolling, toolbar, and installed-font choices |
| `platforms/android.el` | Android/Termux server socket, touch keyboard, DOCX/PDF setup, scrolling, and font size |
| `platforms/keybindings-macos.el` | macOS keybinding format and vterm paste source |
| `platforms/keybindings-linux.el` | Linux keybinding format, universal copy and paste keys, and vterm paste source |
| `platforms/keybindings-windows.el` | Linux-style keybinding format with the native Windows clipboard |
| `platforms/keybindings-android.el` | Android keybinding format, extra hardware keys, and vterm paste source |
| `init.el` | Doom module superset used by all platforms |
| `packages.el` | Package superset used by all platforms |
| `custom.el` | Emacs Customize output; do not edit manually |
| `early-init.el` | Android Termux PATH/DOOMDIR bootstrap snippet |
| `ANDROID-SETUP.md` | Android setup guide |
| `fonts/NotoSansJP-TTF.ttf` | Android-compatible CJK fallback font |

## Platform Detection

`config.el` sets `my/platform` to:

| Platform | Detection |
|----------|-----------|
| `macos` | `system-type` is `darwin` |
| `android` | `system-type` is `gnu/linux` and Termux markers are present |
| `linux` | other `gnu/linux` systems |
| `windows` | `system-type` is `windows-nt` |

Each platform file sets `my/font-size` before the common font config runs. Android also sets `my/line-spacing` to `0`; other platforms use the common default of `3`.

## Keybindings

Common binding actions and installation code live in `config.el`. Platform files only declare key string formats, extra key strings, and vterm paste sources.

| Platform | System modifier bindings |
|----------|--------------------------|
| macOS | `s-` prefix, matching Command-style shortcuts |
| Linux | `C-c` prefix |
| Windows | `C-c` prefix, matching Linux bindings |
| Android | `A-` prefix plus `<Back>` and `<Reload>` hardware keys |

Clipboard integration keeps `select-enable-clipboard` disabled, so the Emacs kill ring remains separate from the system clipboard. Use platform bindings such as `s-c`/`s-v` on macOS, `C-c c`/`C-c v` on Linux and Windows (Linux also has `C-<insert>`/`S-<insert>`), or `A-c`/`A-v` on Android for system clipboard operations.

## Editing Guidance

Put shared behavior in `config.el`. Put OS-specific behavior in `platforms/<platform>.el`. Put only platform-specific key strings and clipboard source details in `platforms/keybindings-<platform>.el`.

Changes to `config.el` can usually be reloaded in Emacs. Changes to `init.el` or `packages.el` require:

```bash
doom sync
```

Then restart Emacs.

## Shell Integration

The `e` and `ec` commands are shell aliases managed outside this repo.

```bash
alias e='emacsclient -n -a "emacs"'
alias ec='emacsclient -n -c -a "emacs"'
```

They currently live in `~/.bash_profile`.

### Windows native compilation

The official Emacs 30.2 Windows build can compile packages natively when a
matching GCC/libgccjit runtime is available before Emacs starts.  With MSYS2,
add `C:\msys64\mingw64\bin` to the user PATH, then restart Emacs.  Verify both
loading and compilation with `(native-comp-available-p)` and an actual
`native-compile` smoke test; detection alone is not sufficient.

## Tests

Run the ERT test suite with:

```bash
emacs --batch -l ert -l test-config.el -f ert-run-tests-batch-and-exit
```
