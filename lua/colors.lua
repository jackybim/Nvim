

vim.cmd [[
  augroup CustomHighlights
    autocmd!
    " Giữ background cho cửa sổ chính (code)
    autocmd ColorScheme * lua vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })
    
    " Lệnh override cho Terminal (nếu dùng plugin như toggleterm)
    autocmd ColorScheme * lua vim.api.nvim_set_hl(0, "Terminal", { bg = "NONE" })
    autocmd ColorScheme * lua vim.api.nvim_set_hl(0, "ToggleTerm", { bg = "NONE" })
    
    " Override cho neo‑tree
    autocmd ColorScheme * lua vim.api.nvim_set_hl(0, "NeoTreeNormal", { bg = "NONE" })
    autocmd ColorScheme * lua vim.api.nvim_set_hl(0, "NeoTreeNormalNC", { bg = "NONE" })
    
    " Visual mode: dùng blend để tạo hiệu ứng mờ (transparent) và bạn vẫn có thể nhìn thấy code bên dưới
    autocmd ColorScheme * lua vim.api.nvim_set_hl(0, "Visual", { bg = "#3e3f40", fg = "NONE", blend = 100 })

    " Các highlight khác theo mong muốn của bạn:
    autocmd ColorScheme * lua vim.api.nvim_set_hl(0, "Comment", { fg = "#768187" })
    autocmd ColorScheme * lua vim.api.nvim_set_hl(0, "Keyword", { fg = "#FFDD00" })
    autocmd ColorScheme * lua vim.api.nvim_set_hl(0, "TSKeyword", { fg = "#FFA500" })
    autocmd ColorScheme * lua vim.api.nvim_set_hl(0, "Function", { fg = "#78DCE8" })
    autocmd ColorScheme * lua vim.api.nvim_set_hl(0, "TSFunction", { fg = "#78dce8" })
    autocmd ColorScheme * lua vim.api.nvim_set_hl(0, "Conditional", { fg = "#FF0000" })
    autocmd ColorScheme * lua vim.api.nvim_set_hl(0, "Type", { fg = "#ff0000" })
    autocmd ColorScheme * lua vim.api.nvim_set_hl(0, "TSType", { fg = "#ff0000" })
    autocmd ColorScheme * lua vim.api.nvim_set_hl(0, "Repeat", { fg = "#78DCE8" })
    autocmd ColorScheme * lua vim.api.nvim_set_hl(0, "String", { fg = "#FF6600" })
    autocmd ColorScheme * lua vim.api.nvim_set_hl(0, "CursorLine", { bg = "#2a2a40", bold = true })
    autocmd ColorScheme * lua vim.api.nvim_set_hl(0, "LineNr", { fg = "#ff0077", italic = false })
    autocmd ColorScheme * lua vim.api.nvim_set_hl(0, "StatusLine", { bg = "#ff0077", fg = "#000000" })
    autocmd ColorScheme * lua vim.api.nvim_set_hl(0, "Pmenu", { bg = "#1E1E1E", fg = "#FFFFFF" })
    autocmd ColorScheme * lua vim.api.nvim_set_hl(0, "PmenuSel", { bg = "#FF0000", fg = "#FFFFFF" })
    autocmd ColorScheme * lua vim.api.nvim_set_hl(0, "TSStringInterpolation", { fg = "#56B6C2", italic = false })
    autocmd ColorScheme * lua vim.api.nvim_set_hl(0, "MyFloatBorder", { fg = "#FF0000", bg = "none" })
  augroup end
]]

vim.cmd("autocmd VimEnter * doautocmd ColorScheme")

vim.cmd [[
  augroup FixTransparency
    autocmd!
    " Mỗi khi chuyển cửa sổ, ép lại highlight của Normal để giữ background NONE
    autocmd WinEnter * lua vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })
    autocmd WinEnter * lua vim.api.nvim_set_hl(0, "Terminal", { bg = "NONE" })
    autocmd WinEnter * lua vim.api.nvim_set_hl(0, "ToggleTerm", { bg = "NONE" })
    autocmd WinEnter * lua vim.api.nvim_set_hl(0, "NeoTreeNormal", { bg = "NONE" })
    autocmd WinEnter * lua vim.api.nvim_set_hl(0, "NeoTreeNormalNC", { bg = "NONE" })

  augroup END
]]

