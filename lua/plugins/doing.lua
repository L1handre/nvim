return {
	"Hashino/doing.nvim",
	lazy = false,
	opts = {
		winbar = { enabled = false },
	},
	init = function()
		vim.api.nvim_create_autocmd("FileType", {
			pattern = { "doing", "doing-edit" },
			callback = function(event)
				vim.keymap.set("n", "<Esc>", "<cmd>close<CR>", {
					buffer = event.buf,
					silent = true,
					noremap = true,
					desc = "Close doing window",
				})
			end,
		})
	end,
	keys = {
		{
			"<leader>doa",
			function()
				require("doing").add()
			end,
			desc = "Doing: Add",
		},
		{
			"<leader>don",
			function()
				require("doing").done()
			end,
			desc = "Doing: Done",
		},
		{
			"<leader>doe",
			function()
				require("doing").edit()
			end,
			desc = "Doing: Edit",
		},
	},
}
