-- https://github.com/iamcco/markdown-preview.nvim
-- Preview Markdown in your modern browser with synchronised scrolling and flexible configuration.
--
-- Make sure you run first: Lazy build markdown-preview.nvim
--
-- Default keybindings:
-- <leader>mp - Toggle markdown preview in browser

return {
  -- Install markdown preview, use npx if available.
  "iamcco/markdown-preview.nvim",
  cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
  ft = { "markdown" },
  build = function(plugin)
    if vim.fn.executable("npx") == 1 then
      local ok = pcall(vim.fn.system, { "npx", "--yes", "yarn", "install", "--cwd", plugin.dir .. "/app" })
      if not ok then
        error("markdown-preview.nvim: npx build could not run", 0)
      end
      if vim.v.shell_error ~= 0 then
        error("markdown-preview.nvim: npx build failed (exit " .. vim.v.shell_error .. ")", 0)
      end
    else
      -- The synchronous installer uses :lcd; restore both path and original scope.
      local cwd, scope = vim.fn.getcwd(), vim.fn.haslocaldir()
      local ok, status = pcall(function()
        vim.cmd([[Lazy load markdown-preview.nvim]])
        vim.fn["mkdp#util#install_sync"](true)
        return vim.v.shell_error
      end)
      local command = scope == 1 and "lcd" or scope == 2 and "tcd" or "cd"
      local restored = pcall(vim.cmd, command .. " " .. vim.fn.fnameescape(cwd))
      if not ok or status ~= 0 or not restored then
        error("markdown-preview.nvim: prebuilt install failed", 0)
      end
    end
  end,
  init = function()
    if vim.fn.executable("npx") == 1 then
      vim.g.mkdp_filetypes = { "markdown" }
    end
    -- Use Zen Browser for preview
    vim.g.mkdp_browser = "Zen"
  end,
  keys = {
    { "<leader>mp", "<cmd>MarkdownPreviewToggle<CR>", desc = "Markdown Preview Toggle" },
  },
}
