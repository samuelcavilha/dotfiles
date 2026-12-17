-- nvim-treesitter (branch main): não existe mais o require("nvim-treesitter.configs").setup.
-- Instalar parsers precisa do `tree-sitter` (pacote tree-sitter-cli) e de um compilador C.
local parsers = {
  "lua", "luadoc", "vim", "vimdoc", "query", "bash",
  "php", "php_only", "blade", "html", "css",
  "javascript", "typescript", "tsx", "json",
  "go", "python", "sql", "markdown", "markdown_inline",
}

return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local ts = require("nvim-treesitter")
      if vim.fn.executable("tree-sitter") == 1 then
        ts.install(parsers) -- assíncrono; não faz nada se já estiverem instalados
      end

      local available = nil
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("my.treesitter", { clear = true }),
        callback = function(args)
          local buf = args.buf
          local lang = vim.treesitter.language.get_lang(args.match)
          if not lang then
            return
          end

          local function start()
            if not vim.api.nvim_buf_is_valid(buf) then
              return
            end
            if pcall(vim.treesitter.start, buf, lang) then
              -- indentação pelo treesitter (equivale ao antigo indent = { enable = true })
              vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            end
          end

          local ok, loaded = pcall(vim.treesitter.language.add, lang)
          if ok and loaded then
            start()
          elseif vim.fn.executable("tree-sitter") == 1 then
            -- equivale ao antigo auto_install = true
            available = available or ts.get_available()
            if vim.tbl_contains(available, lang) then
              ts.install({ lang }):await(vim.schedule_wrap(start))
            end
          end
        end,
      })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    branch = "main",
    event = "VeryLazy",
    config = function()
      require("nvim-treesitter-textobjects").setup({ select = { lookahead = true } })

      local select = require("nvim-treesitter-textobjects.select")
      for keys, capture in pairs({
        af = "@function.outer",
        ["if"] = "@function.inner",
        ac = "@conditional.outer",
        ic = "@conditional.inner",
        al = "@loop.outer",
        il = "@loop.inner",
      }) do
        vim.keymap.set({ "x", "o" }, keys, function()
          select.select_textobject(capture, "textobjects")
        end, { desc = "Treesitter " .. capture })
      end
    end,
  },
}
