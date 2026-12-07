return {
    "stevearc/conform.nvim",
    lazy = false,
    config = function()
        require("conform").setup({
            formatters_by_ft = {
                lua = { "stylua" },
                python = { "isort", "black" },
                go = { "goimports", "gofmt" },
                c = { "clang-format" },
                cpp = { "clang-format" },
                rust = { "rustfmt" },
                erlang = { "erlfmt" },
                javascript = { "prettier" },
                html = { "prettier" },
                css = { "prettier" },
            },
            -- The format_on_save block has been deleted
        })
    end,
}
