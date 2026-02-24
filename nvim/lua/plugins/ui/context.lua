return {
  "nvim-treesitter/nvim-treesitter-context",
  event = "BufReadPre",
  config = function()
    require("treesitter-context").setup({
      enable = true,
      max_lines = 3, -- How many lines the window should take
      trim_scope = 'outer',
    })
  end
}
