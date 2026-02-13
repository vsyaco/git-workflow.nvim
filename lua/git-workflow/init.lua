local M = {}

local config = require('git-workflow.config')
local diffview_setup = require('git-workflow.diffview')
local keymaps = require('git-workflow.keymaps')

-- Main setup function
function M.setup(user_config)
    -- Merge user config with defaults
    config.setup(user_config)

    -- Check for required dependencies
    local ok_telescope, _ = pcall(require, 'telescope')
    if not ok_telescope then
        vim.notify("Git Workflow: Telescope is required but not found", vim.log.levels.ERROR)
        return
    end

    local ok_fugitive = vim.fn.exists(':Git')
    if ok_fugitive == 0 then
        vim.notify("Git Workflow: vim-fugitive is required but not found", vim.log.levels.WARN)
    end

    -- Setup diffview configuration
    diffview_setup.setup(config.options)

    -- Setup keymaps
    keymaps.setup(config.options)
end

return M
