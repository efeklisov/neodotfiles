vim.g.python3_host_prog = '~/.pyenv/versions/neovim-3.13/bin/python'
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0

vim.g.any_jump_disable_default_keybindings = 1

vim.pack.add({
    -- Productivity
    {src = 'https://github.com/MagicDuck/grug-far.nvim'},
    {src = 'https://github.com/pechorin/any-jump.vim'},
    {src = 'https://github.com/stevearc/oil.nvim'},
    {src = 'https://github.com/numToStr/Comment.nvim'},
    {src = 'https://github.com/kylechui/nvim-surround'},
    {src = 'https://github.com/nvim-telescope/telescope.nvim'},
    {src = 'https://github.com/nvim-telescope/telescope-file-browser.nvim'},
    {src = 'https://github.com/nvim-lua/plenary.nvim'},
    {src = 'https://github.com/tpope/vim-abolish'},
    {src = 'https://github.com/windwp/nvim-autopairs'},
    {src = 'https://github.com/lewis6991/gitsigns.nvim'},
    {src = 'https://github.com/mason-org/mason.nvim'},
    {src = 'https://github.com/neovim/nvim-lspconfig'},
    {src = 'https://github.com/Saghen/blink.cmp'},

    -- Themes
    {src = 'https://github.com/vague2k/vague.nvim'},
    {src = 'https://github.com/folke/tokyonight.nvim'},
    {src = 'https://github.com/catppuccin/nvim'},
    {src = 'https://github.com/rebelot/kanagawa.nvim'},
    {src = 'https://github.com/baliestri/aura-theme'},
    {src = 'https://github.com/rose-pine/neovim'},
    {src = 'https://github.com/neanias/everforest-nvim'},
    {src = 'https://github.com/oxfist/night-owl.nvim'},
    {src = 'https://github.com/maxmx03/dracula.nvim'},
    {src = 'https://github.com/navarasu/onedark.nvim'},
    {src = 'https://github.com/bluz71/vim-nightfly-colors'},
    {src = 'https://github.com/AlexvZyl/nordic.nvim'},
    {src = 'https://github.com/ellisonleao/gruvbox.nvim'},
    {src = 'https://github.com/mellow-theme/mellow.nvim'},
    {src = 'https://github.com/marko-cerovac/material.nvim'},

    -- Fanciness
    {src = 'https://github.com/nvim-lualine/lualine.nvim'},
    {src = 'https://github.com/nvim-tree/nvim-web-devicons'},
    {src = 'https://github.com/nvim-treesitter/nvim-treesitter'},
    {src = 'https://github.com/hiphish/rainbow-delimiters.nvim'},
})

vim.o.winborder = "rounded"
vim.o.termguicolors = true -- Full color mode
vim.o.showcmd = false -- Do not show last command
vim.o.showmode = false -- Do not show mode in cmd
vim.o.splitbelow = true -- Horizontal splits go downwards
vim.o.splitright = true -- Vertical splits go to the right
vim.o.mouse='nvi' -- Default mouse
vim.o.mousehide = true -- Hide system cursor after a while
vim.o.expandtab = false -- Tabs are spaces now
vim.o.shiftwidth = 4 -- Visible width of a tab
vim.o.softtabstop = 4 -- Amount of spaces in a tab
vim.o.tabstop = 4 -- Amount of spaces in a tab
vim.o.number = true -- Relative line numbers with absolute current #1
vim.o.relativenumber = true -- Relative line numbers with absolute current #2
vim.o.signcolumn='yes' -- 'number' Squash sign and number columns
vim.o.wrap = false -- Break lines by words #1
-- vim.o.linebreak = true -- Break lines by words #2
-- vim.o.list = false -- Break lines by words #3
vim.o.showtabline = 0 -- Hide buffer list on top
vim.o.ignorecase = true -- Ignore case when searching
vim.o.smartcase = true -- Case sensitive search if has uppercase letters
vim.o.foldmethod = 'manual' -- Manual folding
vim.o.foldnestmax = 10 -- Maximum folding depth
vim.o.foldlevelstart = 99 -- Open file unfolded, screws with 'zm' (Use zM and zR)
vim.o.foldenable = true -- Start unfolded, enable and disable folds by 'zc'
vim.o.conceallevel = 0 -- Do not hide syntax in languages like markdown
-- vim.o.backup = false -- Disable backup #1
-- vim.o.writebackup = false -- Disable backup #2
vim.o.updatetime = 300 -- Shorter update delay
-- vim.opt_global.shortmess:append("c") -- Don't pass messages to completion menu
vim.o.laststatus = 3 -- Unified status line
vim.opt.listchars = { space = '·', tab = '<->', eol = '↲', nbsp = '␣', extends = '→', precedes = '←', }

vim.g.mapleader = ' ' -- Prefix for mappings

vim.o.completeopt='menu,menuone,noselect'

vim.filetype.add({ extension = { usf = 'hlsl', ush = 'hlsl', hlsl = 'hlsl' } })

vim.api.nvim_create_user_command('M', ':enew | put =execute(\'<args>\')', { nargs = '*' })

---- Basic mappings

-- Ultrasonic Vision
vim.keymap.set('n', '<leader>v', '<CMD>set list!<CR>')

-- Aim assist
vim.keymap.set('n', '<leader>l', '<CMD>set cursorline!<CR><CMD>set cursorcolumn!<CR>')

-- Turn off ex mode
vim.keymap.set('n', 'Q', '<Nop>')

-- Conform 'Y' to 'D' and 'C'
vim.keymap.set('n', 'Y', 'y$')

-- Copy binds
vim.keymap.set('v', '<C-c>', '"+y')
vim.keymap.set('n', '<C-c>', '^v$"+y')
-- Paste binds
vim.keymap.set('i', '<C-v>', '<C-o><CMD>set paste<CR><C-r>+<C-o>:set nopaste<CR>', { silent = true })
vim.keymap.set('n', '<C-v>', '<CMD>set paste<CR>"+p<CMD>set nopaste<CR>', { silent = true })
vim.keymap.set('c', '<C-v>', '<C-r>+')
vim.keymap.set('v', '<C-v>', 'c<C-r>+<Esc>')

-- Paste file path to clipboard
vim.keymap.set('n', '<leader>g', function ()
    local cleaned_path = vim.fn.expand('%:p')
    vim.fn.setreg('+', cleaned_path)
    print('Copied ' .. cleaned_path .. ' to clipboard')
end)

-- Select whole text
vim.keymap.set('n', '<leader>a', 'ggVG')

-- Save file
vim.keymap.set('n', '<C-s>', '<CMD>w<CR>')

-- Substitution template
vim.keymap.set('c', '<F1>', '%s///gIe<Left><Left><Left><Left><Left>')

-- Edit config
vim.keymap.set('n', '<leader>e', '<CMD>e ~/.config/nvim/init.lua<CR>')

-- Source config
vim.keymap.set('n', '<leader>w', '<CMD>luafile ~/.config/nvim/init.lua<CR><CMD>echom "config is sourced"<CR>')

-- Remove trailing whitespace
vim.keymap.set('n', '<leader>=', '<CMD>let _s=@/ <Bar> %s/\\s\\+$//e <Bar> let @/=_s <Bar> nohl <Bar> unlet _s <CR><CMD>echom "whitespace deleted"<CR>')

-- Turn off highlight
vim.keymap.set('n', '<leader>h', '<CMD>noh<CR>', { silent = true })

---- Plugins

-- Productivity

require('grug-far').setup{}

require("oil").setup{}

require('Comment').setup{}

local ft = require('Comment.ft')
ft({'hlsl'}, ft.get('c'))

require("nvim-surround").setup{}

require('telescope').setup{
    defaults = {
        mappings = {
            i = {
                ["<C-h>"] = "which_key",
                ["<M-->"] = "select_horizontal",
                ["<M-\\>"] = "select_vertical",
                ["<C-v>"] = false,
                ["<C-x>"] = false,
                ["<M-f>"] = require("telescope.actions").to_fuzzy_refine,
            }
        },
        cache_picker = {
            num_pickers=-1,
            limit_entires=5000,
            ignore_empty_prompt=true,

        },
        layout_strategy='vertical',
        layout_config={width=0.9},
    }
}

require("nvim-autopairs").setup{
    enable_check_bracket_line = true
}

require('gitsigns').setup{}

require('mason').setup{}

require('blink.cmp').setup{
    completion = {
        documentation = {
            auto_show = true
        }
    },

    cmdline = {
        enabled = false,
    }
}

vim.lsp.enable({"lua_ls", "clangd", "pyright"})

vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            workspace = {
                library = vim.api.nvim_get_runtime_file("", true),
            }
        }
    }
})

-- Fanciness

require('lualine').setup{}

require('nvim-treesitter.configs').setup{
    ensure_installed = { 'lua', 'c', 'cpp', 'cmake', 'vim', 'hlsl', 'glsl', 'vimdoc', 'css', 'html', 'javascript', 'json' },
    highlight = { enable = true, },
}

require('rainbow-delimiters.setup').setup{}

---- Plugin mappings

vim.keymap.set("n", "<leader>j", "<CMD>AnyJump<CR>")
vim.keymap.set("v", "<leader>j", "<CMD>AnyJumpVisual<CR>")
vim.keymap.set("n", "<leader>r", "<CMD>AnyJumpLastResults<CR>")

vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })

vim.keymap.set('n', '<F1>', function() require('telescope.builtin').help_tags({}) end)

vim.keymap.set('n', '<F2>', function() require('telescope.builtin').find_files({ default_text = vim.fn.expand('%:t:r') }) end)
vim.keymap.set('n', '<F3>', function() require('telescope.builtin').find_files({}) end)

vim.keymap.set('n', '<F4>', function() require('telescope.builtin').buffers({}) end)
vim.keymap.set('n', '<F5>', function() require('telescope.builtin').keymaps({}) end)

vim.keymap.set('n', '<F7>', function() require('telescope.builtin').resume({}) end)
vim.keymap.set('n', '<F8>', function() require('telescope.builtin').pickers({}) end)
vim.keymap.set('n', '<F9>', function() require('telescope.builtin').colorscheme({enable_preview=true, ignore_builtins=true}) end)
