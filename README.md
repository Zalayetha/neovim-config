# Neovim Config

A clean, modular Neovim configuration built from scratch for full-stack web development with **PHP / Laravel**, **HTML / CSS / Tailwind CSS**, **JavaScript / TypeScript**, and **Git**, styled with **TokyoNight**.

See [SPEC.md](./SPEC.md) for the full technical specification.

---

## Features

- **Theme & UI:** `tokyonight.nvim`, `snacks.nvim` (picker, file explorer, LazyGit, notifications, dashboard), `lualine.nvim`, `which-key.nvim`
- **PHP & Laravel:** `intelephense` LSP, **Laravel Pint** formatting, `laravel.nvim` (Artisan, routes, related files, Composer), `blade-nav.nvim`, and Blade Tree-sitter/filetype support
- **HTML, CSS, Tailwind, JS/TS:** `vtsls`, `html`, `cssls`, `tailwindcss`, `emmet_language_server`, **Prettier** (`prettierd`/`prettier`) formatting, `nvim-ts-autotag`
- **Completion & Snippets:** `blink.cmp` + `friendly-snippets`
- **Git:** `gitsigns.nvim` (inline blame, hunks) + `lazygit` integration
- **Editing:** `nvim-treesitter`, `mini.pairs`, `mini.surround`, `todo-comments.nvim`

---

## Prerequisites

- **Neovim** `>= 0.11` (tested on `v0.13.0`)
- A **Nerd Font** configured in your terminal
- CLI tools: `git`, `ripgrep`, `fd`, `node`/`npm`, `php`/`composer`
- Recommended: `lazygit`, `tree-sitter-cli`

Install on macOS with Homebrew:

```bash
brew install neovim git ripgrep fd node php composer lazygit tree-sitter-cli
```

---

## Installation

1. Back up your existing Neovim config (if any):
   ```bash
   mv ~/.config/nvim ~/.config/nvim.bak
   ```
2. Symlink this repository to `~/.config/nvim`:
   ```bash
   ln -s /Users/zaghyzalayetha/Projects/neovim-config ~/.config/nvim
   ```
3. Launch Neovim:
   ```bash
   nvim
   ```
   - `lazy.nvim` will automatically install all plugins.
   - `mason.nvim` will install LSP servers and formatters in the background (check with `:Mason`).
   - Run `:TSInstallWebStack` once to install all Tree-sitter parsers (if using `nvim-treesitter`'s `main` branch).

---

## Keymaps

Leader key is `<Space>`. Press `<Space>` and wait briefly to see all keymaps via `which-key.nvim`.

### General & Navigation
| Key | Action |
| :--- | :--- |
| `<Space>e` | Toggle file explorer |
| `<Space>w` / `<Space>q` | Save file / Quit window |
| `<C-h/j/k/l>` | Move between splits |
| `<S-h>` / `<S-l>` | Previous / next buffer |
| `<Space>bd` | Delete buffer |

### Find (`snacks.picker`)
| Key | Action |
| :--- | :--- |
| `<Space>ff` | Find files |
| `<Space>fg` | Live grep |
| `<Space>fb` | Find buffers |
| `<Space>fr` | Recent files |
| `<Space>fs` | Document symbols (LSP) |
| `<Space>fw` | Grep word under cursor |
| `<Space>fh` | Help pages |

### Code & LSP
| Key | Action |
| :--- | :--- |
| `gd` / `gD` | Go to definition / declaration |
| `gr` / `gi` / `gy` | References / implementations / type definition |
| `K` | Hover documentation |
| `<Space>ca` | Code action |
| `<Space>cr` | Rename symbol |
| `<Space>cf` | Format buffer or selection |
| `<Space>cF` | Toggle autoformat on save |
| `<Space>cd` | Line diagnostics |
| `]d` / `[d` | Next / previous diagnostic |

### Git
| Key | Action |
| :--- | :--- |
| `<Space>gg` | Open LazyGit |
| `<Space>gb` | Toggle inline git blame |
| `<Space>gp` | Preview hunk |
| `<Space>gs` / `<Space>gr` | Stage / reset hunk |
| `<Space>gS` / `<Space>gR` | Stage / reset buffer |
| `<Space>gd` | Diff current file |
| `]h` / `[h` | Next / previous git hunk |

### Laravel
| Key | Action |
| :--- | :--- |
| `<Space>la` | Laravel Artisan |
| `<Space>lr` | Laravel Routes |
| `<Space>lm` | Laravel Related (models, controllers, views) |
| `<Space>lc` | Laravel Composer |

---

## Structure

```text
.
├── init.lua                # Entry point & lazy.nvim bootstrap
├── SPEC.md                 # Full configuration specification
├── lua/
│   ├── config/             # Core options, keymaps, autocommands
│   └── plugins/            # Modular lazy.nvim plugin specs
└── lazy-lock.json          # Pinned plugin versions
```
