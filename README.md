[Oxicord](https://github.com/linuxmobile/oxicord) in [Neovim](https://github.com/neovim/neovim)

## Installation

```lua
{
  "kaminzhi/oxicord.nvim",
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
