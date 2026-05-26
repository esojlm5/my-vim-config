-- Define highlight groups
vim.api.nvim_set_hl(0, "ActiveWindowCursorLine", { bg = "#3b3b3b" }) -- medium grey for high contrast
vim.api.nvim_set_hl(0, "InactiveWindowCursorLine", { bg = "NONE" }) -- no highlight for inactive

-- Create augroup
local group = vim.api.nvim_create_augroup("HighlightActiveWindow", { clear = true })

-- Autocommands for window enter/leave
vim.api.nvim_create_autocmd("WinEnter", {
  group = group,
  callback = function()
    vim.wo.cursorline = true
    vim.wo.winhighlight = "CursorLine:ActiveWindowCursorLine"
  end,
})

vim.api.nvim_create_autocmd("WinLeave", {
  group = group,
  callback = function()
    vim.wo.cursorline = false
    vim.wo.winhighlight = "CursorLine:InactiveWindowCursorLine"
  end,
})

local hl = vim.api.nvim_set_hl

-- Floating windows
hl(0, "NormalFloat", { bg = "none" })
hl(0, "FloatBorder", { bg = "none" })
hl(0, "Pmenu", { bg = "none" }) -- Completion menu
hl(0, "PmenuSel", { bg = "#3c3836" }) -- Selected item in completion (optional contrast)
hl(0, "WhichKeyFloat", { bg = "none" })
hl(0, "WhichKeyBorder", { bg = "none" })
-- hl(0, "TelescopeNormal", { bg = "none" })
-- hl(0, "TelescopeBorder", { bg = "none" })
-- hl(0, "TelescopePromptNormal", { bg = "none" })
-- hl(0, "TelescopePromptBorder", { bg = "none" })
-- hl(0, "TelescopeResultsNormal", { bg = "none" })
-- hl(0, "TelescopeResultsBorder", { bg = "none" })
-- hl(0, "TelescopePreviewNormal", { bg = "none" })
-- hl(0, "TelescopePreviewBorder", { bg = "none" })

-- Main background
hl(0, "Normal", { bg = "none" })
hl(0, "NormalNC", { bg = "none" })
hl(0, "SignColumn", { bg = "none" })
hl(0, "StatusLine", { bg = "none" })

-- ~/.config/nvim/lua/config/highlights.lua

hl(0, "BufferLineFill", { bg = "none" })
hl(0, "BufferLineBackground", { bg = "none", fg = "#928374" })
hl(0, "BufferLineTab", { bg = "none", fg = "#928374" })
hl(0, "BufferLineTabSelected", { bg = "#3c3836", fg = "#ebdbb2", bold = true })
hl(0, "BufferLineSeparator", { fg = "#3c3836", bg = "none" })
hl(0, "BufferLineSeparatorSelected", { fg = "#3c3836", bg = "none" })
hl(0, "BufferLineSeparatorVisible", { fg = "#3c3836", bg = "none" })
