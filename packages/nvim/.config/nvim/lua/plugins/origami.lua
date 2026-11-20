return {
  'chrisgrieser/nvim-origami',
  event = 'VeryLazy',
  opts = {
    useLspFoldsWithTreesitterFallback = { enabled = true },
    pauseFoldsOnSearch = true,
    foldtext = {
      enabled = true,
      lineCount = { template = ' 󰁂 %d ', hlgroup = 'MoreMsg' },
      diagnosticsCount = true,
      gitsignsCount = true,
    },
    autoFold = { enabled = false },
    foldKeymaps = { setup = true },
  },
  config = function(_, opts)
    require('origami').setup(opts)

    -- Octo temporarily runs :diffoff! to show a thread, restoring the pre-diff foldmethod.
    -- Origami has no buffer filter for its fold providers, so scope those hooks here.
    local group = vim.api.nvim_create_augroup('origami.foldexpr', { clear = false })
    for _, autocmd in ipairs(vim.api.nvim_get_autocmds { group = group }) do
      local callback = autocmd.callback
      vim.api.nvim_del_autocmd(autocmd.id)
      vim.api.nvim_create_autocmd(autocmd.event, {
        group = group,
        pattern = autocmd.pattern,
        desc = autocmd.desc,
        callback = function(event)
          if not vim.b[event.buf].octo_diff_props then return callback(event) end
        end,
      })
    end
  end,
}
-- vim: ts=2 sts=2 sw=2 et
