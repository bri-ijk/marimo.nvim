# marimo.nvim

Run and sync [Marimo](https://marimo.io) notebooks from Neovim.

## Requirements

- [Marimo](https://marimo.io): `pip install marimo`
- [websocat](https://github.com/vi/websocat): install with `cargo install websocat`, `brew install websocat` (or download a [release binary](https://github.com/vi/websocat/releases))

## Installation

With [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  'bri-ijk/marimo.nvim',
  opts = {},
}
```

## Start a notebook

Open a Marimo `.py` file, then run:

```vim
:MarimoStart
```

The plugin launches `marimo edit` for the file and attaches Neovim to the server, while (optionally) opening the notebook in your browser. Marimo watches the file and reloads it when you save.

- To connect to a server you started yourself, use `:MarimoAttach` instead.

Default keymaps include `<localleader>rf` to start Marimo and `<localleader>s` to run the cell under the cursor. Pressing Enter also runs the current cell by default; disable that with `enter_to_run = false`.

## Features

- Run the current cell, all cells, a visual selection, or markdown-targeted cells.
- Follow the cursor between notebook cells and browser output.
- Attach and detach buffers independently.
- Use managed startup, or connect to a Marimo server you started yourself.

See [command reference](docs/commands.md) and [configuration](docs/configuration.md).

## Credits

- [Marimo](https://github.com/marimo-team/marimo), the reactive notebook
- [typst-preview.nvim](https://github.com/chomosuke/typst-preview.nvim), architectural inspiration
