return {
  "iamcco/markdown-preview.nvim",
  -- The installer is an autoload function, so the plugin must be on the
  -- runtimepath before the build hook can call it. Passing `true` runs it
  -- synchronously, so lazy.nvim waits for the download to finish.
  build = function()
    require("lazy").load { plugins = { "markdown-preview.nvim" } }
    vim.fn["mkdp#util#install"](true)
  end,
}
