return {
	"datsfilipe/vesper.nvim",
	opts = {
		transparent = false, -- Boolean: Sets the background to transparent
		italics = {
			comments = true, -- Boolean: Italicizes comments
			keywords = true, -- Boolean: Italicizes keywords
			functions = false, -- Boolean: Italicizes functions
			strings = false, -- Boolean: Italicizes strings
			variables = false, -- Boolean: Italicizes variables
		},
		overrides = {
			-- Syntax highlighting
			["Statement"] = { fg = "#FAACFE" },
			["Label"] = { fg = "#FAACFE" },
			["Type"] = { fg = "#FAACFE" },
			["Parameter"] = { fg = "#FFFFFF" },
			["MatchParen"] = { fg = "#FFFFFF", bg = "#505050" },
			-- Gui components
			["NormalFloat"] = { bg = "#101010" },
			["StatusLineNC"] = { bg = "none" },
			["ColorColumn"] = { bg = "none" },
			-- ["Pmenu"]                   = { bg = "#101010" },
			["PmenuSbar"] = { bg = "#282828" }, -- Scroll bar gutter to match Pmenu
			-- Lazy components
			["LazyButton"] = { bg = "#101010" },
			-- Telescope components
			["TelescopeTitle"] = { fg = "#99FFE4", bg = "#101010", italic = true },
			-- -- Blink components
			-- ["BlinkCmpMenu"]            = { fg = "#A0A0A0", bg = "#101010" },
			-- ["BlinkCmpMenuBorder"]      = { fg = "#505050", bg = "#101010" },
			-- ["BlinkCmpMenuSelection"]   = { fg = "#FFFFFF" },
			-- ["BlinkCmpLabelMatch"]      = { fg = "#FFC799" },
			-- ["BlinkCmpKind"]            = { bg = "#101010" },
			-- ["BlinkCmpDoc"]             = { bg = "#101010" },
			-- ["BlinkCmpDocBorder"]       = { fg = "#505050", bg = "#101010" },
			-- ["BlinkCmpDocSeparator"]    = { fg = "#505050", bg = "#101010" },
			-- ["BlinkCmpGhostText"]       = { fg = "#505050" },
		}, -- A dictionary of group names, can be a function returning a dictionary or a table.
		palette_overrides = {},
	},
	config = function(_, opts)
		require("vesper").setup(opts)
		require("vesper").colorscheme()
	end,
}
