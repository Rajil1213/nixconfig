---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    features = {
      large_buf = { size = 1024 * 500, lines = 10000 },
      autopairs = true,
      cmp = true,
      diagnostics = { virtual_text = false, virtual_lines = true },
      highlighturl = true,
      notifications = true,
    },
    diagnostics = {
      virtual_lines = true,
      underline = true,
    },
    options = {
      opt = {
        relativenumber = true,
        number = true,
        spell = false,
        signcolumn = "auto",
        wrap = false,
      },
      g = {},
    },
    rooter = {
      detector = {
        "lsp",
        { ".git", "_darcs", ".hg", ".bzr", ".svn" },
        { "lua", "MakeFile", "package.json" },
      },
      ignore = {
        servers = {},
        dirs = {},
      },
      autochdir = false,
      scope = "global",
      notify = false,
    },
    mappings = {
      n = {
        L = { function() require("astrocore.buffer").nav(vim.v.count1) end, desc = "Next buffer" },
        H = { function() require("astrocore.buffer").nav(-vim.v.count1) end, desc = "Previous buffer" },
        ["<Leader>bD"] = {
          function()
            require("astroui.status.heirline").buffer_picker(
              function(bufnr) require("astrocore.buffer").close(bufnr) end
            )
          end,
          desc = "Pick to close",
        },
        ["<Leader>b"] = { desc = "Buffers" },
        ["<Leader>\\"] = { "<cmd>ToggleTerm direction=vertical<cr>", desc = "Open ToggleTerm vertically" },
        U = { "<cmd>redo<cr>", desc = "Redo the undone changes" },
        ["<Leader>fg"] = {
          function() require("telescope").extensions.live_grep_args.live_grep_args() end,
          desc = "Find with ripgrep args",
        },
      },
      t = {
        ["<C-\\>"] = { "<C-\\><C-n>", desc = "Go to Normal Mode" },
      },
    },
  },
}
