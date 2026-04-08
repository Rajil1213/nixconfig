---@type LazySpec
return {
  "AstroNvim/astrolsp",
  ---@type AstroLSPOpts
  opts = {
    features = {
      codelens = true,
      inlay_hints = false,
      semantic_tokens = true,
    },
    defaults = {
      hover = { border = "rounded", silent = true },
      signature_help = { border = "rounded", silent = true, focusable = false },
    },
    formatting = {
      format_on_save = {
        enabled = true,
        allow_filetypes = {
          "go",
          "rust",
          "vue",
          "haskell",
          "python",
          "typescript",
          "javascript",
          "toml",
        },
        ignore_filetypes = {},
      },
      disabled = { "prettierd", "ts_ls", "volar" },
      timeout_ms = 1000,
    },
    servers = {},
    config = {
      rust_analyzer = {
        settings = {
          ["rust-analyzer"] = {
            checkOnSave = true,
            check = {
              command = "clippy",
              extraArgs = { "--tests", "--benches", "--examples", "--no-deps" }, -- `--workspace` is implied inside a workspace
            },
            inlayHints = {
              enable = true,
            },
            diagnostics = {
              enable = true,
            },
          },
        },
      },
      vue_ls = {
        settings = {
          vue = {
            inlayHints = {
              missingProps = true,
              inlineHandlerLeading = true,
              optionsWrapper = true,
            },
            autoInsert = {
              dotValue = true,
            },
            takeOverMode = {
              enabled = true,
            },
          },
        },
      },
      ts_ls = {
        settings = {
          typescript = {
            inlayHints = {
              includeInlayEnumMemberValueHints = true,
              includeInlayFunctionLikeReturnTypeHints = true,
              includeInlayFunctionParameterTypeHints = true,
              includeInlayParameterNameHints = "all", -- 'none' | 'literals' | 'all';
              includeInlayParameterNameHintsWhenArgumentMatchesName = false,
              includeInlayPropertyDeclarationTypeHints = true,
              includeInlayVariableTypeHints = true,
              includeInlayVariableTypeHintsWhenTypeMatchesName = false,
              auto = false,
            },
            format = {
              insertSpaceAfterOpeningAndBeforeClosingEmptyBraces = false,
              insertSpaceBeforeFunctionParenthesis = true,
            },
          },

          javascript = {
            inlayHints = {
              includeInlayEnumMemberValueHints = true,
              includeInlayFunctionLikeReturnTypeHints = true,
              includeInlayFunctionParameterTypeHints = true,
              includeInlayParameterNameHints = "all", -- 'none' | 'literals' | 'all';
              includeInlayParameterNameHintsWhenArgumentMatchesName = false,
              includeInlayPropertyDeclarationTypeHints = true,
              includeInlayVariableTypeHints = true,
              includeInlayVariableTypeHintsWhenTypeMatchesName = false,
              auto = false,
            },
            format = {
              insertSpaceAfterOpeningAndBeforeClosingEmptyBraces = false,
              insertSpaceBeforeFunctionParenthesis = true,
            },
          },
        },
      },
      hls = {
        settings = {
          ["haskell-language-server"] = {
            formattingProvider = "fourmolu",
          },
        },
      },
      solhint = {
        root_dir = require("lspconfig").util.root_pattern ".solhint.json",
      },
      efm = {
        filetypes = { "solidity" },
        root_dir = require("lspconfig").util.root_pattern ".solhint.json",
        settings = {
          languages = {
            solidity = {
              {
                lintStdin = true,
                lintIgnoreExitCode = true,
                lintCommand = "solhint stdin",
                lintFormats = {
                  " %#%l:%c %#%tarning %#%m",
                  " %#%l:%c %#%trror %#%m",
                },
                lintSource = "solhint",
              },
            },
          },
        },
      },
      eslint = {
        filetypes = { "markdown" },
        root_dir = require("lspconfig").util.root_pattern "package.json",
      },
      cspell = {
        filetypes = { "markdown" },
        root_dir = require("lspconfig").util.root_pattern "cspell.json",
      },
      ruff = {
        filetypes = { "python" },
        settings = {
          ruff = {
            enableExperimentalFormatter = true,
          },
        },
      },
    },
    handlers = {},
    autocmds = {
      lsp_document_highlight = {
        cond = "textDocument/documentHighlight",
        {
          event = { "CursorHold", "CursorHoldI" },
          desc = "Document Highlighting",
          callback = function() vim.lsp.buf.document_highlight() end,
        },
        {
          event = { "CursorMoved", "CursorMovedI", "BufLeave" },
          desc = "Document Highlighting Clear",
          callback = function() vim.lsp.buf.clear_references() end,
        },
      },
    },
    mappings = {
      n = {
        gl = { function() vim.diagnostic.open_float() end, desc = "Hover diagnostics" },
      },
    },
    on_attach = function(_, _) end,
  },
}
