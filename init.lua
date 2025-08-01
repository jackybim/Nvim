vim.opt.termguicolors = true
-- Prepend lazy.nvim to runtime path
local lazypath = "C:/Users/bimpy/AppData/Local/nvim-data/lazy/lazy.nvim"
vim.opt.rtp:prepend(lazypath)

-- Load core configuration files

require("plugins")
require("keymaps")
require("lsp")
require("colors")
require("terminal")
require("settings")

-- Thay thế bằng phương pháp mới
local function invert_table(tbl)
  local ret = {}
  for k, v in pairs(tbl) do
    ret[v] = k
  end
  return ret
end

-- Sử dụng:
local my_table = { a = 1, b = 2 }
local reversed_lookup = invert_table(my_table)


vim.cmd("filetype plugin indent on")
vim.cmd("syntax enable")




-- Setup Neo-tree (consider adding any neo-tree options you need)
require("neo-tree").setup({
  filesystem = {
    filtered_items = { visible = true },
    -- Add more neo-tree settings here if needed
  }
})


require("toggleterm").setup{
  shade_terminals = false,  -- Tắt tính năng shading của terminal
  -- Bạn có thể override các highlights ngay trong toggleterm nếu cần:
  highlights = {
    Normal = { link = "Normal" },
    FloatBorder = { link = "MyFloatBorder" },
  },
}

vim.api.nvim_create_user_command("Format", function()
    require("conform").format({ async = true, lsp_fallback = true })
end, {})



