return {
    "stevearc/conform.nvim",
        opts = {
        formatters_by_ft = {
            lua = { "stylua" },
            sh = { "shfmt" },
            php = { "pint", },
            json = { "prettier" },
            xml = { "prettier" },
            ["_"] = { "prettier" },
        },
        formatters = {
            -- pint = {
            --    condition = function(_, ctx)
            --        return vim.fs.find({ "pint.json" }, { path = ctx.filename, upward = true })[0] ~= nil
            --    end,
            --    meta = {
            --        url = "https://github.com/laravel/pint",
            --        description = "Laravel Pint is an opinionated PHP code style fixer for minimalists. Pint is built on top of PHP-CS-Fixer and makes it simple to ensure that your code style stays clean and consistent.",
            --    },
            --    command = util.find_executable({
            --        "vendor/bin/pint",
            --        vim.fn.stdpath("data") .. "/mason/bin/pint",
            --    }, "pint"),
            --    args = { "$FILENAME", },
            --    stdin = false,
            -- },
            sqlfluff = {
                args = { "format", "--dialect=postgres", "-" },
            }
        },
        format_on_save = {
            timeout_ms = 5000,
            lsp_fallback = true,
        },
    }
}
