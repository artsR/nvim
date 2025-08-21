require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

-- map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jj", "<ESC>")
map("i", "jk", "<ESC><CMD>w<CR>")

map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")

map({ "n", "i", "v" }, "<C-s>", "<CMD>w<CR>")

map("n", "<leader><leader>a", "<CMD>HopAnywhere<CR>", { desc = "Hint Anywhere" })

map({ "n", "t" }, "<A-i>", function()
    require("nvchad.term").toggle { pos = "float", id = "floatTerm", cmd = "/usr/bin/zsh", float_opts={
        relative = "editor",
        row = 0.15,
        col = 0.1,
        width = 0.8,
        height = 0.6
    }}
end, { desc = "terminal toggle floating term" })

map("n", "<leader>df" , "<CMD>lua vim.diagnostic.open_float(nil, { focusable = false })<CR>", { desc = "Opens the floating diagnostic window" })
