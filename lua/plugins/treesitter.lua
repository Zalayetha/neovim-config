local parsers = {
  "bash",
  "blade",
  "css",
  "gitcommit",
  "gitignore",
  "html",
  "javascript",
  "json",
  "lua",
  "markdown",
  "markdown_inline",
  "php",
  "php_only",
  "phpdoc",
  "scss",
  "sql",
  "tsx",
  "typescript",
  "vim",
  "vimdoc",
  "yaml",
}

return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      -- Support both nvim-treesitter `master` (legacy) and `main` (rewrite) APIs
      local ok_legacy, configs = pcall(require, "nvim-treesitter.configs")
      if ok_legacy then
        configs.setup({
          ensure_installed = parsers,
          auto_install = true,
          highlight = { enable = true },
          indent = { enable = true },
        })
      else
        local ts = require("nvim-treesitter")
        ts.setup({})

        vim.api.nvim_create_autocmd("FileType", {
          group = vim.api.nvim_create_augroup("treesitter_start", { clear = true }),
          callback = function(event)
            pcall(vim.treesitter.start, event.buf)
          end,
        })

        -- Helper command to install all configured parsers on demand
        vim.api.nvim_create_user_command("TSInstallWebStack", function()
          ts.install(parsers)
        end, { desc = "Install Tree-sitter parsers for PHP/Laravel/Web stack" })
      end
    end,
  },

  {
    "windwp/nvim-ts-autotag",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      opts = {
        enable_close = true,
        enable_rename = true,
        enable_close_on_slash = false,
      },
      aliases = {
        blade = "html",
      },
    },
  },
}
