return {
  -- Install some colorschemes
  -- all lazy: lazy.nvim loads them on demand when running `:colorscheme <name>`
  {
    "folke/tokyonight.nvim",
    lazy = true,
    opts = {
      -- dim windows that don't have focus
      dim_inactive = true,
      -- default comments are a bit dim, use a brighter color from the palette
      on_colors = function(c)
        c.comment = c.dark5
      end,
    },
  },
  { "ellisonleao/gruvbox.nvim", lazy = true },
  { "Mofiqul/dracula.nvim", lazy = true },
  { "scottmckendry/cyberdream.nvim", lazy = true },
  { "rebelot/kanagawa.nvim", lazy = true },
  { "wtfox/luna.nvim", lazy = true, opts = {} },
  { "catppuccin/nvim", name = "catppuccin", lazy = true },
  {
    "navarasu/onedark.nvim",
    lazy = true,
    opts = {
      style = "dark",
      highlights = {
        -- default comments can be hard to read ... use a different color
        ["@comment"] = { fg = "#6A9FB5" },
        ["@comment.documentation"] = { fg = "#6A9FB5" },
        -- LSP semantic tokens take priority over treesitter, so they need the override too
        ["@lsp.type.comment"] = { link = "@comment" },
      },
    },
  },
  { "AstroNvim/astrotheme", lazy = true, opts = {} },

  -- set default colorscheme
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "onedark",
    },
  },

  -- flat statusline instead of the powerline triangles
  {
    "nvim-lualine/lualine.nvim",
    opts = {
      options = {
        section_separators = { left = "", right = "" },
        component_separators = { left = "│", right = "│" },
      },
      sections = {
        -- active LSP servers instead of the clock
        -- (spinner while a server is busy, nothing once it's done)
        lualine_z = {
          { "lsp_status", symbols = { done = "", separator = " · " } },
        },
      },
    },
  },

  -- rounded borders on floating windows
  -- (vim.o.winborder in options.lua covers diagnostics and other native floats)
  {
    "folke/noice.nvim",
    opts = {
      presets = {
        lsp_doc_border = true, -- hover and signature help are rendered by noice
      },
    },
  },
  {
    "saghen/blink.cmp",
    opts = {
      completion = {
        menu = { border = "rounded" },
        documentation = { window = { border = "rounded" } },
      },
    },
  },

  -- helix-style diagnostics: full messages as virtual lines under the cursor line,
  -- short end-of-line virtual text on every other line
  {
    "neovim/nvim-lspconfig",
    opts = {
      diagnostics = {
        virtual_text = { current_line = false },
        virtual_lines = { current_line = true },
      },
    },
  },

  -- disable markdownlint rule MD013 (line length)
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = {
      linters = {
        ["markdownlint-cli2"] = {
          args = { "--config", vim.fn.stdpath("config") .. "/external/markdownlint-cli2.yaml", "--" },
        },
      },
    },
  },

  -- enable inline git blame at the end of the cursor line
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      current_line_blame = true,
      current_line_blame_opts = {
        delay = 200, -- ms before the blame appears (default 1000)
      },
    },
  },

  -- show hidden files in snacks picker/explorer
  -- (the explorer also shows gitignored files)
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          files = { hidden = true },
          grep = { hidden = true },
          explorer = { hidden = true, ignored = true },
        },
      },
    },
  },

  -- auto-save on focus lost
  {
    "okuuva/auto-save.nvim",
    config = function()
      require("auto-save").setup({
        trigger_events = { -- See :h events
          immediate_save = { "BufLeave", "FocusLost" }, -- vim events that trigger an immediate save
          defer_save = {}, -- vim events that trigger a deferred save (saves after `debounce_delay`)
          cancel_deferred_save = {}, -- vim events that cancel a pending deferred save
        },
      })
    end,
  },

  -- override some defaults
  {
    "folke/todo-comments.nvim",
    opts = {
      search = {
        pattern = [[\b(KEYWORDS)\b]], -- match without the extra colon. You'll likely get false positives
      },
    },
  },
}
