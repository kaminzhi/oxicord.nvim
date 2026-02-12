# oxicord.nvim

Neovim plugin for oxicord terminal interface.

## Installation

```lua
{
  "kamin/oxicord.nvim",
  config = function()
    require("oxicord").setup()
  end
}
```

## Usage

Default keybind: `<leader>dc`

Or run `:Oxicord`

## Configuration

```lua
require("oxicord").setup({
  binary = "oxicord",    -- binary path
  keys = "<leader>dc"    -- keybind
})
```

## Controls

- `<Esc><Esc>` - close window
- Window auto-closes when oxicord exits