-- 1. Bootstrap do Lazy.nvim (instala o gerenciador automaticamente)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- 2. Configuração dos Plugins
require("lazy").setup({
  { 
    "ellisonleao/gruvbox.nvim", 
    priority = 1000, 
    config = function()
      require("gruvbox").setup({
        terminal_colors = true,
        undercurl = true,
        underline = true,
        bold = true,
        italic = {
          strings = true,
          emphasis = true,
          comments = true,
          operators = false,
          folds = true,
        },
        strikethrough = true,
        invert_selection = false,
        invert_signs = false,
        invert_tabline = false,
        invert_intend_guides = false,
        inverse = true,
        contrast = "hard", -- Opções: "soft", "medium", "hard"
        palette_overrides = {},
        overrides = {},
        dim_inactive = false,
        transparent_mode = false,
      })
      vim.cmd("colorscheme gruvbox")
    end
  },
})

-- 3. Configurações de Interface Básicas
vim.o.background = "dark"    -- Fundo escuro
vim.opt.number = true        -- Ativa números de linha
vim.opt.relativenumber = true -- Números relativos (ótimo para navegação)
vim.opt.termguicolors = true  -- Ativa cores reais (necessário para o Gruvbox brilhar)
