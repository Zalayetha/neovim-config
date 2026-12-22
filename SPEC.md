# Neovim Configuration Specification

A clean, modular, from-scratch Neovim configuration tailored for full-stack web development with **PHP / Laravel**, **HTML / CSS / Tailwind CSS**, **JavaScript / TypeScript**, and **Git**.

---

## 1. Environment & Goals

- **Target Neovim Version:** `>= 0.11` (developed and tested on `v0.13.0`)
- **Design Principles:**
  - Clean, readable Lua with zero distribution bloat
  - Lazy-loaded plugins for fast startup
  - Native Neovim APIs first (e.g., `vim.lsp.config` / `vim.lsp.enable`, built-in diagnostics, native commenting)
  - Sensible, discoverable keymaps (`<Space>` as leader, surfaced via `which-key.nvim`)
- **Theme:** `tokyonight.nvim` (`night` / `moon` style)

---

## 2. Directory Structure

```text
neovim-config/
├── init.lua                      # Entry point: leader, options, keymaps, autocmds, lazy.nvim bootstrap
├── SPEC.md                       # This specification
└── lua/
    ├── config/
    │   ├── options.lua           # Editor options (indentation, UI, search, splits, clipboard)
    │   ├── keymaps.lua           # Core non-plugin keymaps (window nav, buffers, diagnostics)
    │   └── autocmds.lua          # Autocommands (highlight on yank, Blade filetype detection, etc.)
    └── plugins/
        ├── colorscheme.lua       # tokyonight.nvim
        ├── ui.lua                # snacks.nvim (picker, explorer, lazygit, notifier, dashboard), lualine.nvim, which-key.nvim
        ├── treesitter.lua        # nvim-treesitter, nvim-ts-autotag
        ├── lsp.lua               # mason.nvim, mason-lspconfig, mason-tool-installer, nvim-lspconfig
        ├── completion.lua        # blink.cmp + friendly-snippets
        ├── formatting.lua        # conform.nvim (Laravel Pint, Prettier, Blade formatter)
        ├── git.lua               # gitsigns.nvim (+ lazygit via snacks.nvim)
        ├── laravel.lua           # laravel.nvim, blade-nav.nvim
        └── editor.lua            # mini.pairs, mini.surround, todo-comments.nvim
```

---

## 3. Core Editor Behavior

- **Leader Keys:** `<Space>` (leader), `\` (localleader)
- **Line Numbers:** Relative + absolute (`number = true`, `relativenumber = true`)
- **Indentation:** 2 spaces default (4 spaces for PHP via filetype autocmd/ftplugin), `expandtab = true`, `smartindent = true`
- **Search:** Case-insensitive unless uppercase is used (`ignorecase = true`, `smartcase = true`)
- **Clipboard:** Synced with system clipboard (`unnamedplus`)
- **Undo:** Persistent undo (`undofile = true`)
- **UI:** True color (`termguicolors = true`), `signcolumn = "yes"`, `cursorline = true`, `scrolloff = 8`, splits open right/below
- **Filetype Detection:** Map `*.blade.php` to `blade` filetype so Tree-sitter, LSPs, and formatters handle Blade templates cleanly.

---

## 4. Plugin Stack

### 4.1 Plugin Manager
- **`folke/lazy.nvim`** — Auto-bootstrapped in `init.lua`, loads all specs from `lua/plugins/`.

### 4.2 Appearance & UI
- **`folke/tokyonight.nvim`** — Primary colorscheme (loaded first with high priority).
- **`folke/snacks.nvim`** — Unified modern toolkit providing:
  - Fuzzy picker (files, grep, buffers, LSP symbols, git status)
  - File explorer sidebar
  - Integrated `lazygit` floating terminal
  - Clean notifications & input/select UI
- **`nvim-lualine/lualine.nvim`** — Lightweight statusline with TokyoNight theme, git branch, diagnostics, and LSP status.
- **`folke/which-key.nvim`** — Keymap discovery popup grouped by prefix (`<leader>f`, `<leader>g`, `<leader>l`, `<leader>c`, etc.).
- **`nvim-tree/nvim-web-devicons`** — File and UI icons (requires a Nerd Font in your terminal).

### 4.3 Syntax & Editing
- **`nvim-treesitter/nvim-treesitter`** — Syntax highlighting, indentation, and incremental selection.
  - Parsers: `php`, `php_only`, `phpdoc`, `blade`, `html`, `css`, `scss`, `javascript`, `typescript`, `tsx`, `json`, `yaml`, `sql`, `bash`, `lua`, `markdown`, `vim`, `vimdoc`, `gitcommit`, `gitignore`.
- **`windwp/nvim-ts-autotag`** — Auto-close and auto-rename HTML, JSX/TSX, and Blade tags.
- **`echasnovski/mini.pairs`** — Auto-pair brackets and quotes.
- **`echasnovski/mini.surround`** — Add/change/delete surrounding quotes, brackets, and tags.

### 4.4 LSP & Tooling (`mason.nvim` + `nvim-lspconfig`)
Managed automatically via `mason.nvim`, `mason-lspconfig.nvim`, and `mason-tool-installer.nvim`:

| Language / Tech | LSP Server | Purpose |
| :--- | :--- | :--- |
| **PHP / Laravel** | `intelephense` | Fast PHP intelligence, hover docs, go-to-definition, imports |
| **JavaScript / TypeScript** | `vtsls` | TypeScript/JS LSP (fast VS Code TS server wrapper) |
| **HTML** | `html` | HTML completions, validation, hover |
| **CSS / SCSS** | `cssls` | CSS completions, color/property validation |
| **Tailwind CSS** | `tailwindcss` | Class autocomplete, hover CSS preview, class linting (including `.blade.php`) |
| **Emmet** | `emmet_language_server` | Emmet abbreviations in HTML, CSS, Blade, JSX/TSX |
| **Lua** | `lua_ls` | Autocomplete & diagnostics for editing this Neovim config |

### 4.5 Completion & Snippets
- **`saghen/blink.cmp`** — High-performance completion engine with LSP, path, buffer, and snippet sources, signature help, and documentation popup.
- **`rafamadriz/friendly-snippets`** — Community snippets for PHP, Laravel, Blade, HTML, CSS, JS/TS.

### 4.6 Formatting (`stevearc/conform.nvim`)
Format on save enabled by default (with a keymap to format manually or toggle autoformat).

| Filetype | Formatter(s) | Notes |
| :--- | :--- | :--- |
| `php` | `pint` | Uses project `./vendor/bin/pint` if available, falls back to Mason/global `pint` |
| `blade` | `blade-formatter` (or `pint` / `prettier`) | Formats Blade directives and HTML cleanly |
| `javascript`, `typescript`, `javascriptreact`, `typescriptreact` | `prettierd`, `prettier` | Prefers `prettierd` for speed, falls back to `prettier` |
| `html`, `css`, `scss`, `json`, `yaml`, `markdown` | `prettierd`, `prettier` | Respects project `.prettierrc` (including `prettier-plugin-tailwindcss` if installed) |
| `lua` | `stylua` | Optional, for formatting Neovim config files |

### 4.7 Laravel-Specific Tooling
- **`adalessa/laravel.nvim`** — Run Artisan commands, browse Laravel routes, models, views, and Composer scripts directly from Neovim.
- **`ricardoramirezr/blade-nav.nvim`** — Go-to-definition (`gf` / `gd`) on Blade views, components, and route names.

### 4.8 Git Integration
- **`lewis6991/gitsigns.nvim`** — Gutter diff indicators, inline git blame toggle, stage/reset/preview hunks, and hunk navigation (`]h` / `[h`).
- **`lazygit` (via `snacks.nvim`)** — Full interactive Git TUI inside Neovim (`<leader>gg`).

---

## 5. Keymap Overview

All custom leader keymaps are grouped cleanly for `which-key.nvim`:

| Prefix / Key | Group / Action |
| :--- | :--- |
| `<leader>f...` | **Find** — `ff` files, `fg` live grep, `fb` buffers, `fr` recent files, `fh` help |
| `<leader>e` | **Explorer** — Toggle file tree (`snacks.explorer`) |
| `<leader>g...` | **Git** — `gg` LazyGit, `gb` toggle line blame, `gp` preview hunk, `gs` stage hunk, `gr` reset hunk |
| `<leader>c...` | **Code** — `cf` format buffer, `ca` code action, `cr` rename symbol, `cd` line diagnostics |
| `<leader>l...` | **Laravel** — `la` Artisan, `lr` routes, `lm` related/models, `lc` Composer |
| `gd` / `gr` / `K` | **LSP** — Go to definition, references, hover docs |
| `]d` / `[d` | **Diagnostics** — Next / previous diagnostic |
| `]h` / `[h` | **Git Hunks** — Next / previous git hunk |
| `<C-h/j/k/l>` | **Windows** — Navigate between splits |

---

## 6. External Prerequisites

To get the full experience, the following CLI tools should be installed on macOS (e.g., via Homebrew):

- **Required:** `git`, `ripgrep` (`rg`), `fd`, `node` & `npm`, `php` & `composer`, a **Nerd Font** configured in your terminal
- **Recommended:** `lazygit` (for `<leader>gg`), `tree-sitter-cli` (for compiling Tree-sitter parsers)

---

## 7. Installation / Symlinking

Once implemented, link this repository to Neovim's config directory:

```bash
ln -s /Users/zaghyzalayetha/Projects/neovim-config ~/.config/nvim
```

Or test it in isolation without touching your existing config using `NVIM_APPNAME`:

```bash
NVIM_APPNAME=nvim-dev nvim
```
