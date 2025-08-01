-- Set up Lazy.nvim path
local lazypath = "C:/Users/bimpy/AppData/Local/nvim-data/lazy/lazy.nvim"
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  -- VSCode-style Tabs (bufferline)
  {
    "akinsho/bufferline.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("bufferline").setup({
        options = {
          show_buffer_close_icons = true,
          separator_style = "slant",
          diagnostics = "nvim_lsp",
          always_show_bufferline = true,
        },
      })
    end,
  },
{
    "aca/emmet-ls",
    config = function()
        require("lspconfig").emmet_ls.setup({
            filetypes = { "html", "css", "javascriptreact", "typescriptreact" }
        })
    end,
},

{
    "stevearc/conform.nvim",
    config = function()
        require("conform").setup({
            formatters_by_ft = {
                lua = { "stylua" },
                javascript = { "prettier" },
                html = { "prettier" },
                css = { "prettier" },
            },
            format_on_save = true,
        })
    end,
},



{
  "norcalli/nvim-colorizer.lua",
  config = function()
    require("colorizer").setup()
  end,
},


  {
    "nvim-lualine/lualine.nvim",
    opts = function()
      -- Giả sử bạn lưu cấu hình tùy chỉnh statusline vào file lua/config/lualine.lua
      return require("config.lualine")
    end,
  },

  -- Core dependencies
  { "nvim-lua/plenary.nvim" },
  { "nvim-tree/nvim-web-devicons" },
  { "MunifTanjim/nui.nvim" },

  -- File Explorer (Neo-tree)
  {
    "nvim-neo-tree/neo-tree.nvim",
    dependencies = { "nvim-lua/plenary.nvim", "nvim-tree/nvim-web-devicons", "MunifTanjim/nui.nvim" },
    config = function()
      require("neo-tree").setup({
        filesystem = {
          filtered_items = { visible = true },
        },
      })
    end,
  },

  -- Telescope (File Search)
  {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require("telescope").setup({})
    end,
  },

  -- Mason & LSP Support
  {
    "williamboman/mason.nvim",
    dependencies = { "williamboman/mason-lspconfig.nvim", "neovim/nvim-lspconfig" },
    config = function()
      require("mason").setup()
      require("mason-lspconfig").setup({ ensure_installed = { "pyright" } })
    end,
  },

  -- nvim-lspconfig để attach Pyright (cấu hình LSP cho Python)
  {
    "neovim/nvim-lspconfig",
    config = function()
      local lspconfig = require("lspconfig")
      lspconfig.html.setup({})
      lspconfig.cssls.setup({})
      lspconfig.ts_ls.setup({})
      lspconfig.pyright.setup({
        on_attach = function(client, bufnr)
          vim.api.nvim_buf_set_option(bufnr, "omnifunc", "v:lua.vim.lsp.omnifunc")
          local opts = { noremap = true, silent = true }
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
          vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
          vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
          vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
        end,
        flags = { debounce_text_changes = 150 },
      })
    end,
  },

  -- Autocomplete (nvim-cmp) cùng với lspkind và autocommand cho dấu chấm
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp", 
      "hrsh7th/cmp-buffer", 
      "hrsh7th/cmp-path", 
      "L3MON4D3/LuaSnip", 
      "saadparwaiz1/cmp_luasnip",
      'hrsh7th/cmp-cmdline',
    },
    config = function()
      local cmp = require("cmp")
      cmp.setup({
        snippet = {
          expand = function(args)
            require("luasnip").lsp_expand(args.body)
          end,
        },
        window = {
          completion = cmp.config.window.bordered(),
          documentation = cmp.config.window.bordered(),
        },
        completion = {
          autocomplete = { require("cmp.types").cmp.TriggerEvent.TextChanged },
        },
        mapping = cmp.mapping.preset.insert({

          ["<C-Space>"] = cmp.mapping.complete(),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "buffer" },
          { name = "path" },
          { name = "luasnip" },
        }),
        formatting = {
          format = require("lspkind").cmp_format({
            mode = "symbol_text",
            maxwidth = 50,
            ellipsis_char = "...",
            symbol_map = {
              Text = "",
              Method = "",   -- Icon cho Method (sửa theo ý bạn, nhớ dùng font hỗ trợ Nerd Fonts)
              Function = "",
              Constructor = "",
              Field = "",
              Variable = "",
              Class = "ﴯ",
              Interface = "",
              Module = "",
              Property = "ﰠ",
              Unit = "",
              Value = "",
              Enum = "",
              Keyword = "",
              Snippet = "",
              Color = "",
              File = "",
              Reference = "",
              Folder = "",
              EnumMember = "",
              Constant = "",
              Struct = "",
              Event = "",
              Operator = "",
              TypeParameter = "",
            },
          }),
        },
        experimental = { ghost_text = true },
      })

      -- Khi gõ dấu chấm, tự động hiện popup gợi ý
      vim.api.nvim_create_autocmd("InsertCharPre", {
        pattern = "*",
        callback = function()
          if vim.v.char == "." then
            vim.schedule(function() require("cmp").complete() end)
          end
        end,
      })
    end,
  },

  -- Catppuccin Theme (colorscheme)
  {
    "catppuccin/nvim",
    name = "catppuccin",
    config = function()
      require("catppuccin").setup({
        integrations = {
          cmp = true,
          telescope = true,
          bufferline = true,
        },
      })
      vim.cmd("colorscheme catppuccin")
    end,
  },

  -- Noice for enhanced UI (hover, signature help)
  {
    "folke/noice.nvim",
    dependencies = { "MunifTanjim/nui.nvim" },
    config = function()
      require("noice").setup({
        lsp = {
          override = {
            ["vim.lsp.handlers.hover"] = true,
            ["vim.lsp.handlers.signature_help"] = true,
          },
        },
        presets = {
          command_palette = true,
          long_message_to_split = true,
          inc_rename = false,
          bottom_search = false,
        },
        views = {
          hover = {
            border = {
              { "╭", "NoiceBorder" },
              { "─", "NoiceBorder" },
              { "╮", "NoiceBorder" },
              { "│", "NoiceBorder" },
              { "╯", "NoiceBorder" },
              { "─", "NoiceBorder" },
              { "╰", "NoiceBorder" },
              { "│", "NoiceBorder" },
            },
            style = "minimal",
            relative = "cursor",
            position = { row = 1, col = 0 },
            max_height = 12,
            max_width = 80,
          },
        },
      })
    end,
  },

  -- lsp_signature for popup signature help
  {
    "ray-x/lsp_signature.nvim",
    event = "BufRead",
    config = function()
      require("lsp_signature").setup({
        bind = true,
        floating_window = true,
        floating_window_above_cur_line = true,
        fix_pos = true,
        hint_enable = false,
        hi_parameter = "LspSignatureActiveParameter",
        max_height = 8,
        max_width = 80,
        handler_opts = { border = "rounded" },
        extra_trigger_chars = { "(", "," },
        timer_interval = 200,
      })
    end,
  },

  -- lspkind for completion icons
  {
    "onsails/lspkind-nvim",
    config = function()
      -- Default settings are usually enough unless you want to customize icons.
    end,
  },

  -- nvim-autopairs for automatic bracket/quote closing
  {
    "windwp/nvim-autopairs",
    config = function()
      require("nvim-autopairs").setup({})
      local cmp_autopairs = require("nvim-autopairs.completion.cmp")
      local cmp = require("cmp")
      cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
    end,
  },

  -- indent-blankline with ibl for indent guides
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    config = function()
      local highlight = { "MyBlue", "MyCyan" }
      local hooks = require("ibl.hooks")
      hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
        vim.api.nvim_set_hl(0, "MyBlue", { fg = "#61AFEF", nocombine = true })
        vim.api.nvim_set_hl(0, "MyCyan", { fg = "#56B6C2", nocombine = true })
      end)
      require("ibl").setup({
        indent = { char = "│", highlight = highlight },
        exclude = { filetypes = { "help", "alpha", "dashboard" } },
        whitespace = { remove_blankline_trail = false },
        scope = { enabled = true },
      })
    end,
  },

  -- LuaSnip for snippets
  {
    "L3MON4D3/LuaSnip",
    dependencies = { "rafamadriz/friendly-snippets" },
    config = function()
      local luasnip = require("luasnip")
      require("luasnip.loaders.from_vscode").lazy_load()
      vim.keymap.set("i", "<C-j>", function()
        if luasnip.expand_or_jumpable() then
          luasnip.expand_or_jump()
        end
      end, { silent = true })
    end,
  },

  -- Toggleterm for integrated terminal
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
      require("toggleterm").setup({
        size = 15,
        open_mapping = [[<c-\>]],
        direction = "horizontal",
        shade_terminals = true,
        auto_scroll = true,
      })
    end,
  },

  -- Treesitter for improved syntax highlighting and code understanding
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = { "python", "html", "css", "javascript", "typescript"},
        highlight = { enable = true },
      })
    end,
  },

})
