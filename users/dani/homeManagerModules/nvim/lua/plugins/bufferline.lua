-- there is a bit of redundency with this and the tabs
-- TODO: clear that up
require("bufferline").setup({
  options = {
    mode = "buffers",

    -- Don't show the bufferline when there is only one buffer
    always_show_bufferline = false,

    -- Show close buttons
    show_close_icon = true,
    show_buffer_close_icons = true,

    -- Don't display the tab pages section
    show_tab_indicators = false,

    -- How buffers are sorted
    sort_by = "insert_after_current",

    -- Display a separator between buffers
    separator_style = "slant",

    -- Don't let the bufferline take over too much space
    max_name_length = 18,
    max_prefix_length = 15,

    -- Show diagnostics from LSP
    diagnostics = "nvim_lsp",

    -- Show modified indicator
    modified_icon = "●",

    -- Show file icons
    indicator = {
      style = "icon",
    },

    -- Don't show buffers that aren't actually listed
    custom_filter = function(buf_number)
      return vim.bo[buf_number].buflisted
    end,
  },
})

local map = vim.keymap.set

-- Navigate buffers
map("n", "<S-h>", "<cmd>BufferLineCyclePrev<cr>", {
  desc = "Previous Buffer",
})

map("n", "<S-l>", "<cmd>BufferLineCycleNext<cr>", {
  desc = "Next Buffer",
})

-- Move buffers
map("n", "<A-h>", "<cmd>BufferLineMovePrev<cr>", {
  desc = "Move Buffer Left",
})

map("n", "<A-l>", "<cmd>BufferLineMoveNext<cr>", {
  desc = "Move Buffer Right",
})

-- Close current buffer
map("n", "<leader>bd", "<cmd>bdelete<cr>", {
  desc = "Delete Buffer",
})

-- Pick a buffer by letter
map("n", "<leader>bp", "<cmd>BufferLinePick<cr>", {
  desc = "Pick Buffer",
})
