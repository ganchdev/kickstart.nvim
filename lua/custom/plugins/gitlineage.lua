-- gitlineage.nvim: view git history (`git log -L`) for the current line or a visual selection
-- https://github.com/LionyxML/gitlineage.nvim
--
-- NOTE: the optional diffview.nvim dependency (for `<CR>` = open full commit diff)
-- is intentionally not installed: it is hard-incompatible with diffs.nvim (see diffs.lua).

vim.pack.add { 'https://github.com/lionyxml/gitlineage.nvim' }

require('gitlineage').setup {
  split = 'auto',
  keymap = '<leader>gl', -- normal + visual mode; also :GitLineage / :'<,'>GitLineage
  keys = {
    close = 'q',
    next_commit = ']c',
    prev_commit = '[c',
    yank_commit = 'yc',
  },
}

-- Visual mode only: select lines (v / V) and press <C-g> for their history.
-- Normal-mode <C-g> (built-in file info) is left untouched.
vim.keymap.set('x', '<C-g>', ':GitLineage<CR>', { silent = true, desc = 'Git lineage of selection' })
