-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Автоматическое переключение системной раскладки через xkb-switch
if vim.fn.executable("xkb-switch") == 1 then
  local saved_layout = "us"
  local layout_group = vim.api.nvim_create_augroup("AutoKeyboardLayout", { clear = true })

  -- При выходе из режима вставки (нажатии Esc): запоминаем раскладку и ставим английскую
  vim.api.nvim_create_autocmd("InsertLeave", {
    group = layout_group,
    callback = function()
      local current = vim.trim(vim.fn.system("xkb-switch"))
      if current ~= "" then
        saved_layout = current
      end
      if saved_layout ~= "us" then
        vim.fn.system("xkb-switch -s us")
      end
    end,
  })

  vim.api.nvim_create_autocmd("InsertEnter", {
    -- При входе в режим вставки (i, a, o и др.): возвращаем ту раскладку, которая была
    group = layout_group,
    callback = function()
      if saved_layout ~= "us" then
        vim.fn.system("xkb-switch -s " .. saved_layout)
      end
    end,
  })

  -- При возврате фокуса в окно Neovim из других программ: сбрасываем на английскую
  vim.api.nvim_create_autocmd("FocusGained", {
    group = layout_group,
    callback = function()
      if vim.fn.mode() == "n" then
        vim.fn.system("xkb-switch -s us")
      end
    end,
  })
end

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "markdown" },
  callback = function()
    -- Показываем все скрытые символы разметки (кавычки, звёздочки, ссылки)
    vim.opt_local.conceallevel = 0
    -- Останавливаем Treesitter для этого буфера (убирает стилизацию и шрифты)
    vim.treesitter.stop()
  end,
})
