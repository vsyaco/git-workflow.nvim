local M = {}

local telescope = require('git-workflow.telescope')

-- Setup all keymaps
function M.setup(config)
    local prefix = config.keymap_prefix

    -- Telescope Git Log
    vim.keymap.set('n', prefix .. 'l', function()
        telescope.show_git_log(config)
    end, { desc = "Git: repository log → diffview" })

    vim.keymap.set('n', prefix .. 'L', function()
        telescope.show_file_log(config)
    end, { desc = "Git: file log → diffview" })

    -- Diffview Commands
    vim.keymap.set('n', prefix .. 'd', '<cmd>DiffviewOpen<CR>',
        { desc = "Git: show unstaged changes" })

    vim.keymap.set('n', prefix .. 'D', '<cmd>DiffviewOpen --staged<CR>',
        { desc = "Git: show staged changes" })

    vim.keymap.set('n', prefix .. 'h', '<cmd>DiffviewFileHistory %<CR>',
        { desc = "Git: file history (diffview)" })

    vim.keymap.set('n', prefix .. 'H', '<cmd>DiffviewFileHistory<CR>',
        { desc = "Git: repository history (diffview)" })

    vim.keymap.set('n', prefix .. 'x', '<cmd>DiffviewClose<CR>',
        { desc = "Git: close diffview" })

    -- Branches
    vim.keymap.set('n', prefix .. 'b', telescope.show_branches,
        { desc = "Git: switch branch" })

    vim.keymap.set('n', prefix .. 'B', telescope.create_branch,
        { desc = "Git: create new branch" })
end

return M
