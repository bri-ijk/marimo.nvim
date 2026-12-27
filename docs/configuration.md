# Configuration

Pass options to `setup()` in your plugin configuration:

```lua
require('marimo').setup({
  open_browser = false,
  follow_cursor = false,
  enter_to_run = false,
})
```

## Options

| Option | Default | Description |
| --- | --- | --- |
| `open_browser` | `true` | Open the notebook in a browser after `:MarimoStart`. |
| `follow_cursor` | `true` | Scroll the browser to the cell under the Neovim cursor. |
| `autorun_markdown_on_attach` | `true` | Run markdown-targeted cells once after attaching or starting. |
| `enter_to_run` | `true` | Map Enter in Python buffers to run the current cell (normal mode) or selected cells (visual mode). |
| `port` | `nil` | Port for a managed server. When unset, startup uses Marimo's default port, 2718. Connections detect a running server's port and fall back to 2718. |
| `host` | `'127.0.0.1'` | Host used for server startup and connection. |
| `access_token` | `nil` | Access token for an auth-protected server. |
| `server_token` | `nil` | Server token override. Leave unset to let the plugin obtain the token. |
| `run_definition_cells` | `false` | Allow execution of `@app.function` and `@app.class_definition` cells. |
| `marimo_bin` | `nil` | Explicit path to the `marimo` executable. By default, the plugin searches `PATH`. |
| `marimo_project` | `nil` | Local Marimo checkout used for startup via `uv run --project <dir> marimo ...`. |
| `websocat_bin` | `nil` | Explicit path to `websocat`. By default, the plugin searches `PATH`. |
| `keys` | See [default mappings](commands.md#default-mappings) | Buffer-local mappings for Python files. Set to `false` to disable them. |

## Keymaps

Disable plugin mappings:

```lua
require('marimo').setup({ keys = false })
```

Or provide replacements. Each entry has a mode, left-hand side, command, and optional description:

```lua
require('marimo').setup({
  keys = {
    { mode = 'n', lhs = '<localleader>s', cmd = 'MarimoRunCell', desc = 'Run cell' },
    { mode = 'v', lhs = '<localleader>v', cmd = "'<,'>MarimoRunVisual", desc = 'Run selection' },
    { mode = 'n', lhs = '<localleader>m', cmd = 'MarimoRunMd', desc = 'Run Markdown cells' },
  },
})
```

The mappings are installed buffer-locally in Python buffers. Set `enter_to_run = false` if you want to keep Enter's normal behavior.

## Executable paths

Set `marimo_bin` when `marimo` is not on `PATH`:

```lua
require('marimo').setup({
  marimo_bin = '/path/to/marimo',
})
```

For local Marimo development, set `marimo_project` to the checkout directory:

```lua
require('marimo').setup({
  marimo_project = '/path/to/marimo',
})
```

Set `websocat_bin` to use a specific binary, such as a Mason installation:

```lua
require('marimo').setup({
  websocat_bin = vim.fn.stdpath('data') .. '/mason/bin/websocat',
})
```
