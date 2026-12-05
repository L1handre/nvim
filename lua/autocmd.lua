vim.api.nvim_create_user_command("Scratch", function(opts)
	require("utils").create_scratch(opts.args)
end, {
	nargs = "?",
})
