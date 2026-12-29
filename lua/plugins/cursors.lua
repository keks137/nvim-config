vim.pack.add({
	{ src = "https://github.com/jake-stewart/multicursor.nvim", version = "native" },
})

local mc = require("multicursor-nvim")
mc.setup()

local map = vim.keymap.set

vim.keymap.set({ "n", "x" }, "<C-k>", function()
	mc.lineAddCursor(-1)
end)
vim.keymap.set({ "n", "x" }, "<C-j>", function()
	mc.lineAddCursor(1)
end)
vim.keymap.set({ "n", "x" }, "<leader><up>", function()
	mc.lineSkipCursor(-1)
end)
vim.keymap.set({ "n", "x" }, "<leader><down>", function()
	mc.lineSkipCursor(1)
end)

-- Add or skip adding a new cursor by matching word/selection
vim.keymap.set({ "n", "x" }, "<C-d>", function()
	mc.matchAddCursor(1)
end)
vim.keymap.set({ "n", "x" }, "<C-n>", function()
	mc.matchSkipCursor(1)
end)
--[[
vim.keymap.set({ "n", "x" }, "<C-p>", function()
	mc.matchAddCursor(-1)
end)
]]
vim.keymap.set({ "n", "x" }, "<C-p>", function()
	mc.matchSkipCursor(-1)
end)

-- Add and remove cursors with control + left click.
vim.keymap.set("n", "<c-leftmouse>", mc.handleMouse)
vim.keymap.set("n", "<c-leftdrag>", mc.handleMouseDrag)
vim.keymap.set("n", "<c-leftrelease>", mc.handleMouseRelease)

-- Disable and enable cursors.
vim.keymap.set({ "n", "x" }, "<c-q>", mc.toggleCursor)

-- Mappings defined in a keymap layer only apply when there are
-- multiple cursors. This lets you have overlapping mappings.
mc.addKeymapLayer(function(layerSet)
	-- Select a different cursor as the main one.
	layerSet({ "n", "x" }, "<up>", mc.prevCursor)
	layerSet({ "n", "x" }, "<down>", mc.nextCursor)

	-- Delete the main cursor.
	layerSet({ "n", "x" }, "<leader>x", mc.deleteCursor)

	-- Enable and clear cursors using escape.
	layerSet("n", "<esc>", function()
		if not mc.cursorsEnabled() then
			mc.enableCursors()
		else
			mc.clearCursors()
		end
	end)
end)

--[[
map({ "n", "x" }, "<C-j>", "<Cmd>MultipleCursorsAddDown<CR>", { desc = "Add cursor and move down" })
map({ "n", "x" }, "<C-k>", "<Cmd>MultipleCursorsAddUp<CR>", { desc = "Add cursor and move up" })

map({ "n", "i", "x" }, "<C-Up>", "<Cmd>MultipleCursorsAddUp<CR>", { desc = "Add cursor and move up" })
map({ "n", "i", "x" }, "<C-Down>", "<Cmd>MultipleCursorsAddDown<CR>", { desc = "Add cursor and move down" })

map({ "n", "i" }, "<C-LeftMouse>", "<Cmd>MultipleCursorsMouseAddDelete<CR>", { desc = "Add or remove cursor" })

map("x", "<Leader>m", "<Cmd>MultipleCursorsAddVisualArea<CR>", { desc = "Add cursors to the lines of the visual area" })

map({ "n", "x" }, "<Leader>a", "<Cmd>MultipleCursorsAddMatches<CR>", { desc = "Add cursors to cword" })
map(
	{ "n", "x" },
	"<Leader>A",
	"<Cmd>MultipleCursorsAddMatchesV<CR>",
	{ desc = "Add cursors to cword in previous area" }
)

map({ "n", "x" }, "<C-n>", "<Cmd>MultipleCursorsAddJumpNextMatch<CR>", { desc = "Add cursor and jump to next cword" })
map({ "n", "x" }, "<C-p>", "<Cmd>MultipleCursorsAddJumpPrevMatch<CR>", { desc = "Add cursor and jump to prev cword" })
map({ "n", "x" }, "<C-d>", "<Cmd>MultipleCursorsAddJumpNextMatch<CR>", { desc = "Add cursor and jump to next cword" })
-- map({ "n", "x" }, "<C-d>", "<Cmd>MultipleCursorsJumpNextMatch<CR>", { desc = "Jump to next cword" })

map({ "n", "x" }, "<Leader>l", "<Cmd>MultipleCursorsLock<CR>", { desc = "Lock virtual cursors" })
]]
