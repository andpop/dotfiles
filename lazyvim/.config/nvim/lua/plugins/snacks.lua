return {
  "folke/snacks.nvim",
  opts = {
    scroll = { enabled = false },
    picker = {
      -- Включает скрытые файлы во всех пикерах по умолчанию (включая Explorer)
      hidden = true,
      -- Если также нужно показывать файлы из .gitignore, раскомментируйте строку ниже:
      -- ignored = true,
      sources = {
        explorer = {
          hidden = true,
          -- ignored = true,
        },
        files = {
          hidden = true,
          -- ignored = true,
        },
        grep = {
          hidden = true,
          -- ignored = true,
        },
      },
    },
  },
}
