-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Movings a selection
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move HL line up" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move HL line up" })
vim.keymap.set("n", "J", "mzJ`z", { desc = "" })

-- system clipboard
vim.keymap.set({ "n", "v" }, "<leader>y", '"+y', { desc = "Add to clipboard" })
vim.keymap.set({ "n", "v" }, "<leader>p", '"+p', { desc = "Paste from clipboard" })

vim.keymap.set("n", "<leader>by", '<cmd>let @+ = expand("%:p")<CR>', { desc = "Copy full buffer path", noremap = true })
vim.keymap.set("n", "<leader>xf", vim.diagnostic.open_float, { desc = "Open floating diagnostic message" })

vim.keymap.set("n", "<leader>cL", function()
  require("config.lsp_switch").toggle()
end, { desc = "Toggle language servers (persists across restarts)" })
vim.api.nvim_create_user_command("LspOn", function()
  require("config.lsp_switch").set(true)
end, { desc = "Turn language servers on" })
vim.api.nvim_create_user_command("LspOff", function()
  require("config.lsp_switch").set(false)
end, { desc = "Turn language servers off (persists across restarts)" })
