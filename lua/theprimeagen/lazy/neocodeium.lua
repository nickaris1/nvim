return {
  "github/copilot.vim",
  cmd = "Copilot",
  lazy = false,
  config = function()
    vim.g.copilot_enabled = 0

    vim.keymap.set("i", "<M-g>", "<Plug>(copilot-suggest)", {
      silent = true,
      remap = true,
    })
  end,
}
