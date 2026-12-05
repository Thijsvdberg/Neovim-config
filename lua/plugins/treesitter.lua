return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
    commit = "90cd658",
	build = ":TSUpdate",

	config = function()
		local configs = require("nvim-treesitter")

		configs.setup({
			-- Download automatisch de juiste parser zodra je een nieuw bestandstype opent
			auto_install = true,
            prefer_git = true,
			highlight = {
				enable = true,
			},
		})

		configs.install({ "c_sharp", "cpp", "c", "vue", "javascript", "html", "css" })
	end,
}
