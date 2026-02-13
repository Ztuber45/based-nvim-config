vim.o.guicursor = ""

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)

vim.keymap.set("n", "<Esc>", [[:let @/ = ""<CR>]], { noremap = true, silent = true })

vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")

vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

vim.keymap.set("x", "<leader>p", [["_dP]])

vim.keymap.set({"n", "v", "x"}, "<leader>y", [["+y]])
vim.keymap.set("n", "<leader>Y", [["+y$]])

vim.keymap.set({"n", "v", "x"}, "<leader>d", [["+d]])
vim.keymap.set("n", "<leader>D", [["+D]])

vim.keymap.set("i", "<C-c>", "<Esc>")

vim.keymap.set("n", "<C-k>", "<cmd>cnext<CR>zz")
vim.keymap.set("n", "<C-j>", "<cmd>cprev<CR>zz")
vim.keymap.set("n", "<leader>k", "<cmd>lnext<CR>zz")
vim.keymap.set("n", "<leader>j", "<cmd>lprev<CR>zz")

vim.keymap.set("n", "<leader>su", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])
vim.o.termguicolors = true

vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true
vim.o.smartindent = true
vim.o.autoindent = true

vim.o.scrolloff = 8

vim.o.wrap = false

vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = "yes"

vim.opt.isfname:append("@-@")

vim.o.swapfile = false
vim.o.backup = false
vim.o.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.o.undofile = true

vim.o.colorcolumn = "81"

vim.o.cursorline = true
vim.o.cursorcolumn = true

vim.o.hlsearch = true
vim.o.incsearch = true

vim.g.netrw_bufsettings = "noma nomod nu nobl nowrap ro"

vim.o.winborder = "single"

vim.diagnostic.config({ virtual_text = true })

vim.pack.add({
    { src = "https://github.com/ribru17/bamboo.nvim" },
    { src = "https://github.com/rose-pine/neovim", name = "rose-pine" },
    { src = "https://github.com/nvim-lua/plenary.nvim" },
    { src = "https://github.com/nvim-telescope/telescope.nvim", version = "v0.1.9" },
    { src = "https://github.com/neovim/nvim-lspconfig" },
    { src = "https://github.com/mason-org/mason.nvim" },
    { src = "https://github.com/mason-org/mason-lspconfig.nvim" },
    { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "master" },
    { src = "https://github.com/mbbill/undotree" },
    { src = "https://github.com/rafamadriz/friendly-snippets" },
    { src = "https://github.com/Saghen/blink.cmp", version = vim.version.range('1.*') },
    { src = "https://github.com/chomosuke/typst-preview.nvim", version = vim.version.range('1.*') },
    { src = "https://github.com/seblyng/roslyn.nvim" },
    { src = "https://github.com/tpope/vim-dadbod" },
    { src = "https://github.com/kristijanhusak/vim-dadbod-completion" },
    { src = "https://github.com/kristijanhusak/vim-dadbod-ui" },
})

vim.keymap.set("n", "<leader>u", vim.cmd.UndotreeToggle)

-- vim.pack.add calls remain the same, including adding friendly-snippets and blink.cmp

-- For the type annotations, these are LuaLS type hints (comments) that you can include
-- in your configuration file for better autocompletion and type checking in your editor.
-- Place them right before your opts table:

---@module 'blink.cmp'
---@type blink.cmp.Config
local opts = {
    -- All presets have the following mappings:
    -- C-space: Open menu or open docs if already open
    -- C-n/C-p or Up/Down: Select next/previous item
    -- C-e: Hide menu
    -- C-k: Toggle signature help (if signature.enabled = true)
    keymap = { preset = "default" },
    appearance = {
        nerd_font_variant = "mono" -- or normal
    },
    -- (Default) Only show the documentation popup when manually triggered
    completion = {
        documentation = { auto_show = false },
        list = {
            selection = {
                preselect = true,
                auto_insert = false
            }
        },
    },

    sources = {
        default = { "lsp", "path", "snippets", "buffer" },
        per_filetype = {
            sql = { 'snippets', 'dadbod', 'buffer' },
        },
        -- add vim-dadbod-completion to your completion providers
        providers = {
            dadbod = { name = "Dadbod", module = "vim_dadbod_completion.blink" },
        },
    },

    signature = { enabled = true },

    fuzzy = { implementation = "prefer_rust_with_warning" }
}

require("blink.cmp").setup(opts)

require("nvim-treesitter.configs").setup({
    ensure_installed = { "c_sharp", "razor", "typescript", "c", "rust", "typst", "lua" },
    highlight = { enable = true }
})

vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(event)
    if event.data.kind == 'install' or event.data.kind == 'update' then
      if event.data.spec.name == 'nvim-treesitter' then
        local ok, err = pcall(vim.cmd, 'TSUpdate')
        if not ok then
          vim.notify('TSUpdate failed: ' .. (err or 'unknown error'), vim.log.levels.WARN)
        end
      end
    end
  end,
})

require("mason").setup({
    registries = {
        "github:mason-org/mason-registry",
        "github:Crashdummyy/mason-registry",
    },
})
require("mason-lspconfig").setup({
    ensure_installed = {
        "lua_ls",
        "ts_ls",
        "html",
        "rust_analyzer",
        "clangd",
    }
})

require('telescope').setup({
    defaults = {
        file_ignore_patterns = { '%__virtual.cs$' },
    },
})

local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>pf', builtin.find_files, {})
vim.keymap.set('n', '<leader>ps', builtin.live_grep, {})
vim.keymap.set('n', '<leader>pb', builtin.buffers, {})
vim.keymap.set('n', '<leader>vh', builtin.help_tags, {})
vim.keymap.set('n', '<C-p>', builtin.git_files, {})
vim.keymap.set('n', '<leader>pws', function()
    local word = vim.fn.expand("<cword>")
    builtin.grep_string({ search = word })
end)
vim.keymap.set('n', '<leader>pWs', function()
    local word = vim.fn.expand("<cWORD>")
    builtin.grep_string({ search = word })
end)

local capabilities = require('blink.cmp').get_lsp_capabilities()

local on_attach = function(_, bufnr)
    local bufopts = { noremap = true, silent = true, buffer = bufnr }

    vim.keymap.set("n", "gd", vim.lsp.buf.definition, bufopts)
    vim.keymap.set("n", "gD", vim.lsp.buf.declaration, bufopts)
    vim.keymap.set("n", "gi", vim.lsp.buf.implementation, bufopts)
    vim.keymap.set("n", "gr", vim.lsp.buf.references, bufopts)
    vim.keymap.set("n", "K",  vim.lsp.buf.hover, bufopts)
    vim.keymap.set({"n", "i"}, "<C-h>", vim.lsp.buf.signature_help, bufopts)

    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, bufopts)
    vim.keymap.set("n", "<leader>qf", vim.lsp.buf.code_action, bufopts)
    vim.keymap.set("n", "<leader>wa", vim.lsp.buf.add_workspace_folder, bufopts)
    vim.keymap.set("n", "<leader>wr", vim.lsp.buf.remove_workspace_folder, bufopts)
    vim.keymap.set("n", "<leader>wl", function()
        print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
    end, bufopts)

    vim.keymap.set("n", "<leader>sd", builtin.lsp_document_symbols, {
        buffer = bufnr, desc = "[S]earch [D]ocument symbols"
    })

    vim.keymap.set("n", "<leader>sw", builtin.lsp_workspace_symbols, {
        buffer = bufnr, desc = "[S]earch [W]orkspace symbols"
    })

    -- Optional: show diagnostics line/virtual text only for current buffer
    vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, bufopts)
    vim.keymap.set("n", "]d", vim.diagnostic.goto_next, bufopts)
    vim.keymap.set("n", "<leader>vd", vim.diagnostic.open_float, bufopts)
    -- vim.keymap.set("n", "<leader>vd", function()
    --     vim.diagnostic.open_float(nil, { focus = true })
    -- end, bufopts)
end

local servers = require("mason-lspconfig").get_installed_servers()

for _, server in ipairs(servers) do
    vim.lsp.config(server, {
        on_attach = on_attach,
        capabilities = capabilities,
        -- settings = { ... }  -- optional per-server config
    })

    vim.lsp.enable(server)
end

require("rose-pine").setup({
    dim_inactive_windows = true,
    extend_background_behind_borders = true,

    styles = {
        bold = true,
        italic = false,
        transparency = true,
    },
})

vim.cmd("colorscheme rose-pine-moon")

vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })

require("roslyn").setup({
    filewatching = "auto",
    choose_target = nil,
    ignore_target = nil,
    broad_search = false,
    lock_target = false,
    silent = false,
})

vim.lsp.config("roslyn", {
    capabilities = capabilities,
    on_attach = on_attach,
    settings = {
        ["csharp|background_analysis"] = {
            dotnet_analyzer_diagnostics_scope = "fullSolution",  -- Enables full diagnostics across the solution  
            dotnet_compiler_diagnostics_scope = "fullSolution",
        },
        ["csharp|inlay_hints"] = {
            csharp_enable_inlay_hints_for_implicit_variable_types = true,
            csharp_enable_inlay_hints_for_lambda_parameter_types = true,
            -- Add others as needed  
        },
    },
})

vim.api.nvim_create_user_command("DBConnect", function(opts)
    local connection = opts.args
    vim.env.DATABASE_URL = connection
    vim.w.db = connection

    vim.notify("Dadbod connected (w:db set) to: " .. connection, vim.log.levels.INFO)
end, { nargs = 1 })

vim.api.nvim_create_autocmd('TextYankPost', {
    group = vim.api.nvim_create_augroup('highlight_yank', {}),
    desc = 'Hightlight selection on yank',
    pattern = '*',
    callback = function()
        vim.highlight.on_yank { higroup = 'IncSearch', timeout = 69 }
    end,
})
