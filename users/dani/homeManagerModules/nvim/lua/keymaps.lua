local map = vim.keymap.set

-- better up/down
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { desc = "Down", expr = true, silent = true })
map({ "n", "x" }, "<Down>", "v:count == 0 ? 'gj' : 'j'", { desc = "Down", expr = true, silent = true })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { desc = "Up", expr = true, silent = true })
map({ "n", "x" }, "<Up>", "v:count == 0 ? 'gk' : 'k'", { desc = "Up", expr = true, silent = true })

-- Move to window using the <ctrl> hjkl keys
map("n", "<C-h>", "<C-w>h", { desc = "Go to Left Window", remap = true })
map("n", "<C-j>", "<C-w>j", { desc = "Go to Lower Window", remap = true })
map("n", "<C-k>", "<C-w>k", { desc = "Go to Upper Window", remap = true })
map("n", "<C-l>", "<C-w>l", { desc = "Go to Right Window", remap = true })

-- Resize window using <ctrl> arrow keys
map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase Window Height" })
map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease Window Height" })
map("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease Window Width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase Window Width" })

-- Move Lines
map("n", "<A-j>", "<cmd>execute 'move .+' . v:count1<cr>==", { desc = "Move Down" })
map("n", "<A-k>", "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = "Move Up" })
map("i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Down" })
map("i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Up" })
map("v", "<A-j>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = "Move Down" })
map("v", "<A-k>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = "Move Up" })

-- buffers
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next Buffer" })
map("n", "<leader><Tab>", "<cmd>e #<cr>", { desc = "Switch to Other Buffer" })

-- Add escape functionality
map({ "i", "n", "s" }, "<esc>", function()
  vim.cmd("noh")
  return "<esc>"
end, { expr = true, desc = "Clear search highlights, " })

-- Reload
map("n", "<leader>ur", "<Cmd>nohlsearch<Bar>diffupdate<Bar>normal! <C-L><CR>", { desc = "Redraw / Clear hlsearch / Diff Update" })

-- Add undo break-points
map("i", ",", ",<c-g>u")
map("i", ".", ".<c-g>u")
map("i", ";", ";<c-g>u")

--keywordprg
map("n", "<leader>K", "<cmd>norm! K<cr>", { desc = "Keywordprg" })

-- reselect visual block after indent
map("x", "<", "<gv")
map("x", ">", ">gv")

-- commenting
map("n", "gco", "o<esc>Vcx<esc><cmd>normal gcc<cr>fxa<bs>", { desc = "Add Comment Below" })
map("n", "gcO", "O<esc>Vcx<esc><cmd>normal gcc<cr>fxa<bs>", { desc = "Add Comment Above" })

-- new buffer
map("n", "<leader>fn", "<cmd>enew<cr>", { desc = "New File" })

-- TODO: look into these lists
--[[
-- location list
map("n", "<leader>xl", function()
  local success, err = pcall(vim.fn.getloclist(0, { winid = 0 }).winid ~= 0 and vim.cmd.lclose or vim.cmd.lopen)
  if not success and err then
    vim.notify(err, vim.log.levels.ERROR)
  end
end, { desc = "Location List" })

-- quickfix list
map("n", "<leader>xq", function()
  local success, err = pcall(vim.fn.getqflist({ winid = 0 }).winid ~= 0 and vim.cmd.cclose or vim.cmd.copen)
  if not success and err then
    vim.notify(err, vim.log.levels.ERROR)
  end
end, { desc = "Quickfix List" })

map("n", "[q", vim.cmd.cprev, { desc = "Previous Quickfix" })
map("n", "]q", vim.cmd.cnext, { desc = "Next Quickfix" })
]]

-- TODO: look into diagnostics
--[[
-- diagnostic
local diagnostic_goto = function(next, severity)
  return function()
    vim.diagnostic.jump({
      count = (next and 1 or -1) * vim.v.count1,
      severity = severity and vim.diagnostic.severity[severity] or nil,
      float = true,
    })
  end
end
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line Diagnostics" })
map("n", "]d", diagnostic_goto(true), { desc = "Next Diagnostic" })
map("n", "[d", diagnostic_goto(false), { desc = "Prev Diagnostic" })
map("n", "]e", diagnostic_goto(true, "ERROR"), { desc = "Next Error" })
map("n", "[e", diagnostic_goto(false, "ERROR"), { desc = "Prev Error" })
map("n", "]w", diagnostic_goto(true, "WARN"), { desc = "Next Warning" })
map("n", "[w", diagnostic_goto(false, "WARN"), { desc = "Prev Warning" })
]]

--TODO: figure out block formatting wihtout LazyVim
--[[
map({ "n", "x" }, "<leader>cf", function()
  LazyVim.format({ force = true })
end, { desc = "Format" })
]]

-- TODO: looks interesting for markdown
--[[
Snacks.toggle.option("conceallevel", {
  off = 0,
  on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2,
  name = "Conceal Level"
}):map("<leader>uc")
]]

-- coul also be useful: Snacks.toggle.profiler():map("<leader>dpp")

map("n", "<leader>wl", "<cmd>set wrap!<cr>", { desc = "Toggle Wrap" })


-- Could be useful for debugging
--[[
map("n", "<leader>ui", vim.show_pos, { desc = "Inspect Pos" })
map("n", "<leader>uI", function() vim.treesitter.inspect_tree() vim.api.nvim_input("I") end, { desc = "Inspect Tree" })
]]


-- windows
map("n", "<leader>wh", "<C-W>s", { desc = "Split Window Below"}) -- horizontal
map("n", "<leader>wv", "<C-W>v", { desc = "Split Window Right"}) -- vertical
map("n", "<leader>wd", "<C-W>c", { desc = "Delete Window"})


-- tabs
map("n", "<leader>tt", "<cmd>tabnew<cr>", { desc = "New Tab" })
map("n", "<leader>tl", "<cmd>tabnext<cr>", { desc = "Next Tab" })
map("n", "<leader>th", "<cmd>tabprevious<cr>", { desc = "Previous Tab" })
map("n", "<leader>t$", "<cmd>tablast<cr>", { desc = "Last Tab" })
map("n", "<leader>t0", "<cmd>tabfirst<cr>", { desc = "First Tab" })
map("n", "<leader>to", "<cmd>tabonly<cr>", { desc = "Close Other Tabs" })
map("n", "<leader>td", "<cmd>tabclose<cr>", { desc = "Close Tab" })

-- scroll the view without moving the cursor
map("n", "<C-A-j>", "<C-e>", { desc = "Scroll Down" })
map("n", "<C-A-k>", "<C-y>", { desc = "Scroll Up" })
map("n", "<C-A-h>", "zh", { desc = "Scroll Left" })
map("n", "<C-A-l>", "zl", { desc = "Scroll Right" })


-- clipboard
vim.keymap.set("x", "<C-y>", function()
  local old = vim.fn.getreg('"')
  local oldtype = vim.fn.getregtype('"')

  vim.cmd('normal! y')

  local text = vim.fn.getreg('"')
  vim.fn.setreg('+', text, vim.fn.getregtype('"'))

  vim.fn.setreg('"', old, oldtype)
end, { desc = "Yank Selection to System Clipboard" })
vim.keymap.set("n", "<C-y>", function()
  local old = vim.fn.getreg('"')
  local oldtype = vim.fn.getregtype('"')

  vim.cmd('normal! yy')

  local text = vim.fn.getreg('"')
  vim.fn.setreg('+', text, vim.fn.getregtype('"'))

  vim.fn.setreg('"', old, oldtype)
end, { desc = "Yank Line to System Clipboard" })
--map("n", "<C-y>", '"+yy', { desc = "Yank Line to System Clipboard" })
--map("x", "<C-y>", '"+y', { desc = "Yank Selection to System Clipboard" })
map({ "n", "x" }, "<C-p>", '"+p', { desc = "Paste from System Clipboard" })
map({ "n", "x" }, "<C-A-p>", '"0p', { desc = "Paste Last Yank" }) -- most recent yank (doesn't get overwritten by delete)
