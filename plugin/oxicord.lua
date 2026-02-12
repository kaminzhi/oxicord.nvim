if vim.g.loaded_oxicord then
    return
end
vim.g.loaded_oxicord = 1

vim.api.nvim_create_user_command("Oxicord", function()
    require("oxicord").toggle()
end, {})
