require("neo-tree").setup({
  close_if_last_window = true,

  filesystem = {
    follow_current_file = {
      enabled = true,
    },

    hijack_netrw_behavior = "open_default",

    use_libuv_file_watcher = true,

    filtered_items = {
      visible = true,
      hide_dotfiles = false,
      hide_gitignored = false,
    },
  },

  window = {
    width = 35,
    position = "right",

    mappings = {
      ["<space>"] = "none",
      ["<cr>"] = "open",
      ["o"] = "open",
      ["l"] = "open",
      ["h"] = "open",
      ["s"] = "open_split",
      ["v"] = "open_vsplit",
      ["t"] = "open_tabnew",
      ["a"] = "add",
      ["d"] = "delete",
      ["r"] = "rename",
      ["c"] = "copy",
      ["m"] = "move",
      ["q"] = "close_window",
    },
  },
})

local map = vim.keymap.set

map("n", "<leader>e", "<cmd>Neotree toggle<cr>", {
  desc = "Explorer",
})

map("n", "<leader>E", "<cmd>Neotree reveal<cr>", {
  desc = "Reveal Current File",
})
