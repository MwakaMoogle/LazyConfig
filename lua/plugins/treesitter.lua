return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  config = function()
    -- Safely try to load Treesitter. If it fails, silently abort so Lazy can finish downloading it.
    local status_ok, configs = pcall(require, "nvim-treesitter.configs")
    if not status_ok then
      return
    end

    configs.setup({
      ensure_installed = { 
        "c", "cpp", "go", "python", "rust", "java", 
        "erlang", "lua", "bash", "html", "css", "javascript", "vim"
      },
      auto_install = true,
      highlight = {
        enable = true, 
        additional_vim_regex_highlighting = false, 
      },
      indent = {
        enable = true,
      },
    })
  end
}
