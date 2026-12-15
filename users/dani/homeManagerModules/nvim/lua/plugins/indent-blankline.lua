require("ibl").setup({
    scope = {
        enabled = true,
        show_start = false,
        show_end = false,
        show_exact_scope = true,
        highlight = "IblScope",
    },
})

vim.api.nvim_set_hl(0, "IblScope", {
  bold = true,
})
