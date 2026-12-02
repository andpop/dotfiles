return {
  {
    "Wansmer/langmapper.nvim",
    lazy = false,
    priority = 1,
    opts = {
      default_layout = [[ABCDEFGHIJKLMNOPQRSTUVWXYZ<>:"{}~abcdefghijklmnopqrstuvwxyz,.;'[]`]],
      layouts = {
        ru = {
          id = "ru",
          layout = "ФИСВУАПРШОЛДЬТЩЗЙКЫЕГМЦЧНЯБЮЖЭХЪËфисвуапршолдьтщзйкыегмцчнябюжэхъё",
        },
      },
    },
    config = function(_, opts)
      local lm = require("langmapper")
      lm.setup(opts)
      lm.hack_get_keymap()

      vim.api.nvim_create_autocmd("User", {
        pattern = "LazyDone",
        once = true,
        callback = function()
          lm.automapping({ global = true, buffer = true })
        end,
      })
    end,
  },
}
