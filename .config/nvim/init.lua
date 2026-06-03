
vim.o.number = true 
vim.o.signcolumn = 'yes'        -- Réserve de l'espace pour la colonne des signes (erreurs, git, etc.)
vim.o.cursorline = true -- underline the current line  
vim.o.relativenumber = true 

vim.o.wrap = false 

vim.o.tabstop = 2 
vim.o.shiftwidth = 2


vim.o.ignorecase = true
vim.o.smartcase = true          -- Ne respecte la casse que si la recherche contient des majuscules
vim.o.hlsearch = true           -- Active la mise en surbrillance des résultats
vim.o.incsearch = true

-- Options d'interface utilisateur
vim.o.termguicolors = true      -- Active les vraies couleurs (nécessaire pour la plupart des thèmes modernes)
vim.o.updatetime = 300          -- Fréquence de mise à jour (pour les messages d'erreurs, git signs)
vim.o.splitright = true         -- Ouvre les fenêtres verticales à droite
vim.o.splitbelow = true         -- Ouvre les fenêtres horizontales en bas

-- Options de fichiers/mémoire (pour une annulation persistante)
vim.o.undofile = true           -- Active l'historique d'annulation persistant
vim.o.undodir = vim.fn.stdpath('config') .. '/undodir' -- Stocke les fichiers d'annulation
vim.o.backup = false            -- Désactive les sauvegardes de fichiers
vim.o.swapfile = false          -- Désactive les fichiers d'échange (swap files)
-- Créer le dossier undodir s'il n'existe pas
vim.fn.mkdir(vim.o.undodir, 'p')

local ok_theme = pcall(vim.cmd.colorscheme, 'retrobox')
if not ok_theme then
  vim.cmd.colorscheme('habamax')
end
-- ===========================================================================
-- 3. MAPPAGES DE TOUCHES (KEYMAPS)
-- ===========================================================================
--
function Map(mode, lhs, rhs, opts)
    local options = { noremap = true, silent = true }
    if opts then
        options = vim.tbl_extend("force", options, opts)
    end
    vim.keymap.set(mode, lhs, rhs, options)
end

vim.g.mapleader = " "
-- Définit la touche Leader sur l'Espace.
-- C'est la base de tous les raccourcis de plugins (ex: <Leader>n pour NvimTree).
-- Mappages pour le presse-papier système (Windows/Linux/macOS)
vim.keymap.set({'n', 'x'}, 'gy', '"+y', {desc = 'Copy to system clipboard'})
vim.keymap.set({'n', 'x'}, 'gp', '"+p', {desc = 'Paste from system clipboard'})

-- Mappage rapide pour sauvegarder
vim.keymap.set('n', '<leader>w', ':w<CR>', {desc = 'Save file'})

-- Mappage pour effacer la surbrillance de recherche
vim.keymap.set('n', '<leader>cl', ':nohlsearch<CR>', {desc = 'Clear search highlights'})

-- Raccourcis pour les Buffers (fichiers ouverts)
vim.keymap.set('n', '[b', ':bprev<CR>', {desc = 'Previous Buffer'})
vim.keymap.set('n', ']b', ':bnext<CR>', {desc = 'Next Buffer'})
vim.keymap.set('n', '<leader>bd', ':bdelete<CR>', {desc = 'Delete current Buffer'})

-- Navigation entre les fenêtres (splits) avec Leader + H/J/K/L
vim.keymap.set('n', '<leader>h', '<C-w>h', {desc = 'Go to left window'})
vim.keymap.set('n', '<leader>j', '<C-w>j', {desc = 'Go to lower window'})
vim.keymap.set('n', '<leader>k', '<C-w>k', {desc = 'Go to upper window'})
vim.keymap.set('n', '<leader>l', '<C-w>l', {desc = 'Go to right window'})

vim.keymap.set('n', '<leader>x', '<cmd>ShowHelp<CR>', {desc = 'Show Help'})

Map("v", "<", "<gv")
Map("v", ">", ">gv")

Map("n", "<TAB>", ":bn<CR>")
Map("n", "<S-TAB>", ":bp<CR>")

vim.api.nvim_create_autocmd("FileType", {
  pattern = "haskell",
  callback = function()
    vim.opt_local.expandtab = true
    vim.opt_local.shiftwidth = 2
    vim.opt_local.softtabstop = 2
    vim.opt_local.tabstop = 2
  end,
})

require("config.lazy")
