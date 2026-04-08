return {
  {
    "folke/snacks.nvim",
    opts = function(_, opts)
      opts.dashboard = opts.dashboard or {}
      opts.dashboard.preset = opts.dashboard.preset or {}
      opts.dashboard.preset.header = table.concat({
        " █████  ███████ ████████ ██████   ██████",
        "██   ██ ██         ██    ██   ██ ██    ██",
        "███████ ███████    ██    ██████  ██    ██",
        "██   ██      ██    ██    ██   ██ ██    ██",
        "██   ██ ███████    ██    ██   ██  ██████",
        "",
        "    ███   ██ ██   ██ ██ ███   ███",
        "    ████  ██ ██   ██ ██ ████ ████",
        "    ██ ██ ██ ██   ██ ██ ██ ████ ██",
        "    ██  ████  ██ ██  ██ ██  ██  ██",
        "    ██   ███   ███   ██ ██      ██",
      }, "\n")

      opts.picker = opts.picker or {}
      opts.picker.win = opts.picker.win or {}
      opts.picker.win.input = opts.picker.win.input or {}
      opts.picker.win.input.keys = opts.picker.win.input.keys or {}
      opts.picker.win.list = opts.picker.win.list or {}
      opts.picker.win.list.keys = opts.picker.win.list.keys or {}

      -- AstroNvim v6 maps <Leader>ff to Snacks, not Telescope. Snacks uses
      -- <Tab> for multi-select by default, but this setup expects <Tab> to
      -- behave like plain list navigation.
      opts.picker.win.input.keys["<Tab>"] = { "list_down", mode = { "i", "n" } }
      opts.picker.win.input.keys["<S-Tab>"] = { "list_up", mode = { "i", "n" } }
      opts.picker.win.list.keys["<Tab>"] = { "list_down", mode = { "n", "x" } }
      opts.picker.win.list.keys["<S-Tab>"] = { "list_up", mode = { "n", "x" } }
    end,
  },
  {
    "nvim-telescope/telescope.nvim",
    optional = true,
    dependencies = { "nvim-telescope/telescope-live-grep-args.nvim" },
    opts = function(_, opts)
      opts.extensions = opts.extensions or {}
      opts.extensions.live_grep_args = vim.tbl_deep_extend(
        "force",
        opts.extensions.live_grep_args or {},
        { auto_quoting = true }
      )
    end,
    config = function(_, opts)
      local telescope = require "telescope"
      telescope.setup(opts)
      telescope.load_extension "live_grep_args"
    end,
  },
  { "max397574/better-escape.nvim", enabled = false },
  {
    "nvim-neotest/neotest",
    ft = { "go", "rust", "python", "vitest" },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
      "antoinemadec/FixCursorHold.nvim",
      "rouge8/neotest-rust",
      "nvim-neotest/neotest-go",
      "nvim-neotest/neotest-python",
      "marilari88/neotest-vitest",
      {
        "folke/lazydev.nvim",
        optional = true,
        opts = function(_, opts)
          opts.library = opts.library or {}
          table.insert(opts.library, { path = "neotest", words = { "neotest" } })
        end,
      },
    },
    opts = function()
      return {
        adapters = {
          require "neotest-go" {
            args = { "-count=1", "-timeout=60s" },
          },
          require "neotest-rust" {
            args = { "--no-capture", "--all-features" },
          },
          require "neotest-python",
          require "neotest-vitest" {
            filter_dir = function(name, _rel_path, _root) return name ~= "node_modules" end,
          },
        },
        status = { virtual_text = true },
        output = { open_on_run = true },
        quickfix = {
          open = function()
            if require("astrocore").is_available "trouble.nvim" then
              vim.cmd "Trouble quickfix"
            else
              vim.cmd "copen"
            end
          end,
        },
      }
    end,
    config = function(_, opts)
      local neotest_ns = vim.api.nvim_create_namespace "neotest"
      vim.diagnostic.config({
        virtual_lines = true,
      }, neotest_ns)

      if opts.adapters then
        local adapters = {}
        for name, config in pairs(opts.adapters or {}) do
          if type(name) == "number" then
            if type(config) == "string" then config = require(config) end
            adapters[#adapters + 1] = config
          elseif config ~= false then
            local adapter = require(name)
            if type(config) == "table" and not vim.tbl_isempty(config) then
              local meta = getmetatable(adapter)
              if adapter.setup then
                adapter.setup(config)
              elseif meta and meta.__call then
                adapter(config)
              else
                error("Adapter " .. name .. " does not support setup")
              end
            end
            adapters[#adapters + 1] = adapter
          end
        end
        opts.adapters = adapters
      end

      require("neotest").setup(opts)
    end,
    keys = {
      { "<leader>tt", function() require("neotest").run.run(vim.fn.expand "%") end, desc = "Run File" },
      { "<leader>tT", function() require("neotest").run.run(vim.uv.cwd()) end, desc = "Run All Test Files" },
      { "<leader>tr", function() require("neotest").run.run() end, desc = "Run Nearest" },
      { "<leader>ts", function() require("neotest").summary.toggle() end, desc = "Toggle Summary" },
      {
        "<leader>to",
        function() require("neotest").output.open({ enter = true, auto_close = true }) end,
        desc = "Show Output",
      },
      { "<leader>tO", function() require("neotest").output_panel.toggle() end, desc = "Toggle Output Panel" },
      { "<leader>tS", function() require("neotest").run.stop() end, desc = "Stop" },
    },
  },
  {
    "catppuccin/nvim",
    optional = true,
    opts = { integrations = { neotest = true } },
  },
  {
    "akinsho/toggleterm.nvim",
    opts = {
      size = 100,
    },
  },
  {
    "andythigpen/nvim-coverage",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require("coverage").setup {
        commands = true,
        highlights = {
          covered = { fg = "#55CDA0" },
          uncovered = { fg = "#F07178" },
        },
        signs = {
          covered = { hl = "CoverageCovered", text = "▎" },
          uncovered = { hl = "CoverageUncovered", text = "▎" },
        },
        summary = {
          min_coverage = 80.0,
        },
        lang = {},
      }
    end,
    event = { "LspAttach" },
    keys = {
      { "<leader>tC", "<cmd>Coverage<cr>", desc = "Show Coverage" },
      { "<leader>tc", "<cmd>CoverageToggle<cr>", desc = "Toggle Coverage" },
    },
  },
  {
    "kylechui/nvim-surround",
    config = function() require("nvim-surround").setup {} end,
    event = { "User AstroFile" },
  },
  {
    "folke/trouble.nvim",
    config = function() require("trouble").setup {} end,
    event = { "User AstroFile" },
  },
  {
    "stevearc/aerial.nvim",
    opts = function(_, opts)
      -- Neovim 0.12 changed treesitter query match shapes, and current aerial
      -- still assumes single TSNode captures in its treesitter backend.
      -- Prefer LSP symbols until aerial updates its treesitter adapter.
      opts.backends = { "lsp", "markdown", "man" }
    end,
  },
  {
    "zbirenbaum/copilot.lua",
    event = { "LspAttach" },
    cmd = "Copilot",
    config = function()
      require("copilot").setup {
        suggestion = {
          enabled = true,
          auto_trigger = true,
          trigger_on_accept = false,
          keymap = {
            accept = "<C-;>",
            accept_word = false,
            accept_line = false,
            next = "<M-]>",
            prev = "<M-[>",
          },
        },
        panel = {
          enabled = false,
        },
      }
    end,
  },
  {
    "rcarriga/nvim-notify",
    config = function()
      require("notify").setup {
        background_colour = "#1f2335",
      }
    end,
    lazy = false,
  },
}
