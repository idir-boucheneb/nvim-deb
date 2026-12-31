return {
    {
        "mfussenegger/nvim-lint",
        optional = true,
        opts = {
            linters_by_ft = {
                php = { "phpstan" },
            },
            linters = {
                phpstan = {
                    -- évite l'erreur ENOENT hors d'un projet qui a phpstan ;
                    -- nvim-lint le cherche aussi depuis le dossier courant
                    condition = function()
                        return vim.uv.fs_stat("vendor/bin/phpstan") ~= nil
                            or vim.fn.executable("phpstan") == 1
                    end,
                },
            },
        },
    },
}
