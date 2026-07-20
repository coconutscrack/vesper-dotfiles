return {
    "shellRaining/hlchunk.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
        chunk = {
            enable = true,
            chars = {
                horizontal_line = "─",
                vertical_line = "│",
                left_top = "┌",
                left_bottom = "└",
                -- left_top = "╭",
                -- left_bottom = "╰",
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
                -- "│",
                "¦",
            },
            style = {
                "#282828",
            },
        },
        line_num = {
            enable = true,
            style = "#FAACFE"

        },
    }
}
