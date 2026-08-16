return {
	"lukas-reineke/virt-column.nvim",
	config = function()
		vim.api.nvim_set_hl(0, "virtchar", { fg = "#282828", bg = "#101010" })
		require("virt-column").setup({
			enabled = true,
			-- char = "│",
			char = "¦",
			exclude = {
				filetypes = {
					"lua",
					"markdown",
					"oil",
				},
			},
			highlight = "virtchar",
		})
	end,
}
