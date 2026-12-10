-- https://github.com/spacedentist/resolve.nvim
--
-- A Neovim plugin for resolving merge conflicts with ease.
--
-- Default keybindings (Normal mode, buffer-local while conflicts exist):
-- ]x/[x           - Next/Previous conflict
-- <leader>gcl     - List this buffer's conflicts in quickfix
--
-- Resolution (cursor must be inside a conflict):
-- <leader>gco     - Choose ours (current changes)
-- <leader>gct     - Choose theirs (incoming changes)
-- <leader>gcb     - Choose both (ours, then theirs)
-- <leader>gcB     - Choose both in reverse (theirs, then ours)
-- <leader>gcm     - Choose base/ancestor (diff3 only)
-- <leader>gcn     - Choose neither (delete the conflict)
--
-- Diff views (cursor must be inside a conflict):
-- <leader>gcdo    - Show base -> ours (diff3 only)
-- <leader>gcdt    - Show base -> theirs (diff3 only)
-- <leader>gcdb    - Show both base comparisons (diff3 only)
-- <leader>gcdv    - Show ours -> theirs (also works without diff3)
-- <leader>gcdV    - Show theirs -> ours (also works without diff3)
-- q/<Esc>        - Close the diff floating window (diff-buffer mappings)
--
-- With matchit enabled, % jumps between conflict markers (not a Resolve mapping).

return {
  "spacedentist/resolve.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {},
}
