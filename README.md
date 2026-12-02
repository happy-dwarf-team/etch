# Etch

[![build](https://github.com/happy-dwarf-team/etch/actions/workflows/build.yml/badge.svg?branch=main)](https://github.com/happy-dwarf-team/etch/actions/workflows/build.yml)
[![VS Code Marketplace](https://img.shields.io/badge/VS%20Code%20Marketplace-Etch-007ACC)](https://marketplace.visualstudio.com/items?itemName=happy-dwarf-team.etch)
[![Open VSX](https://img.shields.io/open-vsx/v/happy-dwarf-team/etch?label=Open%20VSX)](https://open-vsx.org/extension/happy-dwarf-team/etch)
[![License: MIT](https://img.shields.io/github/license/happy-dwarf-team/etch)](LICENSE)

Etch is a Visual Studio Code extension for Europa Universalis IV interface mods. Edit a `.gui` or
`.gfx` file and the preview beside the editor shows the window close to how the game shows it,
within moments. Start the game from Etch, and each file you save is reloaded into it.

Install it from the [VS Code Marketplace](https://marketplace.visualstudio.com/items?itemName=happy-dwarf-team.etch),
[Open VSX](https://open-vsx.org/extension/happy-dwarf-team/etch) or the
[GitHub releases](https://github.com/happy-dwarf-team/etch/releases). The
[docs](https://etch.happydwarf.dev/docs/) explain every feature and setting.

## What you get

- **Preview**: the window your cursor is in, drawn without the game, in one view (such as your
  own province) filled with sample data.
- **Editor help**: a widget outline, warnings in the Problems panel, and a jump from a widget to
  its source line.
- **Live game**: EU4 itself with your mod, beside the editor. Saved files reload into the game's
  own window, pick mode jumps from a widget in the game to its line, a live snapshot copies a
  window's texts and states into the preview, and Run selection runs the selected script in the
  game.

How close the preview is to the game, and at which screen sizes that was measured:
[Accuracy](docs/user/about/accuracy.md).

## Requirements

- Windows (x64), Visual Studio Code 1.100 or later and EU4 1.37.5. The live game needs the Steam
  version.
- Etch ships no game files: it draws with your game's own.

Etch 2 replaced 1.x's game host with the live game. To stay on 1.0.x, see
[Etch 1.x](docs/user/about/etch-1x.md).

## Documentation

- [User docs](docs/user/README.md), published on [etch.happydwarf.dev/docs](https://etch.happydwarf.dev/docs/);
  the [stores' overview](packages/extension/README.md) is the short version.
- [CHANGELOG.md](CHANGELOG.md): what each release changed.
- [CONTRIBUTING.md](CONTRIBUTING.md): how to build and test Etch and its Anvil plugin. The design
  is in [docs/spec](docs/spec), the decisions in [docs/adr](docs/adr), the terms in
  [GLOSSARY.md](GLOSSARY.md).

## Built on Anvil

The live game runs on [Anvil](https://anvil.happydwarf.dev/), the team's plugin loader for EU4,
with [Bellows](https://anvil.happydwarf.dev/plugins/bellows/) for a faster start and
[Tongs](https://anvil.happydwarf.dev/plugins/tongs/) for the widget tree. Etch is a project of the
[Happy Dwarf Team](https://happydwarf.dev/).

## License

MIT, see [LICENSE](LICENSE). Etch is an unofficial community project, not affiliated with or
endorsed by Paradox Interactive.
