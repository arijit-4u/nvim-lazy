return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',
  config = function()
    local ts = require('nvim-treesitter')
    ts.setup({})
    ts.install({ 'lua', 'html', 'css', 'javascript', 'typescript', 'tsx', 'vim', 'vimdoc', 'markdown' })

    vim.api.nvim_create_autocmd('FileType', {
      pattern = { 'lua', 'html', 'css', 'javascript', 'typescript', 'javascriptreact', 'typescriptreact' },
      callback = function(args)
        if pcall(vim.treesitter.start, args.buf) then
          -- Enable Treesitter folding
          vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
          vim.wo[0][0].foldmethod = 'expr'

          -- Enable Treesitter indentation (experimental)
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
