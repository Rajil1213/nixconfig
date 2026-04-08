return {
  "nvim-treesitter/nvim-treesitter",
  init = function() vim.opt.runtimepath:prepend(vim.fn.stdpath "data" .. "/treesitter") end,
  opts = function(_, opts)
    opts.parser_install_dir = vim.fn.stdpath "data" .. "/treesitter"
    -- add more things to the ensure_installed table protecting against community packs modifying it
    opts.ensure_installed = require("astrocore").list_insert_unique(opts.ensure_installed, {
      "lua",
      "ron",
      "rust",
      "toml",
      "go",
      "gomod",
      "gowork",
      "gosum",
      "ninja",
      "python",
      "rst",
      "solidity",
    })
  end,
}
