local gh = function(x) return 'https://github.com/nvim-mini/' .. x end

vim.pack.add({
	gh('mini.files'),
    gh('mini.icons'),
    gh('mini.pairs'),
    gh('mini.jump'),
    gh('mini.jump2d'),
    gh('mini.snippets')
})

require('mini.icons').setup()
require('mini.pairs').setup()
require('mini.files').setup()
require('mini.jump').setup()
require('mini.jump2d').setup()

-- mini.file config
local open_current_dir = function()
  require('mini.files').open(vim.loop.cwd())
end
local open_file_dir = function()
  local file = vim.api.nvim_buf_get_name(0)
  require('mini.files').open(file)
end

vim.keymap.set('n', '<leader>ed', open_current_dir)
vim.keymap.set('n', '<leader>ef', open_file_dir)

-- mini.snippets config
local gen_loader = require('mini.snippets').gen_loader
require('mini.snippets').setup({
  snippets = {
    -- Load custom file with global snippets first
    gen_loader.from_file('~/.config/nvim/snippets/global.json'),

    -- Load snippets based on current language by reading files from
    -- "snippets/" subdirectories from 'runtimepath' directories.
    gen_loader.from_lang(),
  },
})
