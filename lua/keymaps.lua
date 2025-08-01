-- 🏃 Leader Key (Space)
vim.g.mapleader = " "

-- 📂 Toggle File Explorer (NeoTree)
vim.keymap.set("n", "<leader>e", ":Neotree filesystem toggle<CR>", { noremap = true, silent = true })

vim.keymap.set("n", "<leader>1", ":BufferLineGoToBuffer 1<CR>", { noremap = true, silent = true }) -- Go to tab 1
vim.keymap.set("n", "<leader>2", ":BufferLineGoToBuffer 2<CR>", { noremap = true, silent = true }) -- Go to tab 2
vim.keymap.set("n", "<leader>3", ":BufferLineGoToBuffer 3<CR>", { noremap = true, silent = true }) -- Go to tab 3
vim.keymap.set("n", "<leader>4", ":BufferLineGoToBuffer 4<CR>", { noremap = true, silent = true }) -- Go to tab 4
vim.keymap.set("n", "<leader>5", ":BufferLineGoToBuffer 5<CR>", { noremap = true, silent = true }) -- Go to tab 5
vim.keymap.set("n", "<leader>6", ":BufferLineGoToBuffer 6<CR>", { noremap = true, silent = true }) -- Go to tab 6

vim.keymap.set("n", "<leader>x", function()
  if vim.fn.bufnr("$") == vim.fn.bufnr("%") then
    vim.cmd("quit")
  else
    vim.cmd("bdelete")
  end
end, { noremap = true, silent = true })


vim.keymap.set("n", "<leader>t", function()
  require("telescope.builtin").find_files({
    prompt_title = "🔍 Open File in New Tab",
    attach_mappings = function(_, map)
      map("i", "<CR>", function(prompt_bufnr)
        local entry = require("telescope.actions.state").get_selected_entry()
        local filename = entry[1]
        require("telescope.actions").close(prompt_bufnr)
        vim.cmd("tabedit " .. filename) -- ✅ Open file in a new tab!
      end)
      return true
    end
  })
end, { noremap = true, silent = true })


-- 💾 Quick Save
vim.keymap.set("n", "<leader>w", ":w<CR>", { noremap = true, silent = true })


-- 🔄 Buffer Navigation
vim.keymap.set("n", "<leader>b", ":bnext<CR>", { noremap = true, silent = true }) -- Next buffer
vim.keymap.set("n", "<leader>B", ":bprev<CR>", { noremap = true, silent = true }) -- Previous buffer

-- ❌ Quit Neovim
vim.keymap.set("n", "<leader>q", ":q<CR>", { noremap = true, silent = true })
vim.cmd([[cnoremap <expr> <Tab> wildmenumode() ? "\<C-n>" : "\<Tab>"]])



