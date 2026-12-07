return {
  "taigrr/cyberpunk.nvim",
  lazy = false,
  priority = 1000,
  
  -- NOTE: If you only want this theme on Fedora, uncomment the 3 lines below:
  -- cond = function()
  --   return (vim.uv or vim.loop).os_uname().sysname == "Linux"
  -- end,
  
  config = function()
    require("cyberpunk").setup({
      transparent = true, 
      italic_comments = true,
      bold_functions = true,
    })
    
    vim.cmd([[colorscheme cyberpunk]])
  end
}
