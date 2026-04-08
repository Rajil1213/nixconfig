---@type LazySpec
return {
  "AstroNvim/astroui",
  ---@type AstroUIOpts
  opts = {
    colorscheme = "kanagawa",
    folding = {
      -- Prefer tree-sitter folds over LSP folding ranges. Rust analyzer tends
      -- to return coarser folds for enums, which collapses the entire enum
      -- when folding a single struct variant.
      methods = { "treesitter", "lsp", "indent" },
    },
    highlights = {
      init = {},
      kanagawa = {},
    },
    icons = {
      LSPLoading1 = "⠋",
      LSPLoading2 = "⠙",
      LSPLoading3 = "⠹",
      LSPLoading4 = "⠸",
      LSPLoading5 = "⠼",
      LSPLoading6 = "⠴",
      LSPLoading7 = "⠦",
      LSPLoading8 = "⠧",
      LSPLoading9 = "⠇",
      LSPLoading10 = "⠏",
    },
  },
}
