local SECTION_PAT = "^-- │ .+"

-- Combined foldexpr: section headers at level 1, TS folds nested inside
_G.c_foldexpr = function(lnum)
  local line = vim.api.nvim_buf_get_lines(0, lnum - 1, lnum, false)[1] or ""

  if line:match(SECTION_PAT) then
    return ">1"  -- section header starts a fold
  end

  -- Get treesitter fold level and bump it so TS folds nest under sections
  local ts = vim.treesitter.foldexpr(lnum)
  if ts == "0" or ts == 0 then return "1" end  -- inside a section, keep at 1

  -- ts returns strings like ">2", "3", "=", etc.
  local n = tonumber(tostring(ts):match("%d+"))
  if n then
    return tostring(n + 1)  -- shift TS levels up so they nest under sections
  end
  return ts
end

vim.opt_local.foldmethod = "expr"
vim.opt_local.foldexpr   = "v:lua.c_foldexpr(v:lnum)"
vim.opt_local.foldlevel  = 99

-- Jump between section headers
local opts = { buffer = true, silent = true }
local VIM_PAT = "^-- │"

vim.keymap.set("n", "]s", function()
  vim.fn.search(VIM_PAT, "W")
end, opts)
vim.keymap.set("n", "[s", function()
  vim.fn.search(VIM_PAT, "bW")
end, opts)
