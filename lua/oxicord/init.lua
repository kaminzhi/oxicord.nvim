local window = require("oxicord.window")

local M = {}

local config = {
    binary = "oxicord",
    keys = "<leader>dc"
}

function M.toggle()
    local success, result = pcall(function()
        local buf, win = window.create_float()
        window.setup_terminal(buf, win, config.binary)
    end)
    
    if not success then
        vim.api.nvim_err_writeln("Failed to open oxicord: " .. result)
    end
end

function M.setup(opts)
    config = vim.tbl_deep_extend("force", config, opts or {})
    vim.keymap.set("n", config.keys, M.toggle, { desc = "Oxicord Discord" })
end

return M
