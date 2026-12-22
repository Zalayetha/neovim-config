return {
  {
    "adalessa/laravel.nvim",
    dependencies = {
      "tpope/vim-dotenv",
      "MunifTanjim/nui.nvim",
      "nvim-lua/plenary.nvim",
      "kevinhwang91/promise-async",
    },
    cmd = { "Laravel" },
    keys = {
      { "<leader>la", "<cmd>Laravel artisan<CR>", desc = "Laravel Artisan" },
      { "<leader>lr", "<cmd>Laravel routes<CR>", desc = "Laravel Routes" },
      { "<leader>lm", "<cmd>Laravel related<CR>", desc = "Laravel Related" },
      { "<leader>lc", "<cmd>Laravel composer<CR>", desc = "Laravel Composer" },
    },
    opts = {
      features = {
        pickers = {
          provider = "snacks",
        },
      },
    },
  },

  {
    "ricardoramirezr/blade-nav.nvim",
    ft = { "blade", "php" },
    opts = {
      close_tag_on_complete = true,
    },
  },
}
