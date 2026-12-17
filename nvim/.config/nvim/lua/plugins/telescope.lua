return {
  "nvim-telescope/telescope.nvim",
  event = "VeryLazy",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-telescope/telescope-file-browser.nvim",
    {
      "nvim-telescope/telescope-fzf-native.nvim",
      build = "make",
    },
  },
  opts = {
    extensions = {
      fzf = {
        fuzzy = true,                   -- false will only do exact matching
        override_generic_sorter = true, -- override the generic sorter
        override_file_sorter = true,    -- override the file sorter
        case_mode = "smart_case",       -- or "ignore_case" or "respect_case"
        -- the default case_mode is "smart_case"
      },
    },
  },
  config = function(opts)
    require("telescope").setup(opts)
    -- require("telescope").load_extension("fzf")
  end,
  keys = {
    {
      "<leader>ps",
      function()
        require("telescope.builtin").grep_string({
          search = vim.fn.input("Grep > "),
          -- inclui ocultos (.config etc.), menos o .git; respeita o .gitignore
          additional_args = { "--hidden", "--glob", "!**/.git" },
        })
      end,
      desc = "Telescope Grep",
    },
    {
      "<leader>pg",
      function()
        require("telescope.builtin").git_files({ show_untracked = true })
      end,
      desc = "Telescope Git Files",
    },
    {
      "<leader>pb",
      function()
        require("telescope.builtin").buffers()
      end,
      desc = "Telescope buffers",
    },
    {
      "<leader>gs",
      function()
        require("telescope.builtin").git_status()
      end,
      desc = "Telescope Git status",
    },
    {
      "<leader>gc",
      function()
        require("telescope.builtin").git_bcommits()
      end,
      desc = "Telescope Git status",
    },
    {
      "<leader>gb",
      function()
        require("telescope.builtin").git_branches()
      end,
      desc = "Telescope Git branches",
    },
    {
      "<leader>pp",
      function()
        require("telescope.builtin").find_files({
          prompt_title = "Plugins",
          cwd = vim.fn.stdpath("config") .. "/lua/plugins",
          attach_mappings = function(_, map)
            local actions = require("telescope.actions")
            local action_state = require("telescope.actions.state")
            map("i", "<c-y>", function(prompt_bufnr)
              local new_plugin = action_state.get_current_line()
              actions.close(prompt_bufnr)
              vim.cmd(string.format("edit ~/.config/nvim/lua/plugins/%s.lua", new_plugin))
            end)
            return true
          end,
        })
      end,
    },
    {
      "<leader>pf",
      function()
        require("telescope.builtin").find_files({
          -- inclui ocultos (.config etc.), menos o .git; respeita o .gitignore
          find_command = { "rg", "--files", "--hidden", "--glob", "!**/.git" },
        })
      end,
      desc = "Telescope Find Files",
    },
    {
      "<leader>ph",
      function()
        -- require("telescope").load_extension("fzf")
        require("telescope.builtin").help_tags()
      end,
      desc = "Telescope Help",
    },
    {
      "<leader>bb",
      function()
        require("telescope").extensions.file_browser.file_browser({ path = "%:h:p", select_buffer = true })
      end,
      desc = "Telescope file browser",
    },
  },
}
