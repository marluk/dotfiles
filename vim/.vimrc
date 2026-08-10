" marluk's .vimrc — Monokai + quality-of-life defaults
" Will be expanded later; placeholder for now

set nocompatible
filetype plugin indent on
syntax on

" ── Appearance ─────────────────────────────────────────────────────────
set background=dark
colorscheme monokai
set termguicolors
set number
set cursorline
set colorcolumn=80

" ── Indentation ───────────────────────────────────────────────────────
set autoindent
set smartindent
set tabstop=4
set shiftwidth=4
set expandtab

" ── Search ────────────────────────────────────────────────────────────
set ignorecase
set smartcase
set hlsearch
set incsearch

" ── Behavior ──────────────────────────────────────────────────────────
set hidden              " switch buffers without saving
set autoread            " reload files changed outside vim
set history=1000
set undolevels=1000
set wildmenu
set wildmode=list:longest
set mouse=              " disable mouse (no --VISUAL-- on drag)