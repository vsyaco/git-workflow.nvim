local M = {}

-- Default configuration
M.defaults = {
    -- Telescope layout configuration
    telescope = {
        layout_strategy = 'vertical',
        layout_config = {
            height = 0.9,
            preview_height = 0.6,
        },
    },

    -- Diffview configuration
    diffview = {
        enhanced_diff_hl = true,
        view = {
            default = { layout = "diff2_horizontal" },
            file_history = { layout = "diff2_horizontal" },
        },
        file_panel = {
            listing_style = "list",
            win_config = {
                position = "right",
                width = 35,
            },
        },
    },

    -- Keybindings prefix
    keymap_prefix = '<leader>g',
}

-- Current configuration (merged with user config)
M.options = {}

-- Setup function to merge user config with defaults
function M.setup(user_config)
    M.options = vim.tbl_deep_extend('force', M.defaults, user_config or {})
end

return M
