return {

    {
        "folke/tokyonight.nvim",
        lazy = false,
        priority = 1000,
        opts = {
            -- Options: "night", "storm", "day", "moon"
            style = "night",
            transparent = false, -- Set to true to remove background color
            terminal_colors = true,
            styles = {
                comments = { italic = true },
                keywords = { italic = true },
            },
        },
    },
    -- File Explorer
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons", -- This brings in your cute Nerd Font icons!
            "MunifTanjim/nui.nvim",
        },
        opts = {
            filesystem = {
                follow_current_file = {
                    enabled = true, -- Automatically highlights the file you are currently editing
                },
                filtered_items = {
                    visible = true, -- Show hidden/dot files by default
                    hide_dotfiles = false,
                    hide_gitignored = false,
                },
            },
        },
    },
    -- Markdown Rendering
    {
        "MeanderingProgrammer/render-markdown.nvim",
        dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
        -- passing opts = {} is shorthand for triggering the plugin's default settings
        opts = {},
    }
}
