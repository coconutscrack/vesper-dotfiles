return {
	"goolord/alpha-nvim",
	dependencies = { "nvim-mini/mini.icons" },
	config = function()
		local alpha = require("alpha")
		local vesper = require("user.alpha.vesper")

		vesper.section.footer.val = {
			{ type = "padding", val = 1 },
			{ type = "text", val = "Neovim is loading...", opts = { hl = "SpecialComment", position = "center" } },
		}

		vim.api.nvim_create_autocmd("User", {
			pattern = "LazyVimStarted",
			callback = function()
				local stats = require("lazy").stats()
				local ms = (math.floor(stats.startuptime * 100 + 0.5) / 100)

				vesper.section.footer.val = {
					{ type = "padding", val = 1 },
					{
						type = "text",
						val = "Loaded " .. stats.loaded .. "/" .. stats.count .. " plugins in " .. ms .. "ms",
						opts = { hl = "SpecialComment", position = "right" },
					},
				}

				pcall(vim.cmd.AlphaRedraw)
			end,
		})
		alpha.setup(vesper.config)
	end,
}
