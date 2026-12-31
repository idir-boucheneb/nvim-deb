return {
    {
        "nvim-neotest/neotest",
        dependencies = {
            "olimorris/neotest-phpunit",
        },
        opts = {
            adapters = {
                -- sans adaptateur, neotest ne trouve aucun test PHP
                ["neotest-phpunit"] = {
                    -- vendor en plus des valeurs par défaut : pas de tests tiers
                    filter_dirs = { ".git", "node_modules", "vendor" },
                },
            },
        },
    },
}
