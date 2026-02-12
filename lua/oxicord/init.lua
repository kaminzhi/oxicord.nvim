local window = require("oxicord.window")

local M = {}

local config = {
    binary = "oxicord",
    keys = "<leader>dc"
}

function M.toggle()
    local buf, win = window.create_float()
    window.setup_terminal(buf, win, config.binary)
end

function M.setup(opts)
    config = vim.tbl_deep_extend("force", config, opts or {})
    vim.keymap.set("n", config.keys, M.toggle, { desc = "Oxicord Discord" })
end

return M
