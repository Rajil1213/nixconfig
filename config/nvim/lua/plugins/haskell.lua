local is_available = function(plugin)
  local lazy_config_avail, lazy_config = pcall(require, "lazy.core.config")
  return (lazy_config_avail and lazy_config.spec.plugins[plugin] or nil) ~= nil
end

local haskell_ft = { "haskell", "lhaskell", "cabal", "cabalproject" }

local pack = {
  { import = "astrocommunity.pack.yaml" },
  { import = "astrocommunity.pack.json" },
  { import = "astrocommunity.test.neotest" },
  {
    "AstroNvim/astrocore",
    optional = true,
    opts = function(_, opts)
      if opts.treesitter.ensure_installed ~= "all" then
        opts.treesitter.ensure_installed =
          require("astrocore").list_insert_unique(opts.treesitter.ensure_installed, { "haskell" })
      end
    end,
  },
  {
    "mason-org/mason-lspconfig.nvim",
    optional = true,
    opts = function(_, opts)
      opts.ensure_installed = require("astrocore").list_insert_unique(opts.ensure_installed, { "hls" })
    end,
  },
  {
    "jay-babu/mason-nvim-dap.nvim",
    optional = true,
    opts = function(_, opts)
      opts.ensure_installed = require("astrocore").list_insert_unique(opts.ensure_installed, { "haskell" })
    end,
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    optional = true,
    opts = function(_, opts)
      opts.ensure_installed = require("astrocore").list_insert_unique(
        opts.ensure_installed,
        { "haskell-debug-adapter", "haskell-language-server" }
      )
    end,
  },
  {
    "mrcjkb/haskell-snippets.nvim",
    enabled = function() return is_available "LuaSnip" end,
    ft = haskell_ft,
    dependencies = { "L3MON4D3/LuaSnip" },
    config = function()
      local haskell_snippets = require("haskell-snippets").all
      require("luasnip").add_snippets("haskell", haskell_snippets, { key = "haskell" })
    end,
  },
  {
    "luc-tielen/telescope_hoogle",
    enabled = function() return is_available "telescope.nvim" end,
    ft = haskell_ft,
    dependencies = {
      { "nvim-telescope/telescope.nvim" },
    },
    config = function()
      local ok, telescope = pcall(require, "telescope")
      if ok then telescope.load_extension "hoogle" end
    end,
  },
  {
    "nvim-neotest/neotest",
    optional = true,
    dependencies = { "mrcjkb/neotest-haskell", config = function() end },
    opts = function(_, opts)
      if not opts.adapters then opts.adapters = {} end
      table.insert(opts.adapters, require "neotest-haskell"(require("astrocore").plugin_opts "neotest-haskell"))
    end,
  },
}

table.insert(pack, {
  "mrcjkb/haskell-tools.nvim",
  ft = haskell_ft,
  lazy = false,
  dependencies = {
    { "nvim-lua/plenary.nvim", optional = vim.fn.has "nvim-0.9" == 1 },
    { "nvim-telescope/telescope.nvim", optional = true },
    { "mfussenegger/nvim-dap", optional = true },
    {
      "AstroNvim/astrolsp",
      ---@type AstroLSPOpts
      opts = {
        ---@diagnostic disable: missing-fields
        handlers = { hls = false },
      },
    },
  },
  version = "^6",
  init = function()
    local astrolsp_avail, astrolsp = pcall(require, "astrolsp")
    vim.g.haskell_tools = require("astrocore").extend_tbl({
      hls = astrolsp_avail and { capabilities = astrolsp.config.capabilities, on_attach = astrolsp.on_attach } or {},
    }, vim.g.haskell_tools)
  end,
})

return pack
