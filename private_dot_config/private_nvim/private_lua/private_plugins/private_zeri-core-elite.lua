return {
  {
    "zeri-core-elite",
    dir = vim.fn.stdpath("config") .. "/lua/zeri-core-elite",
    name = "zeri-core-elite",
    lazy = false,
    priority = 1000,
  },
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "zeri-core-elite" },
  },
}
