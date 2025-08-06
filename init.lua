-- ######################################### --
--               CONFIG                      --
-- ######################################### --

vim.g.mapleader = ","

-- ka
vim.o.clipboard = "unnamedplus"
vim.o.cursorline = true
vim.o.termguicolors = true
vim.o.updatetime = 200
vim.o.completeopt = "menuone,noinsert,noselect"

-- display
vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = "yes"
vim.o.colorcolumn = "80"
vim.o.scrolloff = 8
vim.o.splitbelow = true
vim.o.splitright = true
vim.o.pumheight = 6
vim.o.termguicolors = true

-- search
vim.o.ignorecase = true
vim.o.smartcase = true

-- tabs indent
vim.o.expandtab = true
vim.o.tabstop = 4
vim.o.shiftwidth = 0
vim.o.smartindent = true
vim.o.autoindent = true
vim.o.wrap = false

-- backup swap
vim.o.undofile = true
vim.o.writebackup = true
vim.o.swapfile = false

local map = vim.keymap.set

map({ 'n', 'v', 'x' }, '<leader>y', '"+y<CR>')
map({ 'n', 'v', 'x' }, '<leader>d', '"+d<CR>')

map("n", "<C-h>", "<C-w>h") --switch windows
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")

map("n", "<leader>ca", vim.lsp.buf.code_action)

vim.pack.add({
    { src = "https://github.com/sainnhe/gruvbox-material" },
    { src = "https://github.com/echasnovski/mini.pick" },
    { src = "https://github.com/nvim-treesitter/nvim-treesitter" },
    { src = "https://github.com/mason-org/mason.nvim" },
    { src = "https://github.com/cohama/lexima.vim" },
})

require("mini.pick").setup()
require("nvim-treesitter.configs").setup({
    ensure_installed = { "lua", "c", "python" },
    sync_install = true,
    auto_install = true,
    highlight = { enable = true },
    ignore_install = {},
})
require("mason").setup()

vim.keymap.set('n', '<leader>f', ":Pick files<CR>")
vim.keymap.set('n', '<leader>h', ":Pick help<CR>")
vim.keymap.set('n', '<leader>lf', vim.lsp.buf.format)

vim.lsp.enable({ "lua_ls", "clangd" })

vim.diagnostic.config({
    virtual_text = {
        prefix = function(diagnostic)
            local symbols = {
                [vim.diagnostic.severity.ERROR] = ";; error: ",
                [vim.diagnostic.severity.WARN]  = ";; warning: ", -- lol
                [vim.diagnostic.severity.INFO]  = ";; info: ",
                [vim.diagnostic.severity.HINT]  = ";; hint: ",
            }
            return symbols[diagnostic.severity] or ""
        end,
        spacing = 4,
        source = "if_many",
    },
    signs = true,
    underline = {
        severity = { min = vim.diagnostic.severity.ERROR }
    },
    update_in_insert = true,
    severity_sort = true,
})

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    vim.bo[args.buf].omnifunc = "v:lua.vim.lsp.omnifunc"
  end
})

vim.g.gruvbox_material_foreground = 'mix'
vim.cmd.colorscheme 'gruvbox-material'
vim.cmd(":hi statusline guibg=NONE")
