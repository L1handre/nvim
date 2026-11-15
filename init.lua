vim.opt.laststatus = 3

require("config.lazy")

vim.g.mapleader = " "
vim.g.neovide_floating_shadow = false
vim.g.neovide_cursor_vfx_mode = "wireframe"

vim.opt.number = true
vim.opt.cursorline = true
vim.opt.relativenumber = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.fileformats = { "unix", "dos" }
vim.opt.pumheight = 10
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99

vim.g.python_indent = {
	open_paren = 4,
	closed_paren_align_last_line = false,
}

vim.diagnostic.config({
	virtual_text = true,
})

require("vim._core.ui2").enable({
	enable = true,
	msg = {
		targets = "cmd",
		dialog = {
			height = 0.5,
		},
		msg = {
			height = 0.5,
		},
		pager = {
			height = 0.999,
		},
	},
})

local map = vim.keymap.set

map("n", "<leader>w", "<C-w>")
map("n", "<leader>bd", "<CMD>bd!<CR>", { desc = "Kill Buffer" })
map("t", "<Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })

map("n", "K", function()
	vim.lsp.buf.hover({
		-- Top-left, top, top-right, right, bottom-right, bottom, bottom-left, left
		border = { " ", " ", " ", " ", " ", " ", " ", " " },
		max_width = 80,
		max_height = 20,
	})
end, { desc = "LSP Hover with Invisible Padding" })


vim.api.nvim_create_augroup("unmute_text_for_diagnostic_unnecessary", { clear = true })
vim.api.nvim_create_autocmd("ColorScheme", {
	group = "unmute_text_for_diagnostic_unnecessary",
	callback = function()
		vim.api.nvim_set_hl(0, "DiagnosticUnnecessary", {})
	end,
})

vim.cmd.colorscheme("tokyonight-moon")

vim.lsp.config("basedpyright", {
	settings = {
		basedpyright = {
			analysis = {
				diagnosticMode = "workspace",
			},
		},
	},
})

vim.lsp.config("pylsp", {
	settings = {
		pylsp = {
			plugins = {
				jedi_completion = { enabled = false },
				jedi_hover = { enabled = false },
				jedi_signature_help = { enabled = false },
				jedi_definition = { enabled = false },
				jedi_references = { enabled = false },
				jedi_type_definition = { enabled = false },
				jedi_symbols = { enabled = false },
				jedi_rename = { enabled = false },

				pycodestyle = { enabled = false },
				pyflakes = { enabled = false },
				mccabe = { enabled = false },
				flake8 = { enabled = false },
				pylint = { enabled = false },
				pydocstyle = { enabled = false },

				autopep8 = { enabled = false },
				yapf = { enabled = false },

				rope_completion = { enabled = true },
				rope_autoimport = { enabled = false },
			},
		},
	},
})
