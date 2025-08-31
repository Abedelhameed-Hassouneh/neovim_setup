return {
  "zbirenbaum/copilot.lua",
  event = "InsertEnter",   -- loads when you start typing
  cmd = "Copilot",         -- or when you run a Copilot command
  config = function()
    require("copilot").setup({
      suggestion = {
        enabled = true,
        auto_trigger = true,
        keymap = {
          accept = "<Tab>",  -- or your preferred key
        },
      },
      panel = { enabled = true },
    })
  end,
}

