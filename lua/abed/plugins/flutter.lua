return {
  "akinsho/flutter-tools.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "mfussenegger/nvim-dap",
    "rcarriga/nvim-dap-ui",
  },
  config = function()
    local capabilities = require("cmp_nvim_lsp").default_capabilities()

    require("flutter-tools").setup({
      lsp = {
        capabilities = capabilities,
        -- on_attach = your_on_attach (optional, if you want LSP keymaps here too)
      },
      widget_guides = { enabled = true },
      dev_log = { enabled = true, notify_errors = true },
      debugger = { enabled = true, run_via_dap = true },
    })

    -- Keymaps for Flutter actions
    local map = vim.keymap.set
    local base = { noremap = true, silent = true }

    map("n", "<leader>fr", ":FlutterRun<CR>",      vim.tbl_extend("force", base, { desc = "Flutter: Run" }))
    map("n", "<leader>fd", ":FlutterDebug<CR>",    vim.tbl_extend("force", base, { desc = "Flutter: Debug" }))
    map("n", "<leader>fv", ":FlutterDevices<CR>",  vim.tbl_extend("force", base, { desc = "Flutter: Devices" }))
    map("n", "<leader>fe", ":FlutterEmulators<CR>",vim.tbl_extend("force", base, { desc = "Flutter: Emulators" }))
    map("n", "<leader>fh", ":FlutterReload<CR>",   vim.tbl_extend("force", base, { desc = "Flutter: Hot Reload" }))
    map("n", "<leader>fR", ":FlutterRestart<CR>",  vim.tbl_extend("force", base, { desc = "Flutter: Hot Restart" }))
    map("n", "<leader>fq", ":FlutterQuit<CR>",     vim.tbl_extend("force", base, { desc = "Flutter: Quit Session" }))
    map("n", "<leader>fa", ":FlutterAttach<CR>",   vim.tbl_extend("force", base, { desc = "Flutter: Attach" }))
    map("n", "<leader>fx", ":FlutterDetach<CR>",   vim.tbl_extend("force", base, { desc = "Flutter: Detach" }))
  end,
}
