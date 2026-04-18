-- ┌────────────────────┐
-- │ 1. OPTIONS         │
-- └────────────────────┘
-- Command result is now a buffer than can be viewed with 'g<'
require("vim._core.ui2").enable({})

-- * Colorscheme
vim.pack.add({'https://github.com/blazkowolf/gruber-darker.nvim'})
vim.cmd.colorscheme("gruber-darker")

-- - Override class type with a saphire blue
vim.api.nvim_set_hl(0, "@lsp.type.class", { fg = "#7AA2F7" })

-- * Global options
vim.o.clipboard      = "unnamedplus"
vim.o.signcolumn     = "yes"
vim.o.number         = true
vim.o.relativenumber = true
vim.o.cursorline     = true
vim.o.wrap	         = false
vim.o.winborder      = "rounded"

vim.o.undofile       = true

vim.o.scrolloff    = 10
vim.o.tabstop      = 4
vim.o.shiftwidth   = 4
vim.o.expandtab    = true
vim.o.softtabstop  = 4
vim.o.smartindent  = true

if vim.g.vscode then
  vim.o.cmdheight = 0
end

-- folds
vim.opt.foldmethod = "marker"
vim.opt.foldlevel  = 99

-- ┌────────────────────┐
-- │ 2. LSP             │
-- └────────────────────┘
vim.lsp.enable({
  "lua_ls",
  "pyright",
  "clangd"
  -- "hls"
})

-- ┌────────────────────┐
-- │ 3. KEYBINDS        │
-- └────────────────────┘
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local nmap = function(key, act)
  vim.keymap.set("n", key, act, { silent = true })
end

-- * LSP
nmap("<leader>ld", vim.lsp.buf.definition)
nmap("<leader>lr", vim.lsp.buf.references)
nmap("<leader>le", vim.diagnostic.open_float)
nmap('<leader>lR', vim.lsp.buf.rename)

-- * Navigation
nmap("]d", function() vim.diagnostic.jump({ count = 1, float = true }) end)
nmap("[d", function() vim.diagnostic.jump({ count =-1, float = true }) end)
nmap("[q", ":cprev<CR>")
nmap("]q", ":cnext<CR>")
nmap("[Q", ":cfirst<CR>")
nmap("]Q", ":clast<CR>")

nmap("zK", "zk")
nmap("zJ", "zj")

-- Navigate between fold top section
local section_pat = [[\v^\S.*\{\{\{\s*$]]

vim.keymap.set("n", "zj", function()
  vim.fn.search(section_pat, "W")
end, { silent = true })

vim.keymap.set("n", "zk", function()
  vim.fn.search(section_pat, "bW")
end, { silent = true })

nmap("<TAB>", "za")
nmap("<C-i>", "<C-i>")

vim.keymap.set('n', '<S-TAB>', function()
  if vim.wo.foldlevel == 0 then
    vim.cmd('normal! zR')
  else
    vim.cmd('normal! zM')
  end
end)

-- * Quickfix
local toggle_quickfix = function()
  for _, win in ipairs(vim.fn.getwininfo()) do
    if win.quickfix == 1 then
      vim.cmd("cclose")
      return
    end
  end
  vim.cmd("copen")
end

nmap("<leader>qq", toggle_quickfix)

-- * Toggle
nmap("\\w", function() vim.o.wrap = not vim.o.wrap end)
nmap("\\h", function() vim.o.hlsearch = not vim.o.hlsearch end)
nmap("\\c", function()
  vim.opt.colorcolumn = (vim.opt.colorcolumn:get()[1] ~= nil) and "" or "100"
end)

-- * Buffer
nmap("<leader>bd", ":bd<CR>")
-- nmap("[b", 	   ":bp<CR>")
-- nmap("]b", 	   ":bn<CR>")
nmap("H", ":bp<CR>")
nmap("L", ":bn<CR>")

-- * Others
local clear_trailling_space = function()
        local view = vim.fn.winsaveview()
        vim.cmd("%s/\\s\\+$//e")
        vim.fn.winrestview(view)
end

nmap("<leader>ot", clear_trailling_space)

-- ┌────────────────────┐
-- │ 4. PLUGINS         │
-- └────────────────────┘
vim.pack.add({
    "https://github.com/nvimdev/hlsearch.nvim",
})

require("hlsearch").setup()

-- ┌────────────────────┐
-- │ 5. OTHERS          │
-- └────────────────────┘
-- * Highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("highlight_yank", { clear = true }),
  callback = function()
    vim.hl.on_yank({ higroup = "IncSearch", timeout = 200 })
  end,
})

-- * Autocompletion
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
    end
  end,
})

vim.opt.completeopt = { 'menu', 'menuone', 'noinsert', 'fuzzy', 'popup' }
vim.keymap.set('i', '<M-SPACE>', function() vim.lsp.completion.get() end)
