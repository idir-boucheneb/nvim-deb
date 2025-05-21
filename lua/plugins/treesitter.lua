-- add more treesitter parsers
return {
    "nvim-treesitter/nvim-treesitter",
    build = function()
        require("nvim-treesitter.install").update({ with_sync = true })
    end,
    dependencies = {
        {
            "JoosepAlviste/nvim-ts-context-commentstring",
            opts = {
                custom_calculation = function(_, language_tree)
                    if language_tree._lang ~= "php" then
                        return "{{-- %s --}}"
                    end
                end,
            },
        },
        "nvim-treesitter/nvim-treesitter-textobjects",
    },
    opts = {
        ensure_installed = "all",
        auto_install = true,
        highlight = {
            enable = true,
        },
        -- Needed because treesitter highlight turns off autoindent for php files
        indent = {
            enable = true,
        },
    },
}
