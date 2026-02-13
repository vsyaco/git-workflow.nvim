local M = {}

-- Setup diffview with custom keymaps
function M.setup(config)
    local ok, diffview = pcall(require, "diffview")
    if not ok then
        vim.notify("Diffview plugin not found. Install sindrets/diffview.nvim", vim.log.levels.WARN)
        return
    end

    local diffview_actions = require("diffview.actions")

    local diffview_config = vim.tbl_deep_extend('force', config.diffview, {
        keymaps = {
            file_panel = {
                ["j"] = diffview_actions.next_entry,
                ["k"] = diffview_actions.prev_entry,
                ["<CR>"] = diffview_actions.select_entry,        -- Show diff
                ["o"] = diffview_actions.goto_file_edit,         -- Open file
                ["<C-o>"] = diffview_actions.goto_file_tab,      -- Open in new tab
                ["s"] = diffview_actions.toggle_stage_entry,     -- Stage/unstage
            },
            file_history_panel = {
                ["j"] = diffview_actions.next_entry,
                ["k"] = diffview_actions.prev_entry,
                ["<CR>"] = diffview_actions.select_entry,
                ["o"] = diffview_actions.goto_file_edit,
            },
        },
    })

    diffview.setup(diffview_config)
end

return M
