return {
	"zbirenbaum/copilot.lua",
	cmd = "Copilot",
	event = "InsertEnter",
	dependencies = {
		"zbirenbaum/copilot-cmp",
	},
	config = function()
		require("copilot").setup({
			suggestion = { enabled = false }, -- Disable ghost text to avoid conflict with cmp
			panel = { enabled = false },
		})
		require("copilot_cmp").setup()
	end,
}
