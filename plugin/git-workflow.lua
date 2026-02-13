-- Prevent loading plugin twice
if vim.g.loaded_git_workflow then
    return
end
vim.g.loaded_git_workflow = true

-- Setup with default config if user hasn't called setup()
vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
        if not vim.g.git_workflow_setup_called then
            require('git-workflow').setup({})
        end
    end,
})
