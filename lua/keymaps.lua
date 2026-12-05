local map = vim.keymap.set

map("n", "<leader>bd", "<CMD>bd!<CR>", { desc = "Kill buffer" })
map("n", "<leader>%", "<CMD>:e $MYVIMRC<CR>", { desc = "Edit $MYVIMRC" })
map("t", "<Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })

map("n", "<leader>bx", function()
	vim.diagnostic.enable(not vim.diagnostic.is_enabled({
		bufnr = 0,
	}), {
		bufnr = 0,
	})
end, { desc = "Toggle diagnostics for buffer" })

map("n", "<leader>ns", function()
	vim.ui.input({
		prompt = "Scratch file name: ",
	}, function(input)
		require("utils").create_scratch(input)
	end)
end, { desc = "New scratch file" })

map("n", "K", function()
	vim.lsp.buf.hover({
		-- Top-left, top, top-right, right, bottom-right, bottom, bottom-left, left
		border = { " ", " ", " ", " ", " ", " ", " ", " " },
		max_width = 80,
		max_height = 20,
	})
end, { desc = "LSP Hover with Invisible Padding" })
