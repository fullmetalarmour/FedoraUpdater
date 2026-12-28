# FedoraUpdater

A lightweight graphical update manager for Fedora Linux, written in Haskell using GTK4.

**Convenience without concealment.**

## About

FedoraUpdater provides a simple graphical interface for native Linux update tools while preserving terminal interaction, transparency and user control.

## Features

- Fedora system updates using DNF.
- Flatpak application updates.
- Firmware updates using fwupd.
- Interactive terminal output through Alacritty.
- Modular Haskell architecture.
- Native package management commands.
- Optional automatic terminal closing after update operations.

## Terminal Behavior

Automatic terminal closing is disabled by default.
When enabled, the terminal closes after the update
command exits, including unsuccessful operations.

## Philosophy

FedoraUpdater follows the Intermediate Software philosophy: providing graphical convenience without concealing the underlying system operations.

The application preserves native terminal output and confirmation prompts, allowing users to remain in control of their systems.

## Architecture

The project separates its graphical interface from its underlying update functionality.

| File | Purpose |
|---|---|
| `FedoraUpdater.hs` | GTK4 graphical interface |
| `UpdateCore.hs` | Reusable update functionality |
| `build.sh` | Compilation script |

## Dependencies

### Build dependencies

- GHC
- Haskell gi-gtk4 bindings
- Haskell gi-base bindings (haskell-gi-base)
- Haskell process library
- GTK4

### Runtime dependencies

- Alacritty
- DNF
- Flatpak
- fwupd
- sudo
- Required shared libraries

## Building

```bash
./build.sh
```

## Running

```bash
./fedora-updater
```

## Development status

Version 0.2.0 — Early development.

The application has been successfully compiled and graphically launched on Arch Linux. Native Fedora update operations have not yet been verified.

## Roadmap

- Native Fedora testing.
- Runtime dependency detection.
- Graphical error handling.
- Protection against simultaneous update operations.
- AppImage distribution.
- Further development of reusable update functionality.

## License

BSD 3-Clause License. See the LICENSE file for details.
