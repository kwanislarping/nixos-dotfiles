-- Disable line warping
vim.opt.wrap = false
vim.opt.list = true
vim.opt.listchars = { extends = "", precedes = "",tab = "  ", trail = "·" }

-- Use 4 spaces on Tab
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

-- QOL
vim.opt.number = true
vim.opt.termguicolors = true
vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"

-- Colorscheme with transparent bg
vim.cmd.colorscheme("tokyonight-night")
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })

-- Brighter comments and line numbers
vim.api.nvim_set_hl(0, "Comment", { fg = "#9aa5ce", italic = true })
vim.api.nvim_set_hl(0, "LineNr", { fg = "#7aa2f7" })
vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#c0caf5", bold = true })
