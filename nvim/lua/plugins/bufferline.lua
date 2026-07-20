return {
  'akinsho/bufferline.nvim',
  version = "*",
  dependencies = {
    {
      'nvim-tree/nvim-web-devicons',
      opts = {
        color_icons = true
      }
    },
  },
  config = function()
    local vesper_bufferline = require('vesper').bufferline.highlights
    require('bufferline').setup({
      options = {
        close_command = "",
        show_buffer_close_icons = false,
        right_mouse_command = "",
        max_name_length = 16,
        max_prefix_length = 16,
        indicator = {
          icon = '▎',             -- This should be omitted if indicator style is not 'icon'
          style = 'icon',
        },
        show_buffer_icons = false,  -- Show filetype icons
        color_icons = true,
        hover = {                   -- Reveal close on hover
          enabled = true,
          delay = 0,
          reveal = {'close'}
        },
        diagnostics_indicator = function(count, level, diagnostics_dict, context)
          local icon = level:match("error") and " " or " "
          return " " .. icon .. count
        end,
      },
      -- Extend vesper bufferline default highlights
      highlights = vim.tbl_deep_extend("force", vesper_bufferline, {
        fill = {
          bg = "#101010",
        },
        background = {
          bg = "#101010",
        },
        buffer_visible = {
          bg = '#101010',
        },
        buffer_selected = {
          bg = "#101010",
          fg = "#FFFFFF",
          bold = false,
          italic = false,
        },
        close_button = {
          bg = '#101010',
        },
        modified_visible = {
          fg = '#FFC799',
        },
        separator = {
          fg = '#101010',
          bg = '#101010',
        },
        indicator_visible = {
          fg = '#FFFFFF',
          bg = '#101010',
        },
        indicator_selected = {
          fg = '#FFFFFF',
          bg = '#101010',
        },
        pick = {
          bold = false,
          italic = false,
        },
        pick_selected = {
          bold = false,
          italic = false,
        },
        pick_visible = {
          bold = false,
          italic = false,
        },
        trunc_marker = {
          bg = '#101010',
        }
      }),
    })
  end
}
