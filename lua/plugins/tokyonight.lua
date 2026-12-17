return {
	"folke/tokyonight.nvim",
	lazy = false,
	priority = 1000,
	config = function(_, opts)
		if not vim.g.transparent_mode then
			return
		end

		opts = vim.tbl_deep_extend("force", opts or {}, {
			on_colors = function(c)
				c.bg_dark = "#000000"
				c.bg_statusline = "#000000"
				c.bg = "#000000"
			end,
		})

		require("tokyonight").setup(opts)
		local map = {
			[0x1e2030] = 0x000000, -- bg_dark
			[0x222436] = 0x000000, -- bg
			[0x2f334d] = 0x141414, -- selected line
			[0x363c58] = 0x141414, -- treesitter context
		}

		local function remap()
			for name, hl in pairs(vim.api.nvim_get_hl(0, {})) do
				local changed = false
				for _, key in ipairs({ "bg", "fg", "sp" }) do
					local to = hl[key] and map[hl[key]]
					if to then
						hl[key] = to
						changed = true
					end
				end
				if changed then
					vim.api.nvim_set_hl(0, name, hl)
				end
			end
		end

		vim.api.nvim_create_autocmd("ColorScheme", {
			callback = function()
				vim.schedule(remap)
				vim.api.nvim_set_hl(0, "WinSeparator", { fg = "#333333", bg = "NONE" })
				vim.api.nvim_set_hl(0, "Folded", { bg = "#141414" })
			end,
		})

		vim.cmd.colorscheme("tokyonight-moon")

		remap()
	end,
}
