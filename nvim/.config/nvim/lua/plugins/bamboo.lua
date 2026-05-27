return {
  -- Install the colorscheme
  {
    "ribru17/bamboo.nvim",
    lazy = false,
    priority = 1000,
    opts = {}, -- equivalent to setup({}) with no options
  },

  -- Tell LazyVim to use it
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "bamboo",
    },
  },
}
