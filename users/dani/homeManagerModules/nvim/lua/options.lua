vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.opt.termguicolors = true
vim.cmd.colorscheme("catppuccin-macchiato")


local opt = vim.opt

-- tabs are spaces
opt.expandtab = true -- Use spaces instead of tabs
opt.tabstop = 4 -- Length of a tab
opt.shiftwidth = 4 -- Size of one indent
opt.softtabstop = 4
opt.smartindent = true -- Smart indent when starting a new line

-- Auto save every 0.5 seconds when cursor is not used
opt.updatetime = 500
vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
  callback = function()
    if vim.bo.modified
        and vim.bo.buftype == ""
        and vim.api.nvim_buf_get_name(0) ~= "" then
      vim.cmd("silent update")
    end
  end,
})

opt.ignorecase = true -- Ignore case searches
opt.smartcase = true -- Don't ignore case if search includes capitals

opt.autowrite = true -- Enable auto write
opt.clipboard = ""
opt.conceallevel = 2 -- conceal things like markdown
opt.confirm = true -- Confirm to save changes before exiting modified buffer. If auto save works shouldn't really be used unless maybe for new files?
opt.cursorline = true -- Highlight the screen line of the cursor. Will make screen redrawing slower.
opt.enc = "utf-8"
opt.fillchars = {
  foldopen = "",
  foldclose = "",
  fold = " ",
  foldsep = " ",
  diff = "╱",
  eob = " ",
}
opt.foldlevel = 99 -- which level of folds to close
opt.foldmethod = "indent" -- folds are created based on equal indent
opt.foldtext = ""
-- TODO: how do I even fold
opt.formatoptions = "jcrqlnt" -- TODO: check this cause without textwidth c does't work. Also numbered lists don't continue
opt.grepformat = "%f:%l:%c:%m" -- format outputed by the grep program (below)
opt.grepprg = "rg --vimgrep"
opt.jumpoptions = "view"
opt.laststatus = 3 -- global statusline
opt.linebreak = true -- Wrap lines at convenient points when wrap is turned on
opt.list = true -- Show some invisible characters tabs, spaces
opt.mouse = "a" -- Enable mouse in all modes
opt.number = true -- Print line numbers
-- TODO: could set pumborder
opt.pumblend = 15 -- Transperancy for completion popup
opt.pumheight = 10 -- Maximum number of entries in a popup
opt.scrolloff = 4 -- Lines of context
opt.shortmess:append({ I = true, c = true, C = true }) -- Supress some messages
opt.signcolumn = "yes" -- Always show the signcolumn, otherwise it would shift the text each time
opt.spell = true
opt.splitbelow = true -- Put new windows below current
opt.splitkeep = "screen"
opt.splitright = true -- Put new windows right of current
-- TODO: statusline
opt.termguicolors = true -- True color support
opt.timeoutlen = 300 -- Lower than default (1000) to quickly trigger which-key
opt.undofile = true -- Save undo history for when reopening buffer
opt.undolevels = 10000
opt.virtualedit = "block" -- Allow cursor to move where there is no text in visual block mode
opt.wildmode = "longest:full,full" -- Command-line completion mode
opt.wildoptions = "fuzzy,pum"
opt.winminwidth = 5 -- Minimum window width
opt.wrap = false -- Disable line wrap
