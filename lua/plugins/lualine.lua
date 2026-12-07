return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    -- Custom function to fetch and display the current theme name
    local function show_theme()
      local name = vim.g.colors_name or "default"
      -- Capitalize the first letter for a cleaner look
      return "󰏘 " .. name:sub(1,1):upper() .. name:sub(2)
    end

    require("lualine").setup({
      options = {
        theme = "auto", -- Forces Lualine to sync with your active theme
        component_separators = { left = '│', right = '│'},
        section_separators = { left = '', right = '' },
        globalstatus = true, -- Uses one unified bar across all split windows
      },
      sections = {
        lualine_a = {'mode'},
        lualine_b = {'branch', 'diff', 'diagnostics'},
        lualine_c = {'filename'},
        -- Insert the custom theme widget into the right-hand section
        lualine_x = { show_theme, 'encoding', 'fileformat', 'filetype'},
        lualine_y = {'progress'},
        lualine_z = {'location'}
      },
    })
  end
}
