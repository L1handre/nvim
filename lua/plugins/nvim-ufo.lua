return {
	"kevinhwang91/nvim-ufo",
	dependencies = {
		"kevinhwang91/promise-async",
	},
	event = { "BufReadPost", "BufNewFile" },
	opts = {
		provider_selector = function()
			return { "treesitter", "indent" }
		end,
	},
	config = function(_, opts)
		local ufo = require("ufo")
		ufo.setup(opts)

		-- Deepest fold nesting level in the current buffer
		local function max_fold_level()
			local max = 0
			for l = 1, vim.fn.line("$") do
				local lv = vim.fn.foldlevel(l)
				if lv > max then
					max = lv
				end
			end
			return max
		end

		-- Emulate native zm/zr: change the fold level by [count]
		local function step(delta)
			local max = max_fold_level()
			local cur = vim.w.ufo_level or max
			local new = math.max(0, math.min(max, cur + delta * vim.v.count1))
			vim.w.ufo_level = new
			ufo.openAllFolds()
			if new < max then
				ufo.closeFoldsWith(new)
			end
		end

		vim.keymap.set("n", "zR", function()
			vim.w.ufo_level = nil
			ufo.openAllFolds()
		end, { desc = "Open all folds" })

		vim.keymap.set("n", "zM", function()
			vim.w.ufo_level = 0
			ufo.closeAllFolds()
		end, { desc = "Close all folds" })

		vim.keymap.set("n", "zr", function()
			step(1)
		end, { desc = "Fold less (one level)" })
		vim.keymap.set("n", "zm", function()
			step(-1)
		end, { desc = "Fold more (one level)" })
	end,
}
