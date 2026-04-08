return {
  "AstroNvim/astrocore",
  opts = function(_, opts)
    if opts.treesitter.ensure_installed ~= "all" then
      opts.treesitter.ensure_installed = require("astrocore").list_insert_unique(opts.treesitter.ensure_installed, {
        "go",
        "gomod",
        "gosum",
        "gowork",
        "lua",
        "ninja",
        "python",
        "ron",
        "rst",
        "rust",
        "solidity",
        "toml",
      })
    end
  end,
}
