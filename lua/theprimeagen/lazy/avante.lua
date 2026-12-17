return {
	"yetone/avante.nvim",
	event = "VeryLazy",
	version = false, -- Set this to "*" to always pull the latest release version, or set it to false to update to the latest code changes.
	opts = {
		-- add any opts here
		-- for example
		provider = "lmstudio",
		suggestion = {
			debounce = 1000,
			throttle = 200,
		},
		providers = {
			copilot = {
				model = "gpt-5-mini",
			},
			lmstudio = {
				__inherited_from = "openai",
				model = "qwen/qwen3.5-9b",
				api_key_name = "",
				endpoint = "http://localhost:1234/v1",
			},
		},
	},
	-- if you want to build from source then do `make BUILD_FROM_SOURCE=true`
	build = "make",
	dependencies = {
		"MunifTanjim/nui.nvim",
		{ "ColinKennedy/mega.cmdparse", dependencies = { "ColinKennedy/mega.logging" } },
		--- The below dependencies are optional,
		"nvim-mini/mini.pick", -- for file_selector provider mini.pick
		"nvim-telescope/telescope.nvim", -- for file_selector provider telescope
		"hrsh7th/nvim-cmp", -- autocompletion for avante commands and mentions
		"Kaiser-Yang/blink-cmp-avante", -- autocompletion for blink.cmp
		"ibhagwan/fzf-lua", -- for file_selector provider fzf
		"folke/snacks.nvim", -- for input provider snacks
		{
			-- Make sure to set this up properly if you have lazy=true
			"MeanderingProgrammer/render-markdown.nvim",
			opts = {
				file_types = {
					"markdown",
					"markdown.Avante", -- until a fix for https://github.com/MeanderingProgrammer/render-markdown.nvim/issues/715 is found
				},
			},
			ft = { "markdown", "Avante" },
		},
	},
}
