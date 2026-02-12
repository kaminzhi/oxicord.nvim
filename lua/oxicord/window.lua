local M = {}

local function calculate_dimensions()
    local width = math.floor(vim.o.columns * 0.85)
    local height = math.floor(vim.o.lines * 0.85)
    local row = math.floor((vim.o.lines - height) / 2)
    local col = math.floor((vim.o.columns - width) / 2)
    return width, height, row, col
end

function M.create_float()
    local width, height, row, col = calculate_dimensions()
    
    local buf = vim.api.nvim_create_buf(false, true)
    vim.api.nvim_buf_set_option(buf, "filetype", "terminal")
    vim.api.nvim_buf_set_option(buf, "bufhidden", "wipe")
    
    local win = vim.api.nvim_open_win(buf, true, {
        relative = "editor",
        width = width,
        height = height,
        row = row,
        col = col,
        style = "minimal",
        border = "rounded",
        title = " Oxicord ",
        title_pos = "center"
    })
    
    return buf, win
end

function M.setup_terminal(buf, win, binary)
    if vim.fn.executable(binary) == 0 then
        vim.api.nvim_err_writeln("Binary '" .. binary .. "' not found")
        if vim.api.nvim_win_is_valid(win) then
            vim.api.nvim_win_close(win, true)
        end
        return
    end
    
    vim.fn.termopen(binary, {
        on_exit = function(_, exit_code, _)
            if vim.api.nvim_win_is_valid(win) then
                vim.api.nvim_win_close(win, true)
            end
            if exit_code ~= 0 then
                vim.api.nvim_err_writeln("Oxicord exited with code " .. exit_code)
            end
        end
    })
    
    vim.cmd("startinsert")
    vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>:q<CR>", { buffer = buf, silent = true })
end

return M
