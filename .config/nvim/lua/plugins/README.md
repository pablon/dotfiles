# Plugins

Neovim plugins managed by [lazy.nvim](https://github.com/folke/lazy.nvim).

| File / Plugin                                                                                                | What it does                                                                                   |
| ------------------------------------------------------------------------------------------------------------ | ---------------------------------------------------------------------------------------------- |
| [bullets.vim](https://github.com/bullets-vim/bullets.vim) (`bullets.lua`)                                    | Auto-creates bullet points on new lines in markdown and plain text — respects indentation      |
| [copilot.lua](https://github.com/zbirenbaum/copilot.lua) (`copilot.lua`)                                     | GitHub Copilot via Blink completion and ghost-text preview; YAML enabled, telemetry off       |
| [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) (`gitsigns.lua`)                                 | Git decorations in the sign column — inline blame, hunk staging, navigation, and diff previews |
| [goto-preview](https://github.com/rmagatti/goto-preview) (`goto-preview.lua`)                                | Floating popup for LSP definitions, declarations, implementations, and type definitions        |
| [vim-helm](https://github.com/towolf/vim-helm) / [helm_ls](https://github.com/mrjosh/helm-ls) (`helm.lua`)   | Helm syntax highlighting + `helm_ls` LSP with yamlls auto-disabled on Helm files               |
| [icon-picker.nvim](https://github.com/ziontee113/icon-picker.nvim) (`icon-picker.lua`)                       | Fuzzy-find and insert Nerd Font icons, emojis, symbols, and alt fonts                          |
| [incline.nvim](https://github.com/b0o/incline.nvim) (`incline.lua`)                                          | Floating filename label on every window with devicon and modified indicator                    |
| [markdown-preview.nvim](https://github.com/iamcco/markdown-preview.nvim) (`markdown-preview.lua`)            | Live markdown preview in the browser, synchronized scrolling                                   |
| [markdown-toc.nvim](https://github.com/hedyhli/markdown-toc.nvim) (`markdown-toc.lua`)                       | Generate, update, and remove a linked table of contents for markdown files                     |
| [nvim-ansible](https://github.com/mfussenegger/nvim-ansible) (`nvim-ansible.lua`)                            | Convenience utilities for Ansible playbooks — filetype detection, quick navigation             |
| [nvim-sops](https://github.com/lucidph3nx/nvim-sops) (`nvim-sops.lua`)                                       | Encrypt and decrypt Mozilla SOPS secrets without leaving the editor                            |
| [nvim-tmux-navigation](https://github.com/alexghergh/nvim-tmux-navigation) (`vim-tmux-navigation.lua`)       | Seamless pane navigation between Neovim and tmux — same `C-h/j/k/l` in both                    |
| [obsidian.nvim](https://github.com/obsidian-nvim/obsidian.nvim) (`obsidian.lua`)                             | Full Obsidian vault workflow from Neovim — notes, daily notes, templates, wiki links, tags     |
| [opencode.nvim](https://github.com/NickvanDyke/opencode.nvim) (`opencode.lua`)                               | Agentic AI assistance — research, code reviews, explanations, and inline prompts in-editor     |
| [pi-nvim](https://github.com/carderne/pi-nvim) (`pi-nvim.lua`)                                               | Bridge between pi coding agent and Neovim — send files, selections, prompts from editor to pi  |
| [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim) (`render-markdown.lua`) | Rich in-buffer markdown rendering — headings, checkboxes, callouts, code blocks, links         |
| [resolve.nvim](https://github.com/spacedentist/resolve.nvim) (`resolve.lua`)                                 | Resolve merge conflicts in-editor with an interactive workflow                                 |
| [screenkey.nvim](https://github.com/NStefan002/screenkey.nvim) (`screenkey.lua`)                             | Shows pressed keys in a floating window — essential for demos and screencasts                  |
| [snacks.nvim](https://github.com/folke/snacks.nvim) (`snacks.lua`)                                           | Quality-of-life collection: dashboard, file picker, live grep, explorer, git, notifier, images |
| [text-case.nvim](https://github.com/johmsalas/text-case.nvim) (`text-case.lua`)                              | Convert text between any case                                                                  |
| [undotree](https://github.com/mbbill/undotree) (`undotree.lua`)                                              | Visual undo history tree — browse, compare, and restore any previous state                     |
| [veil.nvim](https://github.com/Gentleman-Programming/veil.nvim) (`veil.lua`)                                 | Hide secrets and sensitive content in the editor — stream and share with confidence            |
| [vim-easy-align](https://github.com/junegunn/vim-easy-align) (`vim-easy-align.lua`)                          | Align text by any character or pattern — tables, assignments, comments                         |
| [vim-visual-multi](https://github.com/mg979/vim-visual-multi) (`vim-visual-multi.lua`)                       | Multiple cursors and selections — Sublime-Text-style editing in Vim                            |

> [!NOTE]
> Each file in this directory is a plugin spec. The name in parentheses is the spec filename —
> some differ from the plugin name (e.g. `helm.lua` bundles `vim-helm` + `helm_ls`).<br/>
> `disabled.lua` is not a plugin — it toggles `enabled`/`disabled` for individual specs.

## Compatibility contracts

OpenCode and Pi intentionally share `<leader>a…` keys: `disabled.lua` enables only one
at a time (currently Pi). Keep that exclusive activation when switching assistants.

- **Pi ranges:** visual `<leader>aa` and `<leader>as` use `:Pi` and `:PiSendSelection`
  with the selected Ex range and visual marks. Normal-mode mappings remain range-free;
  normal `PiSendSelection` uses the previous visual selection's marks.
- **OpenCode V2:** terminal toggle/start runs `opencode` in the right-hand pane without
  stealing focus. Execution-start events reveal the existing terminal. The removed
  `select.server` option is not part of the current selector contract.
- **Gitsigns:** `<leader>ghu` is **Stage/Unstage Hunk at Cursor**, not undo-last-stage.
  It uses `stage_hunk`: stage the unstaged hunk at the cursor, otherwise unstage the
  staged hunk there. Existing stage/reset mappings and staged signs remain enabled.
- **Selectors:** Icon Picker uses Snacks-backed `vim.ui.select`, preserving the original
  item/index on selection and cancellation callbacks. There is no direct Dressing
  dependency; Telescope/Plenary remain for Text Case and user Telescope mappings.

OpenCode mappings send contextual text, not prompt-name literals:

| Key | Prompt |
| --- | --- |
| `<leader>ape` | `Explain @this and its context` |
| `<leader>apf` | `Fix @diagnostics` |
| `<leader>apd` | `Explain @diagnostics` |
| `<leader>apr` | `Review @this for correctness and readability` |
| `<leader>apt` | `Add tests for @this` |
| `<leader>apo` | `Optimize @this for performance and readability` |

### Copilot completion

The declared LazyVim/Blink integration uses `ai_cmp = true`, disabling Copilot's native
suggestion UI. Blink provides the completion menu and ghost-text preview. YAML is
explicitly enabled in `copilot.lua`; Markdown and help support are inherited from LazyVim.

| Key | Blink action |
| --- | --- |
| `<Up>` / `<Down>` | Navigate suggestions |
| `<Enter>` | Accept the selected suggestion |
| `<C-y>` | Select and accept a suggestion |
| `<C-Space>` | Show the completion menu |

`<Tab>` is not a general Blink Copilot acceptance key. The native Copilot `<Tab>` / `<C-]>`
comments in `copilot.lua` do not describe this active completion path.

`suggestion.max_lines = 3` only limits the native Copilot UI, not Blink. It truncates
the displayed and accepted suggestion text; it does not reduce the request cost.

Blink's current `auto_insert = true` can insert preview text into the buffer while
navigating, including newlines in multiline suggestions. This is expected capability,
not a confirmed cause of intermittent `<Down>`/newline behavior. Diagnosis remains
unresolved pending live mapping output; inspect it read-only with `:verbose imap <Down>`.

### Narrow advisories

- Obsidian business-day substitutions use `obsidian.date`; image basenames use
  `obsidian.uri.encode`. Snacks passes the source note to attachment resolution and
  falls back to its normal resolver when the API/workspace is unavailable or throws.
- Markdown Preview builds use npx only when executable, otherwise the synchronous
  prebuilt installer. Failures raise errors without echoing process output; fallback
  builds restore the working directory and its scope. Builds still require network access.
- Render Markdown keeps setext heading underlines visible.
- No lockfile refresh is needed for fixes already represented by the lock. The isolated
  regression fixture does not verify live AI CLIs, downloads, browsers, or private vaults.

These optional developer fixtures are local and Git-ignored; they are not included in
this repository or required to use Neovim, and do not guarantee runtime compatibility.
If the files are available locally, run them from the repository root (no plugin startup
or processes):

| Review slice | Command | Checks |
| --- | --- | --- |
| AI: OpenCode, Pi, Copilot | `nvim --clean -n -i NONE -l .config/nvim/tests/ai_compat.lua` | 12 |
| Notes/UI/prevention | `nvim --clean -n -i NONE -l .config/nvim/tests/notes_ui_compat.lua` | 19 |
| Both slices | `nvim --clean -n -i NONE -l .config/nvim/tests/plugin_compat.lua` | 31 |

The notes/UI slice requires the installed public Snacks selector source; missing source
fails the check rather than skipping it. Both slices share only the tiny synthetic fixture
helpers in `compat_fixture.lua`.
