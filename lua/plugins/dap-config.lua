return {
	{
		"mfussenegger/nvim-dap",
		event = "VeryLazy",
		init = function()
			local dap = require("dap")
			dap.adapters.python = function(cb, config)
				if config.request == "attach" then
					local port = (config.connect or config).port
					local host = (config.connect or config).host or "127.0.0.1"
					cb({
						type = "server",
						port = assert(port, "`connect.port` is required for a python `attach` configuration"),
						host = host,
						options = {
							source_filetype = "python",
						},
					})
				else
					cb({
						type = "executable",
						command = vim.fn.stdpath("data") .. "/mason/packages/debugpy/venv/Scripts/python.exe",
						args = { "-m", "debugpy.adapter" },
						options = {
							source_filetype = "python",
							detached = false,
						},
					})
				end
			end

			dap.configurations.python = {
				{
					type = "python",
					request = "launch",
					name = "Launch file",
					program = "${file}",
					python = function()
						local cwd = vim.fn.getcwd()
						if vim.fn.executable(cwd .. "/venv/Scripts/python.exe") == 1 then
							return cwd .. "/venv/Scripts/python.exe"
						elseif vim.fn.executable(cwd .. "/.venv/Scripts/python.exe") == 1 then
							return cwd .. "/.venv/Scripts/python.exe"
						else
							return "python"
						end
					end,
				},
			}
		end,
		keys = {
			{
				"<F5>",
				function()
					require("dap").continue()
				end,
				desc = "DAP continue / start",
			},
			{
				"<F9>",
				function()
					require("dap").step_back()
				end,
				desc = "DAP step over",
			},
			{
				"<F10>",
				function()
					require("dap").step_over()
				end,
				desc = "DAP step over",
			},
			{
				"<F11>",
				function()
					require("dap").step_into()
				end,
				desc = "DAP step into",
			},
			{
				"<F12>",
				function()
					require("dap").step_out()
				end,
				desc = "DAP step out",
			},
			{
				"<leader>dt",
				function()
					require("dap").terminate()
				end,
				desc = "DAP terminate",
			},
		},
	},
	{
		"igorlfs/nvim-dap-view",
		event = "VeryLazy",
		dependencies = {
			"mfussenegger/nvim-dap",
		},
		init = function()
			local dap = require("dap")
			local dap_view = require("dap-view")

			dap.listeners.after.event_initialized["dapui_config"] = function()
				dap_view.open()
			end

			dap.listeners.before.event_terminated["dapui_config"] = function()
				dap_view.close()
			end

			dap.listeners.before.event_exited["dapui_config"] = function()
				dap_view.close()
			end
		end,
	},
	{
		"Weissle/persistent-breakpoints.nvim",
		dependencies = {
			"mfussenegger/nvim-dap",
		},
		event = "VeryLazy",
		opts = {
			load_breakpoints_event = { "BufReadPost" },
		},
		keys = {
			{
				"<leader>db",
				function()
					require("persistent-breakpoints.api").toggle_breakpoint()
				end,
				desc = "Toggle breakpoint",
			},
			{
				"<leader>dB",
				function()
					require("persistent-breakpoints.api").set_conditional_breakpoint()
				end,
				desc = "Conditional breakpoint",
			},
			{
				"<leader>dX",
				function()
					require("persistent-breakpoints.api").clear_all_breakpoints()
				end,
				desc = "Clear all breakpoints",
			},
		},
	},
	{
		"theHamsta/nvim-dap-virtual-text",
		event = "VeryLazy",
		dependencies = {
			"mfussenegger/nvim-dap",
		},
		opts = {
			virt_text_pos = "eol"
		}
	},
}
