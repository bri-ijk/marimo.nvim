# Commands

| Command | Description |
| --- | --- |
| `:MarimoStart` | Start Marimo for the current file and attach the buffer. If a server is already running, attach to it. |
| `:MarimoStop` | Stop the server managed by this plugin and detach the current buffer. |
| `:MarimoAttach` | Attach the current buffer to a running Marimo server. |
| `:MarimoDetach` | Detach the current buffer. |
| `:MarimoRunCell` | Run the cell under the cursor. |
| `:MarimoRunAll` | Run all cells in the current buffer. |
| `:MarimoRunVisual` | Run cells intersecting a visual selection or supplied line range. |
| `:MarimoRunMd` | Run cells containing common Markdown helpers such as `mo.md(...)` or `md(...)`. |
| `:MarimoJumpToCell <index>` | Move the cursor to a cell by its 0-based index. |
| `:MarimoToggleFollow` | Toggle browser scroll-follow when the cursor moves between cells. |
| `:MarimoStatus` | Show connection status for the current buffer. |

## Running selected cells

Select lines in visual mode and run `:MarimoRunVisual`, or use the default visual mapping `<localleader>v`. The command runs each cell that overlaps the selected lines. It also accepts a line range, for example:

```vim
:10,20MarimoRunVisual
```

`:MarimoRunMd` scans extracted cell code for common Markdown-rendering calls. It is a text-based check, so it may not identify every way a notebook can produce Markdown. The default mapping is `<localleader>m`.

## Jumping to a cell

Marimo reports cell indices starting at zero. Pass that index to `:MarimoJumpToCell`:

```vim
:MarimoJumpToCell 12
```

## Default mappings

Mappings apply buffer-locally to Python buffers. `<localleader>` means Neovim's configured `maplocalleader`.

| Mode | Mapping | Action |
| --- | --- | --- |
| Normal | `<localleader>rf` | Start Marimo and attach |
| Normal | `<localleader>rq` | Stop the managed server |
| Normal | `<localleader>ra` | Attach to a running server |
| Normal | `<localleader>rd` | Detach the current buffer |
| Normal | `<localleader>s` | Run the cell under the cursor |
| Normal | `<localleader>S` | Run all cells |
| Visual | `<localleader>v` | Run selected cells |
| Normal | `<localleader>m` | Run Markdown-targeted cells |
| Normal | `<localleader>j` | Jump to a cell index |
| Normal | `<localleader>i` | Show connection status |
| Normal | `<localleader>f` | Toggle browser follow |

Enter also runs the current cell in normal mode and selected cells in visual mode by default. See [configuration](configuration.md#keymaps) to change these mappings.
