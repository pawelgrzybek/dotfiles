-- Disable arrow keys in normal mode
vim.keymap.set("n", "<left>", '<cmd>echo "Use h to move!!"<CR>')
vim.keymap.set("n", "<right>", '<cmd>echo "Use l to move!!"<CR>')
vim.keymap.set("n", "<up>", '<cmd>echo "Use k to move!!"<CR>')
vim.keymap.set("n", "<down>", '<cmd>echo "Use j to move!!"<CR>')

-- Move/duplicate lines up and down (normal mode)
vim.keymap.set("n", "<A-j>", ":m .+1<CR>==")
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==")
vim.keymap.set("n", "<A-J>", ":t.<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<A-K>", ":t-1<CR>", { noremap = true, silent = true })
vim.keymap.set("i", "<A-j>", "<Esc>:m .+1<CR>==gi")
vim.keymap.set("i", "<A-k>", "<Esc>:m .-2<CR>==gi")
vim.keymap.set("i", "<A-J>", "<C-o>:t.<CR>", { noremap = true, silent = true })
vim.keymap.set("i", "<A-K>", "<C-o>:t-1<CR>", { noremap = true, silent = true })
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv")
vim.keymap.set("v", "<A-J>", ":t-1<CR>gv", { noremap = true, silent = true })
vim.keymap.set("v", "<A-K>", ":t'><CR>gv", { noremap = true, silent = true })

-- Window navigation with Ctrl+hjkl
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to window below" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to window above" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })
vim.keymap.set("n", "<C-q>", "<C-w>q", { desc = "Close window" })

vim.keymap.set("n", "<M-q>", function()
	vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace("nvim.multicursor"), 0, -1)
end, { desc = "Clear multicursors" })

-- Tabs navigation with Ctrl+HL
vim.keymap.set("n", "<C-S-t>", ":tabnew<CR>", { desc = "New tab" })
vim.keymap.set("n", "<C-S-h>", ":tabprevious<CR>", { desc = "Move to previous tab" })
vim.keymap.set("n", "<C-S-l>", ":tabnext<CR>", { desc = "Move to next tab" })
vim.keymap.set("n", "<C-s-q>", ":tabclose<CR>", { desc = "Close tab" })

-- Copy/paste to system clipboard
vim.keymap.set("v", "<leader>y", '"+y')
vim.keymap.set("v", "<leader>p", '"+p')

-- Select all
vim.keymap.set("n", "<leader>a", "ggVG")

-- Diagnostic keymaps
vim.keymap.set("n", "<leader>d", function()
	local windows = vim.fn.getwininfo()
	for _, win in pairs(windows) do
		if win.loclist == 1 then
			vim.cmd("lclose")
			return
		end
	end
	vim.diagnostic.setloclist()
end, { desc = "Toggle [d]iagnostics (location list)" })
vim.keymap.set("n", "<leader>D", function()
	local windows = vim.fn.getwininfo()
	for _, win in pairs(windows) do
		if win.quickfix == 1 then
			vim.cmd("cclose")
			return
		end
	end
	vim.lsp.buf.workspace_diagnostics()
end, { desc = "Toggle [D]iagnostics (quickfix list)" })
vim.keymap.set("n", "<leader>F", vim.diagnostic.open_float, { desc = "Open [d]iagnostics (float)" })

-- Toggle quickfix/location list
vim.keymap.set("n", "<leader>q", function()
	local windows = vim.fn.getwininfo()
	for _, win in pairs(windows) do
		if win.quickfix == 1 then
			vim.cmd("cclose")
			return
		end
	end
	vim.cmd("copen")
end, { desc = "Toggle quickfix list" })
vim.keymap.set("n", "<leader>l", function()
	local windows = vim.fn.getwininfo()
	for _, win in pairs(windows) do
		if win.loclist == 1 then
			vim.cmd("lclose")
			return
		end
	end
	vim.cmd("lopen")
end, { desc = "Toggle locatoin list" })

-- Tab navigation
vim.keymap.set("n", "]t", "gt")
vim.keymap.set("n", "[t", "gT")

-- Undotree toggle
vim.cmd("packadd nvim.undotree")
vim.keymap.set("n", "<leader>u", function()
	require("undotree").open({
		command = math.floor(vim.api.nvim_win_get_width(0) / 3) .. "vnew",
	})
end, { desc = "[U]ndotree toggle" })

-- incremental selection treesitter/lsp
vim.keymap.set({ "n", "x", "o" }, "<A-o>", function()
	if vim.treesitter.get_parser(nil, nil, { error = false }) then
		require("vim.treesitter._select").select_parent(vim.v.count1)
	else
		vim.lsp.buf.selection_range(vim.v.count1)
	end
end, { desc = "Select parent treesitter node or outer incremental lsp selections" })

vim.keymap.set({ "n", "x", "o" }, "<A-i>", function()
	if vim.treesitter.get_parser(nil, nil, { error = false }) then
		require("vim.treesitter._select").select_child(vim.v.count1)
	else
		vim.lsp.buf.selection_range(-vim.v.count1)
	end
end, { desc = "Select child treesitter node or inner incremental lsp selections" })
