return {
  "ibhagwan/fzf-lua",
  opts = function(_, opts)
    local rg_opts = opts.grep.rg_opts or require("fzf-lua.defaults").defaults.grep.rg_opts
    opts.grep.hidden = true
    opts.grep.rg_opts = rg_opts:gsub("%-%-smart%-case", "--ignore-case --glob '!.git'")
  end,
}
