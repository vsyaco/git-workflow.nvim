# git-workflow.nvim

A streamlined Git workflow plugin for Neovim that integrates Telescope, Diffview, and Fugitive for an enhanced Git experience.

## Features

- 🔍 **Telescope Integration**: Browse commit history with instant Diffview preview
- 📊 **Diffview Integration**: View changes and diffs in a beautiful interface
- 🌿 **Branch Management**: Quick branch switching and creation
- ⌨️ **Consistent Keybindings**: All Git operations under `<leader>g` prefix
- ⚙️ **Configurable**: Customize layouts, keymaps, and behavior

## Requirements

- Neovim >= 0.9.0
- [nvim-telescope/telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) (required)
- [sindrets/diffview.nvim](https://github.com/sindrets/diffview.nvim) (required)
- [tpope/vim-fugitive](https://github.com/tpope/vim-fugitive) (recommended)

## Installation

### Using [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
    'vsyaco/git-workflow.nvim',
    dependencies = {
        'nvim-telescope/telescope.nvim',
        'sindrets/diffview.nvim',
        'tpope/vim-fugitive',
    },
    config = function()
        require('git-workflow').setup({
            -- Optional: customize configuration
        })
    end,
}
```

### Using [packer.nvim](https://github.com/wbthomason/packer.nvim)

```lua
use {
    'vsyaco/git-workflow.nvim',
    requires = {
        'nvim-telescope/telescope.nvim',
        'sindrets/diffview.nvim',
        'tpope/vim-fugitive',
    },
    config = function()
        require('git-workflow').setup()
    end
}
```

## Default Keybindings

All keybindings use the `<leader>g` prefix by default:

### Commit History
- `<leader>gl` - Show repository commit log (opens Diffview on `<Enter>`)
- `<leader>gL` - Show current file commit log (opens Diffview on `<Enter>`)
  - `<C-o>` in commit picker - Open commit via Fugitive (alternative view)

### Diffview
- `<leader>gd` - Show unstaged changes
- `<leader>gD` - Show staged changes
- `<leader>gh` - Show file history in Diffview
- `<leader>gH` - Show repository history in Diffview
- `<leader>gx` - Close Diffview

### Branches
- `<leader>gb` - Switch branch (Telescope picker)
- `<leader>gB` - Create new branch

### Diffview Panel Keybindings
When in Diffview file panel:
- `j/k` - Navigate entries
- `<CR>` - Show diff
- `o` - Open file in editor
- `<C-o>` - Open file in new tab
- `s` - Stage/unstage file

## Configuration

### Default Configuration

```lua
require('git-workflow').setup({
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

    -- Keybindings prefix (default: '<leader>g')
    keymap_prefix = '<leader>g',
})
```

### Customization Examples

#### Change keymap prefix

```lua
require('git-workflow').setup({
    keymap_prefix = '<leader>G',  -- Use capital G instead
})
```

#### Customize Telescope layout

```lua
require('git-workflow').setup({
    telescope = {
        layout_strategy = 'horizontal',
        layout_config = {
            width = 0.95,
            height = 0.85,
        },
    },
})
```

#### Customize Diffview position

```lua
require('git-workflow').setup({
    diffview = {
        file_panel = {
            win_config = {
                position = "left",
                width = 40,
            },
        },
    },
})
```

## Workflow Examples

### Review Recent Changes
1. `<leader>gl` - Open commit history
2. Navigate with `j/k`, preview shows commit diff
3. Press `<Enter>` to open full Diffview for selected commit
4. Navigate files in Diffview panel with `j/k`
5. `<leader>gx` to close Diffview

### Review Current Work
1. `<leader>gd` - View unstaged changes
2. `<leader>gD` - View staged changes
3. Use `s` in file panel to stage/unstage files
4. `<leader>gx` to close when done

### Explore File History
1. Open the file you want to explore
2. `<leader>gh` - View file history in Diffview
3. Navigate through commits to see how the file evolved

## License

MIT

## Credits

Created by [vsyaco](https://github.com/vsyaco)

Built with:
- [Telescope](https://github.com/nvim-telescope/telescope.nvim)
- [Diffview](https://github.com/sindrets/diffview.nvim)
- [Fugitive](https://github.com/tpope/vim-fugitive)
