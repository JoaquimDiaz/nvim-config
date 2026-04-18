local gh = function(x) return 'https://github.com/' .. x end

vim.pack.add({
  gh('nvim-lua/plenary.nvim'),
  gh('BurntSushi/ripgrep'),
  gh('nvim-telescope/telescope-fzf-native.nvim'),
  gh('nvim-telescope/telescope.nvim')
})

local nmap = function(key, act)
  vim.keymap.set('n', key, act, { silent = true})
end

local home      = vim.fn.expand("~")
local conf_dir  = vim.fn.expand("~/.config")
local notes_dir = vim.fn.expand("~/.notes")

local builtin   = require('telescope.builtin')

local find_home = function()
  builtin.find_files({ cwd = home })
end
local home_grep = function()
  builtin.live_grep({ cwd = home })
end
local find_conf = function()
  builtin.find_files({ cwd = conf_dir })
end
local find_notes = function()
  builtin.find_files({ cwd = notes_dir })
end
local search_history = function()
  builtin.oldfiles()
end

nmap('<leader>ff', builtin.find_files)
nmap('<leader>fF', find_home)
nmap('<leader>fg', builtin.live_grep)
nmap('<leader>fG', home_grep)
nmap('<leader>fb', builtin.buffers)
nmap('<leader>fh', builtin.help_tags)
nmap('<leader>fc', find_conf)
nmap('<leader>fo', search_history)
nmap('<leader>fR', vim.lsp.buf.rename)
nmap('<leader>fn', find_notes)
