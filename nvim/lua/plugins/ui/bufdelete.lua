return {
  "famiu/bufdelete.nvim",
  cmd = { "Bdelete", "Bwipeout" },
  keys = {
    {
      "<leader>bd",
      function() require("bufdelete").bufdelete(0, true) end,
      desc = "Delete Buffer (Keep Layout)"
    },
  },
}
