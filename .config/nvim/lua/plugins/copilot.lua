-- https://github.com/zbirenbaum/copilot.lua
-- pure lua replacement for https://github.com/github/copilot.vim
--
-- Default keybindings (from copilot.lua / copilot-cmp):
-- Tab       - Accept next suggestion (when completion menu not visible)
-- Ctrl+]    - Dismiss suggestion
-- (No custom keybindings configured — auto_trigger handles display)

return {
  "zbirenbaum/copilot.lua",
  event = "InsertEnter",
  opts = {
    filetypes = { yaml = true },
    suggestion = {
      auto_trigger = true,
      max_lines = 3,
      hide_during_completion = true,
    },
    server_opts_overrides = {
      settings = {
        telemetry = {
          telemetryLevel = "off",
        },
      },
    },
  },
}
