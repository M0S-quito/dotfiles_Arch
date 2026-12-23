-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
--
-- 맞춤법 검사 비활성화
vim.opt.spell = false

-- 코드 옆 진단 메시지 숨기기
vim.diagnostic.config({
  virtual_text = false,
  virtual_lines = false,
  underline = true,
  signs = true,
})

-- 자동 포멧팅 비활성화
vim.g.autoformat = false
