local M = {}

local telescope = require('telescope.builtin')
local actions = require('telescope.actions')
local action_state = require('telescope.actions.state')

-- Common function to open diffview for selected commit
local function open_diffview_for_commit(prompt_bufnr)
    local entry = action_state.get_selected_entry()
    actions.close(prompt_bufnr)
    if entry then
        vim.cmd("DiffviewOpen " .. entry.value .. "^!")
    end
end

-- Common function to open commit via fugitive
local function open_fugitive_show(prompt_bufnr)
    local entry = action_state.get_selected_entry()
    actions.close(prompt_bufnr)
    if entry then
        vim.cmd("Git show " .. entry.value)
    end
end

-- Common telescope picker configuration with diffview integration
local function create_commit_picker_config(config, include_fugitive)
    return vim.tbl_deep_extend('force', {
        previewer = true,
        layout_strategy = config.telescope.layout_strategy,
        layout_config = config.telescope.layout_config,
        attach_mappings = function(prompt_bufnr, map)
            -- Enter: open diffview for commit
            actions.select_default:replace(function()
                open_diffview_for_commit(prompt_bufnr)
            end)

            -- Ctrl+o: open via fugitive (alternative)
            if include_fugitive then
                map('i', '<C-o>', function()
                    open_fugitive_show(prompt_bufnr)
                end)
            end

            return true
        end,
    }, {})
end

-- Show repository commit history
function M.show_git_log(config)
    telescope.git_commits(create_commit_picker_config(config, true))
end

-- Show current file commit history
function M.show_file_log(config)
    telescope.git_bcommits(create_commit_picker_config(config, false))
end

-- Show git branches
function M.show_branches()
    telescope.git_branches({
        previewer = false,
    })
end

-- Create new branch interactively
function M.create_branch()
    vim.ui.input({ prompt = "New branch: " }, function(name)
        if name and name ~= "" then
            vim.cmd("Git checkout -b " .. name)
        end
    end)
end

return M
