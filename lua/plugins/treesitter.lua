return {
    {
        "nvim-treesitter/nvim-treesitter",
        init = function()
            -- les fichiers PHP utilisent le parseur sans HTML
            vim.treesitter.language.register("php_only", "php")
        end,
        opts = {
            ensure_installed = {
                -- requis par neotest : son sous-processus ignore l'alias ci-dessus
                "php",
                "php_only",
                "phpdoc",
            },
        },
    },
}
