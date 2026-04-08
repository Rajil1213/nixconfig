return {
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = function(_, opts)
      opts.ensure_installed = require("astrocore").list_insert_unique(opts.ensure_installed, {
        "lua-language-server",
        "golangci-lint",
        "gofumpt",
        "goimports",
        "gomodifytags",
        "gotests",
        "stylua",
        "solhint",
      })
    end,
  },
  {
    "mason-org/mason-lspconfig.nvim",
    opts = function(_, opts)
      opts.ensure_installed = require("astrocore").list_insert_unique(opts.ensure_installed, {
        "lua_ls",
        "golangci_lint_ls",
        "gopls",
        "rust_analyzer",
        "ts_ls",
        "vimls",
        "solidity_ls_nomicfoundation",
        "efm",
        "hls",
      })
    end,
  },
  {
    "jay-babu/mason-null-ls.nvim",
    opts = function(_, opts)
      opts.ensure_installed = require("astrocore").list_insert_unique(opts.ensure_installed, {
        "golangci-lint",
        "gofumpt",
        "goimports",
        "gomodifytags",
        "gotests",
        "eslint_d",
        "stylua",
        "solhint",
      })
    end,
  },
  {
    "jay-babu/mason-nvim-dap.nvim",
    opts = function(_, opts)
      opts.ensure_installed = require("astrocore").list_insert_unique(opts.ensure_installed, {
        "python",
        "codelldb",
        "go-debug-adapter",
      })
    end,
  },
}
