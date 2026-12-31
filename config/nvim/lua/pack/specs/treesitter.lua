local ok, ts = pcall(require, "nvim-treesitter")
if not ok then return end

-- Register the custom Blood parser before installing
vim.api.nvim_create_autocmd("User", {
  pattern = "TSUpdate",
  callback = function()
    require("nvim-treesitter.parsers").blood = {
      install_info = { url = "https://github.com/anomalyco/tree-sitter-blood" },
    }
  end,
})

local parsers = {
  "angular", "bash", "blade", "blood", "c", "caddy", "cmake", "cpp", "css", "csv",
  "dart", "dockerfile", "embedded_template", "fish", "go", "gomod", "gosum",
  "gowork", "html", "java", "javadoc", "javascript", "json", "kitty", "kotlin",
  "latex", "liquid", "lua", "luadoc", "luap", "markdown", "markdown_inline",
  "php", "proto", "python", "query", "rasi", "regex", "rust", "scss", "svelte",
  "swift", "terraform", "toml", "tsx", "typescript", "vim", "vimdoc", "vue",
  "yaml", "zig",
}

ts.install(parsers)
vim.treesitter.language.register("embedded_template", "ejs")

vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    local ft = vim.bo[args.buf].filetype
    pcall(vim.treesitter.start)

    if ft == "blood" then
      -- Use Blood's own indent/blood.lua instead of nvim-treesitter's indentexpr
      vim.wo[0][0].foldmethod = "expr"
      vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
      vim.wo[0][0].foldlevel = 99
    else
      vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})
