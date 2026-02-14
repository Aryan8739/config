-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
--
--
--Compile and Run for cpp
vim.keymap.set("n", "<leader>r", function()
  vim.cmd("w")

  local file = vim.fn.expand("%:p")
  local output = vim.fn.expand("%:p:r")
  local output_name = vim.fn.expand("%:t:r")

  vim.cmd("split")
  vim.cmd("terminal")

  vim.fn.chansend(
    vim.b.terminal_job_id,
    'clang++ -std=c++17 "' .. file .. '" -o "' .. output .. '" && "./' .. output_name .. '"\n'
  )
end, { desc = "Compile and Run C++" })

-- Tab + number to switch tabs
for i = 1, 9 do
  vim.keymap.set("n", "<Tab>" .. i, i .. "gt", { desc = "Go to tab " .. i })
end
