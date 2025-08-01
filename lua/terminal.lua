vim.o.termguicolors = true

-- Bạn có thể đặt highlight cho border nếu cần, nhưng với split horizontal thì không bắt buộc
-- vim.api.nvim_set_hl(0, "FloatBorder", { fg = "#c0caf5", bg = "none" })

local toggleterm = require("toggleterm")
toggleterm.setup({
  size = function(term)
    if term.direction == "horizontal" then
      return 15  -- Terminal sẽ chiếm 15 dòng, có thể điều chỉnh theo ý bạn
    elseif term.direction == "vertical" then
      return vim.o.columns * 0.4
    end
  end,
  open_mapping = [[<C-t>]],
  shading_factor = 2,
  direction = "horizontal",  -- Dùng horizontal split, terminal luôn ở dưới
  shade_terminals = true,
  insert_mappings = true,
  persist_size = true,
  close_on_exit = true,
  shell = vim.o.shell,
})

vim.keymap.set("n", "<C-t>", "<cmd>ToggleTerm<CR>", {
  noremap = true,
  silent = true,
  desc = "Toggle terminal",
})
