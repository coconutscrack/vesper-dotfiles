-- Basic settings
vim.opt.number = true -- Line numbers
vim.opt.relativenumber = true -- Relative line numbers
vim.opt.cursorline = false -- Highlight current line
vim.opt.wrap = false -- Don't wrap lines
vim.opt.scrolloff = 10 -- Keep 10 lines above/below cursor
vim.opt.sidescrolloff = 10 -- Keep 10 lines to left/right of cursor

-- Indentation
vim.opt.tabstop = 4 -- Tab width
vim.opt.shiftwidth = 4 -- Indent width
vim.opt.softtabstop = 4 -- Soft tabstop
vim.opt.expandtab = true -- Spaces instead of tabs
vim.opt.smartindent = true -- Smart auto-indent
vim.opt.autoindent = true -- Copy indent from current line

-- Search settings
vim.opt.ignorecase = true -- Case insensitive search
vim.opt.smartcase = true -- Case sensitive if uppercase exists in search
vim.opt.hlsearch = true -- Highlight search matches
vim.opt.incsearch = true -- Show matches as you type

-- Visual settings
vim.opt.termguicolors = true -- 24-bit colours
vim.opt.signcolumn = "yes" -- Show sign column
vim.opt.colorcolumn = "80" -- Don't show colourcolumn (use plugin instead)
vim.opt.showmatch = false -- Highlight matching brackets
vim.opt.cmdheight = 1 -- Single line command line
vim.opt.completeopt = "menuone,noinsert,noselect" -- Completion options
vim.opt.showmode = false -- Don't show mode in statusline
vim.opt.pumheight = 8 -- Popup menu height
vim.opt.pumblend = 0 -- Popup menu transparency
vim.opt.winblend = 0 -- Floating window transparency
vim.opt.conceallevel = 0 -- Don't hide markup
vim.opt.concealcursor = "" -- Don't hide cursorline in markup
vim.opt.lazyredraw = false -- Don't redraw during macros
vim.opt.synmaxcol = 300 -- Syntax highlighting limit
vim.opt.fillchars = { eob = " " } -- Hide ~ on empty lines

-- Create undo directory if non-existent
local undodir = vim.fn.expand("~/.vim/undodir")
if vim.fn.isdirectory(undodir) == 0 then
	vim.fn.mkdir(undodir, "p")
end

-- File handling
vim.opt.backup = false -- Don't create backup files
vim.opt.writebackup = false -- Don't create backup before writing
vim.opt.swapfile = false -- Don't create swap files
vim.opt.undofile = true -- Persistent undo
vim.opt.undodir = vim.fn.expand("~/.vim/undodir") -- Undo directory
vim.opt.updatetime = 300 -- Faster completion
vim.opt.timeoutlen = 500 -- Key timeout duration
vim.opt.ttimeoutlen = 0 -- Key code timeout
vim.opt.autoread = true -- Auto reload files changed outside vim
vim.opt.autowrite = false -- Don't auto save

-- Behavior settings
vim.opt.hidden = true -- Allow hidden buffers
vim.opt.errorbells = false -- No error bells
vim.opt.backspace = "indent,eol,start" -- Better backspace behavior
vim.opt.autochdir = false -- Don't auto change directory
vim.opt.iskeyword:append("-") -- Treat dash as part of word
vim.opt.path:append("**") -- include subdirectories in search
vim.opt.selection = "exclusive" -- Selection behavior
vim.opt.mouse = "a" -- Enable mouse support
vim.opt.mousemoveevent = true -- Enables mouse move events for bufferline hover
vim.opt.clipboard:append("unnamedplus") -- Use system clipboard
vim.opt.modifiable = true -- Allow buffer modifications
vim.opt.encoding = "UTF-8" -- Set encoding

-- Cursor settings
vim.opt.guicursor = "n-v:block,i-c-ci-ve:ver25,r-cr-o:hor20" -- Normal and
vim.opt.mousehide = false

-- Folding settings
vim.opt.foldmethod = "expr" -- Use expression for folding
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()" -- Use treesitter for folding
vim.opt.foldlevel = 99 -- Start with all folds open

-- Split pane behaviour
vim.opt.splitbelow = true -- Horizontal splits go below
vim.opt.splitright = true -- Vertical splits go right

-- vim.diagnostic.config({                              -- Show diagnostics only on current line
--   virtual_text = false,
--   virtual_lines = {
--   },
-- })
vim.diagnostic.config({
	virtual_text = { -- Shows the error on trailing virtual text
		underline = true,
		-- current_line = true,
	},
	-- virtual_lines = {
	--   enabled = false,
	--   current_line = true                                  -- Shows diagnostics only on current line
	-- },                                -- Shows the error on a virtual line beneath the error
	underline = true, -- Underlines the error
})
