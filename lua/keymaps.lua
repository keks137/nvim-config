vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")
vim.keymap.set("n", "<leader>o", "<cmd>only<CR>", { desc = "Make [O]nly Window" })
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })
vim.keymap.set("n", "<leader>n", vim.lsp.buf.code_action, { desc = "Open diagnostic Qickfix Solutio[n]" }) -- great letter, I know

vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
vim.keymap.set("t", "<C-[><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

vim.keymap.set("n", "-", "<cmd>Oil<CR>", { desc = "Filetree [E]xplorer" })
vim.keymap.set("n", "<leader>e", "<cmd>Oil<CR>", { desc = "Filetree [E]xplorer" })
vim.keymap.set("n", "<leader>Et", "<cmd>term<CR>", { desc = "[T]erminal" })
vim.keymap.set("n", "<leader>Er", ":update <CR>:source ~/.config/nvim/init.lua<CR>", { desc = "[R]eload config" })
vim.keymap.set("n", "<leader>Et", "<cmd>term<CR>", { desc = "[T]erminal" })

-- emergency format
vim.keymap.set("n", "<leader>F", vim.lsp.buf.format, { desc = "[F]ormat" })

vim.keymap.set("n", "<leader>td", function()
	vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, { silent = true, noremap = true, desc = "Toggle LSP [D]iagnostics" })

-- disable pageup and pagedown
vim.keymap.set("", "<PageUp>", "<Nop>")
vim.keymap.set("", "<PageDown>", "<Nop>")
vim.keymap.set("n", "<PageUp>", "<Nop>")
vim.keymap.set("n", "<PageDown>", "<Nop>")
vim.keymap.set("i", "<PageUp>", "<Nop>")
vim.keymap.set("i", "<PageDown>", "<Nop>")

-- move lines
vim.keymap.set("n", "<M-j>", "<cmd>m +1<CR>")
vim.keymap.set("n", "<M-k>", "<cmd>m -2<CR>")
vim.keymap.set("i", "<M-j>", "<cmd>m +1<CR>")
vim.keymap.set("i", "<M-k>", "<cmd>m -2<CR>")

-- purification
vim.keymap.set("i", "<C-a>", "<Home>")
vim.keymap.set("i", "<C-e>", "<End>")
vim.keymap.set("i", "<C-b>", "<Left>")
vim.keymap.set("i", "<C-f>", "<Right>")
vim.keymap.set("i", "<C-p>", "<Up>")
vim.keymap.set("i", "<C-n>", "<Down>")
vim.keymap.set("i", "<C-d>", "<Delete>")
vim.keymap.set("i", "<C-h>", "<BS>")
vim.keymap.set("i", "<M-b>", "<C-Left>")
vim.keymap.set("i", "<M-f>", "<C-Right>")
vim.keymap.set("i", "<M-d>", "<C-o>dw")
