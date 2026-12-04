return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	branch = "main",
	build = ":TSUpdate",
	config = function()
		vim.api.nvim_create_autocmd("FileType", {
			callback = function()
				pcall(vim.treesitter.start)
				vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end,
		})
		local ensureInstalled = {
			"lua",
			"c",
			"cpp",
			"go",
			"css",
			"html",
			"javascript",
			"python",
			"markdown",
			"typst",
		}
		local alreadyInstalled = require("nvim-treesitter").get_installed()
		local parserToInstall = vim.iter(ensureInstalled)
			:filter(function(parser)
				return not vim.tbl_contains(alreadyInstalled, parser)
			end)
			:totable()
		require("nvim-treesitter").install(parserToInstall)
	end,
}
