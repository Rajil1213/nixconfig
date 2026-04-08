-- AstroLSP allows you to customize the features in AstroNvim's LSP configuration engine
-- Configuration documentation can be found with `:h astrolsp`
local function with_handler_opts(handler, handler_opts)
  return function(err, result, ctx, config)
    return handler(err, result, ctx, vim.tbl_deep_extend("force", config or {}, handler_opts))
  end
end

---@type LazySpec
return {
  "AstroNvim/astrolsp",
  ---@type AstroLSPOpts
  opts = {
    -- Configuration table of features provided by AstroLSP
    features = {
      autoformat = true, -- enable or disable auto formatting on start
      codelens = true, -- enable/disable codelens refresh on start
      inlay_hints = false, -- enable/disable inlay hints on start
      semantic_tokens = true, -- enable/disable semantic token highlighting
    },
    -- customize lsp formatting options
    formatting = {
      -- control auto formatting on save
      format_on_save = {
        enabled = true, -- enable or disable format on save globally
        allow_filetypes = { -- enable format on save for specified filetypes only
          "go",
          "rust",
          "vue",
          "haskell",
          "python",
          "typescript",
          "javascript",
          "toml",
        },
        ignore_filetypes = { -- disable format on save for specified filetypes
          -- "python",
        },
      },
      disabled = { -- disable formatting capabilities for the listed language servers
        -- disable lua_ls formatting capability if you want to use StyLua to format your lua code
        -- "lua_ls",
        "prettierd",
        "ts_ls",
        "volar",
      },
      timeout_ms = 1000, -- default format timeout
      -- filter = function(client) -- fully override the default formatting function
      --   return true
      -- end
    },
    -- enable servers that you already have installed without mason
    servers = {
      -- "pyright"
    },
    -- customize language server configuration options passed to `lspconfig`
    ---@diagnostic disable: missing-fields
    config = {
      -- clangd = { capabilities = { offsetEncoding = "utf-8" } },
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
      vue = {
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
    -- customize how language servers are attached
    handlers = {
      -- a function without a key is simply the default handler, functions take two parameters, the server name and the configured options table for that server
      -- function(server, opts) require("lspconfig")[server].setup(opts) end

      -- the key is the server that is being setup with `lspconfig`
      -- rust_analyzer = false, -- setting a handler to false will disable the set up of that language server
      -- pyright = function(_, opts) require("lspconfig").pyright.setup(opts) end -- or a custom handler function can be passed
    },
    lsp_handlers = {
      ["textDocument/hover"] = with_handler_opts(vim.lsp.handlers.hover, { border = "rounded", silent = true }),
      ["textDocument/signatureHelp"] = with_handler_opts(
        vim.lsp.handlers.signature_help,
        { border = "rounded", silent = true, focusable = false }
      ),
    },
    -- Configure buffer local auto commands to add when attaching a language server
    autocmds = {
      -- first key is the `augroup` to add the auto commands to (:h augroup)
      lsp_document_highlight = {
        -- Optional condition to create/delete auto command group
        -- can either be a string of a client capability or a function of `fun(client, bufnr): boolean`
        -- condition will be resolved for each client on each execution and if it ever fails for all clients,
        -- the auto commands will be deleted for that buffer
        cond = "textDocument/documentHighlight",
        -- cond = function(client, bufnr) return client.name == "lua_ls" end,
        -- list of auto commands to set
        {
          -- events to trigger
          event = { "CursorHold", "CursorHoldI" },
          -- the rest of the autocmd options (:h nvim_create_autocmd)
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
    -- mappings to be set up on attaching of a language server
    mappings = {
      n = {
        gl = { function() vim.diagnostic.open_float() end, desc = "Hover diagnostics" },
        -- a `cond` key can provided as the string of a server capability to be required to attach, or a function with `client` and `bufnr` parameters from the `on_attach` that returns a boolean
        -- gD = {
        --   function() vim.lsp.buf.declaration() end,
        --   desc = "Declaration of current symbol",
        --   cond = "textDocument/declaration",
        -- },
        -- ["<Leader>uY"] = {
        --   function() require("astrolsp.toggles").buffer_semantic_tokens() end,
        --   desc = "Toggle LSP semantic highlight (buffer)",
        --   cond = function(client) return client.server_capabilities.semanticTokensProvider and vim.lsp.semantic_tokens end,
        -- },
      },
    },
    -- A custom `on_attach` function to be run after the default `on_attach` function
    -- takes two parameters `client` and `bufnr`  (`:h lspconfig-setup`)
    on_attach = function(client, bufnr)
      -- this would disable semanticTokensProvider for all clients
      -- client.server_capabilities.semanticTokensProvider = nil
    end,
  },
}
