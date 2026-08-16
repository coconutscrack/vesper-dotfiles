return {
  "shortcuts/no-neck-pain.nvim",
  config = function()
    vim.keymap.set("n", "<leader>c", "<cmd>NoNeckPain<CR>", { desc = "Toggle no-neck-pain" })
  end
}
