-- Theme settings
vim.pack.add({
    {src = "https://github.com/datsfilipe/vesper.nvim"},
})
vim.cmd.colorscheme("vesper")
vim.cmd(":hi statusline guibg=NONE")
vim.api.nvim_set_hl(0, "Statement", { fg = "#FAACFE" })
vim.api.nvim_set_hl(0, "Operator", { fg = "#FAACFE" })
vim.api.nvim_set_hl(0, "Boolean", { fg = "#FAACFE" })
vim.api.nvim_set_hl(0, "@type.builtin", { fg = "#FAACFE" })
vim.api.nvim_set_hl(0, "Label", { fg = "#FAACFE" })
vim.api.nvim_set_hl(0, 'MatchParen', { fg = '#101010', bg = '#FAACFE' })
vim.api.nvim_set_hl(0, "@variable", { fg = "#FFFFFF" })
vim.api.nvim_set_hl(0, "Parameter", { fg = "#FFFFFF" })
vim.api.nvim_set_hl(0, "@text", { fg = "#FFFFFF" })
vim.api.nvim_set_hl(0, "@text", { fg = "#FFFFFF" })
vim.api.nvim_set_hl(0, "Delimiter", { fg = "#ffffff" })
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
vim.api.nvim_set_hl(0, "EndOfBuffer", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
vim.api.nvim_set_hl(0, "FloatBorder", { bg = "none" })
vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
vim.api.nvim_set_hl(0, "StatusLine", { bg = "none" })
vim.api.nvim_set_hl(0, "StatusLineNC", { bg = "none" })
vim.api.nvim_set_hl(0, "TabLine", { bg = "none" })
vim.api.nvim_set_hl(0, "TabLineFill", { bg = "none", fg = "#767676" })
vim.api.nvim_set_hl(0, "TabLineSel", { bg = "none" })
vim.api.nvim_set_hl(0, "ColorColumn", { bg = "none" })

-- Basic settings
vim.opt.number = true                                    -- Line numbers
vim.opt.relativenumber = true                            -- Relative line numbers
vim.opt.cursorline = true                                -- Highlight current line
vim.opt.wrap = false                                     -- Don't wrap lines
vim.opt.scrolloff = 10                                   -- Keep 10 lines above/below cursor
vim.opt.sidescrolloff = 10                               -- Keep 10 lines to left/right of cursor

-- Indentation
vim.opt.tabstop = 4                                      -- Tab width
vim.opt.shiftwidth = 4                                   -- Indent width
vim.opt.softtabstop = 4                                  -- Soft tabstop
vim.opt.expandtab = true                                 -- Spaces instead of tabs
vim.opt.smartindent = true                               -- Smart auto-indent
vim.opt.autoindent = true                                -- Copy indent from current line

-- Search settings
vim.opt.ignorecase = true                                -- Case insensitive search
vim.opt.smartcase = true                                 -- Case sensitive if uppercase exists in search
vim.opt.hlsearch = true                                  -- Highlight search matches
vim.opt.incsearch = true                                 -- Show matches as you type

-- Visual settings
vim.opt.termguicolors = true                             -- 24-bit colours
vim.opt.signcolumn = "yes"                               -- Show sign column
vim.opt.colorcolumn = ""                                 -- Don't show colourcolumn (use plugin instead)
vim.opt.showmatch = false                                -- Highlight matching brackets
vim.opt.cmdheight = 1                                    -- Single line command line
vim.opt.completeopt = "menuone,noinsert,noselect"        -- Completion options
vim.opt.showmode = false                                 -- Don't show mode in statusline
vim.opt.pumheight = 10                                   -- Popup menu height
vim.opt.pumblend = 10                                    -- Popup menu transparency
vim.opt.winblend = 0                                     -- Floating window transparency
vim.opt.conceallevel = 0                                 -- Don't hide markup
vim.opt.concealcursor = ""                               -- Don't hide cursorline in markup
vim.opt.lazyredraw = true                                -- Don't redraw during macros
vim.opt.synmaxcol = 300                                  -- Syntax highlighting limit
vim.opt.fillchars = { eob = " " }                        -- Hide ~ on empty lines

-- Create undo direcotyr if non-existent
local undodir = vim.fn.expand("~/.vim/undodir")
if vim.fn.isdirectory(undodir) == 0 then
    vim.fn.mkdir(undodir, "p")
end

-- File handling
vim.opt.backup = false                                  -- Don't create backup files
vim.opt.writebackup = false                             -- Don't create backup before writing
vim.opt.swapfile = false                                -- Don't create swap files
vim.opt.undofile = true                                 -- Persistent undo
vim.opt.undodir = vim.fn.expand("~/.vim/undodir")       -- Undo directory
vim.opt.updatetime = 300                                -- Faster completion
vim.opt.timeoutlen = 500                                -- Key timeout duration
vim.opt.ttimeoutlen = 0                                 -- Key code timeout
vim.opt.autoread = true                                 -- Auto reload files changed outside vim
vim.opt.autowrite = false                               -- Don't auto save

-- Behavior settings
vim.opt.hidden = true                                   -- Allow hidden buffers
vim.opt.errorbells = false                              -- No error bells
vim.opt.backspace = "indent,eol,start"                  -- Better backspace behavior
vim.opt.autochdir = false                               -- Don't auto change directory
vim.opt.iskeyword:append("-")                           -- Treat dash as part of word
vim.opt.path:append("**")                               -- include subdirectories in search
vim.opt.selection = "exclusive"                         -- Selection behavior
vim.opt.mouse = "a"                                     -- Enable mouse support
vim.opt.clipboard:append("unnamedplus")                 -- Use system clipboard
vim.opt.modifiable = true                               -- Allow buffer modifications
vim.opt.encoding = "UTF-8"                              -- Set encoding

-- Cursor settings
vim.opt.guicursor = "n-v-c:block,i-ci:ver100,r-cr:hor20,o:hor50,a:blinkwait700-blinkoff400-blinkon250-Cursor/lCursor,sm:block-blinkwait175-blinkoff150-blinkon175" -- cursor blinking and settings

-- Folding settings
vim.opt.foldmethod = "expr"                             -- Use expression for folding
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"    -- Use treesitter for folding
vim.opt.foldlevel = 99                                  -- Start with all folds open

-- Split pane behaviour
vim.opt.splitbelow = true                               -- Horizontal splits go below
vim.opt.splitright = true                               -- Vertical splits go right

-- Keymaps
vim.g.mapleader = " "                                   -- Set leader key to space
vim.g.maplocalleader = " "                              -- Set local leader key to space

-- Oil
vim.api.nvim_set_keymap( "n", "-", ":Oil<CR>", { desc = "Open oil buffer" } ) -- Open oil buffer

-- Clear search highlights
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlights" })

-- Center on jumps
vim.keymap.set("n", "n", "nzzzv", { desc = "Next search result (centered)" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Previous search result (centered)" })
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Half page down (centered)" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Half page up (centered)" })

-- Buffer keymaps
vim.keymap.set("n", "<leader>bn", ":bnext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<leader>bp", ":bprevious<CR>", { desc = "Previous buffer" })

-- Pane navigation
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to bottom window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to top window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

-- Pane creation & resizing
vim.keymap.set("n", "<leader>sv", ":vsplit<CR>", { desc = "Split window vertically" })
vim.keymap.set("n", "<leader>sh", ":split<CR>", { desc = "Split window horizontally" })
vim.keymap.set("n", "<leader>q", ":close<CR>", { desc = "Split window vertically" })
vim.keymap.set("n", "<C-Up>", ":resize +2<CR>", { desc = "Increase window height" })
vim.keymap.set("n", "<C-Down>", ":resize -2<CR>", { desc = "Decrease window height" })
vim.keymap.set("n", "<C-Left>", ":vertical resize -2<CR>", { desc = "Decrease window width" })
vim.keymap.set("n", "<C-Right>", ":vertical resize +2<CR>", { desc = "Increase window width" })

-- Move lines up and down
vim.keymap.set("n", "<A-j>", ":m .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==", { desc = "Move line up" })
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Better indenting in visual mode
vim.keymap.set("v", "<", "<gv", { desc = "Indent left and reselect" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent right and reselect" })

-- Better J behaviour
vim.keymap.set("n", "J", "mzJ`z", { desc = "Join lines and keep cursor position" })


-- Copy file path
vim.keymap.set("n", "<leader>pa", function()
    local path = vim.fn.expand("%:p")
    vim.fn.setreg("+", path)
    print("file:", path)
end, { desc = "Copy full file path" })

-- Autocommands
local augroup = vim.api.nvim_create_augroup("UserConfig", { clear = true })

-- Highlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
    group = augroup,
    callback = function()
        vim.hl.on_yank()
    end,
})

-- Return to last cursor position when editing files
vim.api.nvim_create_autocmd("BufReadPost", {
  group = augroup,
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    local line = mark[1]
    local ft = vim.bo.filetype
    if line > 0 and line <= lcount
      and vim.fn.index({ "commit", "gitrebase", "xxd" }, ft) == -1
      and not vim.o.diff then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Enable wrap, linebreak and spellcheck on markdown and text files
vim.api.nvim_create_autocmd("FileType", {
    group = augroup,
    pattern = { "markdown", "text", "gitcommit" },
    callback = function()
        vim.opt_local.wrap = true
        vim.opt_local.linebreak = true
        vim.opt_local.spell = true
    end,
})

-- Auto-resize splits when vim is resized
vim.api.nvim_create_autocmd("VimResized", {
  group = augroup,
  callback = function()
    vim.cmd("tabdo wincmd =")
  end,
})

-- Plugins
vim.pack.add({
    -- Misc.
    "https://www.github.com/lewis6991/gitsigns.nvim",
    "https://www.github.com/echasnovski/mini.nvim",
    "https://www.github.com/nvim-lualine/lualine.nvim",
    "https://github.com/iamcco/markdown-preview.nvim",
    "https://github.com/shellRaining/hlchunk.nvim.git",
    "https://github.com/stevearc/oil.nvim.git",
    "https://github.com/christoomey/vim-tmux-navigator",
    {
        src = "https://github.com/nvim-treesitter/nvim-treesitter",
        branch = "main",
        build = ":TSUpdate",
    },
    "https://github.com/ecthelionvi/NeoColumn.nvim",

    -- Telescope
    "https://github.com/nvim-telescope/telescope-fzf-native.nvim",
    "https://github.com/nvim-lua/plenary.nvim",
    "https://github.com/nvim-telescope/telescope-fzf-native.nvim",
    "https://github.com/nvim-telescope/telescope.nvim",

    -- LSPs
    "https://github.com/mason-org/mason.nvim",
    {
        src = "https://github.com/saghen/blink.cmp",
        version = vim.version.range("1.*"),
    },
})

-- Plugin configs

-- Neocolumn setup (only shows colourcolumn on lines exceeding 80 chars)
require("NeoColumn").setup({
    fg_color = "",
    bg_color = "",
    neocolumn = "80",
    always_on = true,
    custom_neocolumn = {},
    excluded_ft = { "text", "markdown" },
})

-- Oil setup (default config)
require("oil").setup({
    -- Oil will take over directory buffers (e.g. `vim .` or `:e src/`)
    -- Set to false if you want some other plugin (e.g. netrw) to open when you edit directories.
    default_file_explorer = true,
    -- Id is automatically added at the beginning, and name at the end
    -- See :help oil-columns
    columns = {
        "icon",
        -- "permissions",
        -- "size",
        -- "mtime",
    },
    -- Buffer-local options to use for oil buffers
    buf_options = {
        buflisted = false,
        bufhidden = "hide",
    },
    -- Window-local options to use for oil buffers
    win_options = {
        wrap = false,
        signcolumn = "no",
        cursorcolumn = false,
        foldcolumn = "0",
        spell = false,
        list = false,
        conceallevel = 3,
        concealcursor = "nvic",
    },
    -- Send deleted files to the trash instead of permanently deleting them (:help oil-trash)
    delete_to_trash = false,
    -- Skip the confirmation popup for simple operations (:help oil.skip_confirm_for_simple_edits)
    skip_confirm_for_simple_edits = true,
    -- Selecting a new/moved/renamed file or directory will prompt you to save changes first
    -- (:help prompt_save_on_select_new_entry)
    prompt_save_on_select_new_entry = true,
    -- Oil will automatically delete hidden buffers after this delay
    -- You can set the delay to false to disable cleanup entirely
    -- Note that the cleanup process only starts when none of the oil buffers are currently displayed
    cleanup_delay_ms = 2000,
    lsp_file_methods = {
        -- Enable or disable LSP file operations
        enabled = true,
        -- Time to wait for LSP file operations to complete before skipping
        timeout_ms = 1000,
        -- Set to true to autosave buffers that are updated with LSP willRenameFiles
        -- Set to "unmodified" to only save unmodified buffers
        autosave_changes = false,
    },
    -- Constrain the cursor to the editable parts of the oil buffer
    -- Set to `false` to disable, or "name" to keep it on the file names
    constrain_cursor = "editable",
    -- Set to true to watch the filesystem for changes and reload oil
    watch_for_changes = false,
    -- Keymaps in oil buffer. Can be any value that `vim.keymap.set` accepts OR a table of keymap
    -- options with a `callback` (e.g. { callback = function() ... end, desc = "", mode = "n" })
    -- Additionally, if it is a string that matches "actions.<name>",
    -- it will use the mapping at require("oil.actions").<name>
    -- Set to `false` to remove a keymap
    -- See :help oil-actions for a list of all available actions
    keymaps = {
        ["g?"] = { "actions.show_help", mode = "n" },
        ["<CR>"] = "actions.select",
        ["<C-s>"] = { "actions.select", opts = { vertical = true } },
        ["<C-h>"] = { "actions.select", opts = { horizontal = true } },
        ["<C-t>"] = { "actions.select", opts = { tab = true } },
        ["<C-p>"] = "actions.preview",
        ["<C-c>"] = { "actions.close", mode = "n" },
        ["<C-l>"] = "actions.refresh",
        ["-"] = { "actions.parent", mode = "n" },
        ["_"] = { "actions.open_cwd", mode = "n" },
        ["`"] = { "actions.cd", mode = "n" },
        ["g~"] = { "actions.cd", opts = { scope = "tab" }, mode = "n" },
        ["gs"] = { "actions.change_sort", mode = "n" },
        ["gx"] = "actions.open_external",
        ["g."] = { "actions.toggle_hidden", mode = "n" },
        ["g\\"] = { "actions.toggle_trash", mode = "n" },
    },
    -- Set to false to disable all of the above keymaps
    use_default_keymaps = true,
    view_options = {
        -- Show files and directories that start with "."
        show_hidden = false,
        -- This function defines what is considered a "hidden" file
        is_hidden_file = function(name, bufnr)
            local m = name:match("^%.")
            return m ~= nil
        end,
        -- This function defines what will never be shown, even when `show_hidden` is set
        is_always_hidden = function(name, bufnr)
            return false
        end,
        -- Sort file names with numbers in a more intuitive order for humans.
        -- Can be "fast", true, or false. "fast" will turn it off for large directories.
        natural_order = "fast",
        -- Sort file and directory names case insensitive
        case_insensitive = false,
        sort = {
            -- sort order can be "asc" or "desc"
            -- see :help oil-columns to see which columns are sortable
            { "type", "asc" },
            { "name", "asc" },
        },
        -- Customize the highlight group for the file name
        highlight_filename = function(entry, is_hidden, is_link_target, is_link_orphan)
            return nil
        end,
    },
    -- Extra arguments to pass to SCP when moving/copying files over SSH
    extra_scp_args = {},
    -- Extra arguments to pass to aws s3 when creating/deleting/moving/copying files using aws s3
    extra_s3_args = {},
    -- EXPERIMENTAL support for performing file operations with git
    git = {
        -- Return true to automatically git add/mv/rm files
        add = function(path)
            return false
        end,
        mv = function(src_path, dest_path)
            return false
        end,
        rm = function(path)
            return false
        end,
    },
    -- Configuration for the floating window in oil.open_float
    float = {
        -- Padding around the floating window
        padding = 2,
        -- max_width and max_height can be integers or a float between 0 and 1 (e.g. 0.4 for 40%)
        max_width = 0,
        max_height = 0,
        border = nil,
        win_options = {
            winblend = 0,
        },
        -- optionally override the oil buffers window title with custom function: fun(winid: integer): string
        get_win_title = nil,
        -- preview_split: Split direction: "auto", "left", "right", "above", "below".
        preview_split = "auto",
        -- This is the config that will be passed to nvim_open_win.
        -- Change values here to customize the layout
        override = function(conf)
            return conf
        end,
    },
    -- Configuration for the file preview window
    preview_win = {
        -- Whether the preview window is automatically updated when the cursor is moved
        update_on_cursor_moved = true,
        -- How to open the preview window "load"|"scratch"|"fast_scratch"
        preview_method = "fast_scratch",
        -- A function that returns true to disable preview on a file e.g. to avoid lag
        disable_preview = function(filename)
            return false
        end,
        -- Window-local options to use for preview window buffers
        win_options = {},
    },
    -- Configuration for the floating action confirmation window
    confirmation = {
        -- Width dimensions can be integers or a float between 0 and 1 (e.g. 0.4 for 40%)
        -- min_width and max_width can be a single value or a list of mixed integer/float types.
        -- max_width = {100, 0.8} means "the lesser of 100 columns or 80% of total"
        max_width = 0.9,
        -- min_width = {40, 0.4} means "the greater of 40 columns or 40% of total"
        min_width = { 40, 0.4 },
        -- optionally define an integer/float for the exact width of the preview window
        width = nil,
        -- Height dimensions can be integers or a float between 0 and 1 (e.g. 0.4 for 40%)
        -- min_height and max_height can be a single value or a list of mixed integer/float types.
        -- max_height = {80, 0.9} means "the lesser of 80 columns or 90% of total"
        max_height = 0.9,
        -- min_height = {5, 0.1} means "the greater of 5 columns or 10% of total"
        min_height = { 5, 0.1 },
        -- optionally define an integer/float for the exact height of the preview window
        height = nil,
        border = nil,
        win_options = {
            winblend = 0,
        },
    },
    -- Configuration for the floating progress window
    progress = {
        max_width = 0.9,
        min_width = { 40, 0.4 },
        width = nil,
        max_height = { 10, 0.9 },
        min_height = { 5, 0.1 },
        height = nil,
        border = nil,
        minimized_border = "none",
        win_options = {
            winblend = 0,
        },
    },
    -- Configuration for the floating SSH window
    ssh = {
        border = nil,
    },
    -- Configuration for the floating keymaps help window
    keymaps_help = {
        border = nil,
    },
})


-- Telescope setup & keymaps
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })

require('telescope').setup{}

-- Lualine setup
local colors = {
    fg = '#FAACFE',
    bg = '#EAE4CF',
}

local vesper = {
    normal = {
        a = { fg = colors.fg, bg = 'none', gui = 'bold' },
        b = { fg = colors.fg, bg = 'none', gui = 'bold' },
        c = { fg = colors.fg, bg = 'none', gui = 'bold' },
    },
    insert = { a = { fg = colors.fg, bg = 'none', gui = 'bold' } },
    visual = { a = { fg = colors.fg, bg = 'none', gui = 'bold' } },
    replace = { a = { fg = colors.fg, bg = 'none', gui = 'bold' } },
    inactive = {
        a = { fg = colors.fg, bg = 'none' },
        b = { fg = colors.fg, bg = 'none' },
        c = { fg = colors.fg, bg = 'none' },
    },
}

require("lualine").setup({
    options = {
        theme = vesper,
        component_separators = { left = '', right = '' },
        section_separators = { left = '', right = '' },
    },
    sections = {
        lualine_a = { 'mode' },
        lualine_b = { 'branch', 'diff', 'diagnostics' },
        lualine_c = { 'filename' },
        lualine_x = {
            'encoding',
            {
                'fileformat',
                symbols = {
                    unix = 'unix',
                    dos = 'dos',
                    mac = 'mac',
                },
            },
            {
                'filetype',
                colored = false,
            },
        },
        lualine_y = { 'progress' },
        lualine_z = { 'location' },
    },
})

-- Hlchunk setup
require('hlchunk').setup({
    chunk = {
        enable = true,
        chars = {
            horizontal_line = "─",
            vertical_line = "│",
            left_top = "┌",
            left_bottom = "└",
            right_arrow = "─",
        },
        duration = 200,
        delay = 300,
        style = {
            { fg = "#FAACFE" },
            { fg = "#FF8080" },
        },
    },
    indent = {
        enable = true,
        chars = {
            "│",
        },
        style = {
            "#393939",
        },
    },
    line_num = {
        enable = true,
        style = "#FAACFE"

    },
})

-- Treesitter setup
local setup_treesitter = function()
    local treesitter = require("nvim-treesitter")
    treesitter.setup({})
    local ensure_installed = {
        "vim",
        "vimdoc",
        "rust",
        "c",
        "cpp",
        "go",
        "html",
        "css",
        "javascript",
        "json",
        "lua",
        "markdown",
        "python",
        "typescript",
        "vue",
        "svelte",
        "bash",
        "lua",
        "python",
    }

    local config = require("nvim-treesitter.config")

    local already_installed = config.get_installed()
    local parsers_to_install = {}

    for _, parser in ipairs(ensure_installed) do
        if not vim.tbl_contains(already_installed, parser) then
            table.insert(parsers_to_install, parser)
        end
    end

    if #parsers_to_install > 0 then
        treesitter.install(parsers_to_install)
    end

    local group = vim.api.nvim_create_augroup("TreeSitterConfig", { clear = true })
    vim.api.nvim_create_autocmd("FileType", {
        group = group,
        callback = function(args)
            if vim.list_contains(treesitter.get_installed(), vim.treesitter.language.get_lang(args.match)) then
                vim.treesitter.start(args.buf)
            end
        end,
    })
end

setup_treesitter()

-- Mini features
require("mini.move").setup({})
require("mini.cursorword").setup({})
require("mini.notify").setup({})

-- Gitsigns setup
vim.api.nvim_set_hl(0, "NvimTreeNormalNC", { bg = "none" })
vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
vim.api.nvim_set_hl(0, "NvimTreeSignColumn", { bg = "none" })
vim.api.nvim_set_hl(0, "NvimTreeNormal", { bg = "none" })
vim.api.nvim_set_hl(0, "NvimTreeWinSeparator", { fg = "#2a2a2a", bg = "none" })
vim.api.nvim_set_hl(0, "NvimTreeEndOfBuffer", { bg = "none" })
vim.api.nvim_set_hl(0, 'GitSignsAdd', { fg = '#99FFE4', bg = 'none' })
vim.api.nvim_set_hl(0, 'GitSignsChange', { fg = '#FAACFE', bg = 'none' })
vim.api.nvim_set_hl(0, 'GitSignsDelete', { fg = '#FAACFE', bg = 'none' })

require("gitsigns").setup({
    signs = {
        add = { text = "\u{2590}" }, -- ▏
        change = { text = "\u{2590}" }, -- ▐
        delete = { text = "\u{2590}" }, -- ◦
        topdelete = { text = "\u{25e6}" }, -- ◦
        changedelete = { text = "\u{25cf}" }, -- ●
        untracked = { text = "\u{25cb}" }, -- ○
    },
    signcolumn = true,
    current_line_blame = false,
})

-- Mason setup
require("mason").setup({})

-- ============================================================================
-- LSP, Linting, Formatting & Completion
-- ============================================================================
local diagnostic_signs = {
    Error = " ",
    Warn = " ",
    Hint = "",
    Info = "",
}

vim.diagnostic.config({
    virtual_text = { prefix = "●", spacing = 4 },
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = diagnostic_signs.Error,
            [vim.diagnostic.severity.WARN] = diagnostic_signs.Warn,
            [vim.diagnostic.severity.INFO] = diagnostic_signs.Info,
            [vim.diagnostic.severity.HINT] = diagnostic_signs.Hint,
        },
    },
    underline = true,
    update_in_insert = false,
    severity_sort = true,
    float = {
        border = "rounded",
        source = "always",
        header = "",
        prefix = "",
        focusable = false,
        style = "minimal",
    },
})

do
    local orig = vim.lsp.util.open_floating_preview
    function vim.lsp.util.open_floating_preview(contents, syntax, opts, ...)
        opts = opts or {}
        opts.border = opts.border or "rounded"
        return orig(contents, syntax, opts, ...)
    end
end

local function lsp_on_attach(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if not client then
        return
    end

    local bufnr = ev.buf
    local opts = { noremap = true, silent = true, buffer = bufnr }

    vim.keymap.set("n", "<leader>gd", function()
        require("fzf-lua").lsp_definitions({ jump_to_single_result = true })
    end, opts)

    vim.keymap.set("n", "<leader>gD", vim.lsp.buf.definition, opts)

    vim.keymap.set("n", "<leader>gS", function()
        vim.cmd("vsplit")
        vim.lsp.buf.definition()
    end, opts)

    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)

    vim.keymap.set("n", "<leader>D", function()
        vim.diagnostic.open_float({ scope = "line" })
    end, opts)
    vim.keymap.set("n", "<leader>d", function()
        vim.diagnostic.open_float({ scope = "cursor" })
    end, opts)
    vim.keymap.set("n", "<leader>nd", function()
        vim.diagnostic.jump({ count = 1 })
    end, opts)

    vim.keymap.set("n", "<leader>pd", function()
        vim.diagnostic.jump({ count = -1 })
    end, opts)

    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)

    vim.keymap.set("n", "<leader>fd", function()
        require("fzf-lua").lsp_definitions({ jump_to_single_result = true })
    end, opts)
    vim.keymap.set("n", "<leader>fr", function()
        require("fzf-lua").lsp_references()
    end, opts)
    vim.keymap.set("n", "<leader>ft", function()
        require("fzf-lua").lsp_typedefs()
    end, opts)
    vim.keymap.set("n", "<leader>fs", function()
        require("fzf-lua").lsp_document_symbols()
    end, opts)
    vim.keymap.set("n", "<leader>fw", function()
        require("fzf-lua").lsp_workspace_symbols()
    end, opts)
    vim.keymap.set("n", "<leader>fi", function()
        require("fzf-lua").lsp_implementations()
    end, opts)

    if client:supports_method("textDocument/codeAction", bufnr) then
        vim.keymap.set("n", "<leader>oi", function()
            vim.lsp.buf.code_action({
                context = { only = { "source.organizeImports" }, diagnostics = {} },
                apply = true,
                bufnr = bufnr,
            })
            vim.defer_fn(function()
                vim.lsp.buf.format({ bufnr = bufnr })
            end, 50)
        end, opts)
    end
end

vim.api.nvim_create_autocmd("LspAttach", { group = augroup, callback = lsp_on_attach })

vim.keymap.set("n", "<leader>q", function()
    vim.diagnostic.setloclist({ open = true })
end, { desc = "Open diagnostic list" })
vim.keymap.set("n", "<leader>dl", vim.diagnostic.open_float, { desc = "Show line diagnostics" })

require("blink.cmp").setup({
    keymap = {
        preset = "none",
        ["<C-Space>"] = { "show", "hide" },
        ["<CR>"] = { "accept", "fallback" },
        ["<C-j>"] = { "select_next", "fallback" },
        ["<C-k>"] = { "select_prev", "fallback" },
        ["<Tab>"] = { "snippet_forward", "fallback" },
        ["<S-Tab>"] = { "snippet_backward", "fallback" },
    },
    appearance = { nerd_font_variant = "mono" },
    completion = { menu = { auto_show = true } },
    sources = { default = { "lsp", "path", "buffer", "snippets" } },
    snippets = {
        expand = function(snippet)
            require("luasnip").lsp_expand(snippet)
        end,
    },

    fuzzy = {
        implementation = "prefer_rust",
        prebuilt_binaries = { download = true },
    },
})

vim.lsp.config["*"] = {
    capabilities = require("blink.cmp").get_lsp_capabilities(),
}

vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            diagnostics = { globals = { "vim" } },
            telemetry = { enable = false },
        },
    },
})
vim.lsp.config("pyright", {})
vim.lsp.config("bashls", {})
vim.lsp.config("ts_ls", {})
vim.lsp.config("gopls", {})
vim.lsp.config("clangd", {})


vim.lsp.enable({
    "lua_ls",
    "pyright",
    "bashls",
    "ts_ls",
    "gopls",
    "clangd",
    "efm",
})

-- ============================================================================
-- FLOATING TERMINAL
-- ============================================================================
vim.api.nvim_create_autocmd("TermClose", {
    group = augroup,
    callback = function()
        if vim.v.event.status == 0 then
            vim.api.nvim_buf_delete(0, {})
        end
    end,
})

vim.api.nvim_create_autocmd("TermOpen", {
    group = augroup,
    callback = function()
        vim.opt_local.number = false
        vim.opt_local.relativenumber = false
        vim.opt_local.signcolumn = "no"
    end,
})

local terminal_state = { buf = nil, win = nil, is_open = false }

local function FloatingTerminal()
    if terminal_state.is_open and terminal_state.win and vim.api.nvim_win_is_valid(terminal_state.win) then
        vim.api.nvim_win_close(terminal_state.win, false)
        terminal_state.is_open = false
        return
    end

    if not terminal_state.buf or not vim.api.nvim_buf_is_valid(terminal_state.buf) then
        terminal_state.buf = vim.api.nvim_create_buf(false, true)
        vim.bo[terminal_state.buf].bufhidden = "hide"
    end

    local width = math.floor(vim.o.columns * 0.8)
    local height = math.floor(vim.o.lines * 0.8)
    local row = math.floor((vim.o.lines - height) / 2)
    local col = math.floor((vim.o.columns - width) / 2)

    terminal_state.win = vim.api.nvim_open_win(terminal_state.buf, true, {
        relative = "editor",
        width = width,
        height = height,
        row = row,
        col = col,
        style = "minimal",
        border = "rounded",
    })

    vim.wo[terminal_state.win].winblend = 0
    vim.wo[terminal_state.win].winhighlight = "Normal:FloatingTermNormal,FloatBorder:FloatingTermBorder"
    vim.api.nvim_set_hl(0, "FloatingTermNormal", { bg = "none" })
    vim.api.nvim_set_hl(0, "FloatingTermBorder", { bg = "none" })

    local has_terminal = false
    local lines = vim.api.nvim_buf_get_lines(terminal_state.buf, 0, -1, false)
    for _, line in ipairs(lines) do
        if line ~= "" then
            has_terminal = true
            break
        end
    end
    if not has_terminal then
        vim.fn.termopen(os.getenv("SHELL"))
    end

    terminal_state.is_open = true
    vim.cmd("startinsert")

    vim.api.nvim_create_autocmd("BufLeave", {
        buffer = terminal_state.buf,
        callback = function()
            if terminal_state.is_open and terminal_state.win and vim.api.nvim_win_is_valid(terminal_state.win) then
                vim.api.nvim_win_close(terminal_state.win, false)
                terminal_state.is_open = false
            end
        end,
        once = true,
    })
end

vim.keymap.set("n", "<leader>t", FloatingTerminal, { noremap = true, silent = true, desc = "Toggle floating terminal" })
vim.keymap.set("t", "<Esc>", function()
    if terminal_state.is_open and terminal_state.win and vim.api.nvim_win_is_valid(terminal_state.win) then
        vim.api.nvim_win_close(terminal_state.win, false)
        terminal_state.is_open = false
    end
end, { noremap = true, silent = true, desc = "Close floating terminal" })
