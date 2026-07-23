return {
  "tzachar/highlight-undo.nvim",
  config = function()
    require("highlight-undo").setup()
    vim.api.nvim_create_autocmd("TextYankPost", {
      pattern = "*",
      callback = function(opts)
        vim.hl.hl_op({ higroup = "HighlightUndo", timeout = 200 })
      end,
    })
    vim.api.nvim_create_autocmd("TextPutPost", {
      pattern = "*",
      callback = function(opts)
        vim.hl.hl_op({ higroup = "HighlightUndo", timeout = 200 })
      end,
    })
  end,
  keys = {
    {
      "u",
      desc = "undo",
    },
    {
      "<C-r>",
      desc = "redo",
    },
    {
      "y",
      desc = "yank",
      mode = "v",
    },
    {
      "Y",
      desc = "yank",
      mode = "v",
    },
  },
}
