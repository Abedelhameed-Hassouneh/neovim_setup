-- the leader key is a key of your choice, used as a prefix for your own custom shortcuts, it doesn't do anything by itself, it just waits for the next key(s) to decide the action
vim.g.mapleader = " "

-- short cut for the explore command, in my case <leader>pv
vim.keymap.set("n","<leader>pv",vim.cmd.Ex, {desc = "Explore"})
