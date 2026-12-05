local M = {}

function M.create_scratch(name)
	if name == nil then
		return
	end
	if name == "" then
		name = os.date("%Y%m%d_%H%M%S") .. ".txt"
	end
	local dir = vim.fn.stdpath("cache") .. "/scratch"
	vim.fn.mkdir(dir, "p")
	vim.cmd.tabedit(vim.fn.fnameescape(dir .. "/" .. name))
	vim.cmd.tcd(vim.fn.fnameescape(dir))
	local ok, nt_command = pcall(require, "neo-tree.command")

	if ok then
		nt_command.execute({ action = "show" })
	end
end

return M
