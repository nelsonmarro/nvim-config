return {
  {
    "folke/noice.nvim",
    opts = function(_, opts)
      -- pyright emite un progreso ("1 file to analyze") en cada edición y noice lo
      -- muestra como notificación. Se omite solo el progreso de pyright; sus
      -- diagnósticos y mensajes de error siguen apareciendo.
      opts.routes = opts.routes or {}
      table.insert(opts.routes, {
        filter = {
          event = "lsp",
          kind = "progress",
          cond = function(message)
            local client = vim.tbl_get(message.opts, "progress", "client")
            return client == "pyright" or client == "basedpyright"
          end,
        },
        opts = { skip = true },
      })
    end,
  },
}
