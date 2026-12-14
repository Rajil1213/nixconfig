return {
  "AstroNvim/astrocommunity",
  { import = "astrocommunity.colorscheme.catppuccin" },
  { import = "astrocommunity.markdown-and-latex.markdown-preview-nvim" },
  { import = "astrocommunity.pack.go" },
  { import = "astrocommunity.pack.toml" },
  { import = "astrocommunity.utility.noice-nvim" },
  {
    "catppuccin/nvim",
    opts = {
      flavour = "macchiato",
      no_italic = true,
    },
  },
}
