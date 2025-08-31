return {
  "folke/which-key.nvim",
  lazy = false,  -- load immediately on startup
  priority = 1000, -- make sure it loads early (before other plugins using keymaps)


  init = function()
    vim.o.timeout = true
    vim.o.timeoutlen = 300
  end,
  opts = {
    -- enable spelling plugin, marks, registers, etc. if you want more hints
    plugins = {
      spelling = true,
      marks = true,
      registers = true,
    },

    -- popup window look & feel
    window = {
      border = "rounded",
      position = "bottom", -- or "top"
    },

    -- key labels (so you see `SPC` instead of `<leader>`)
    key_labels = {
      ["<leader>"] = "SPC",
      ["<cr>"] = "RET",
      ["<tab>"] = "TAB",
    },

    -- show short descriptions of mappings
    show_help = true,
    show_keys = true,
  },

}


