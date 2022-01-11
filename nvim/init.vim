"let g:python3_host_prog = '/Users/bhuwanbhatt/.pyenv/shims/python'
let g:python3_host_prog = $HOME . "/.pyenv/versions/neovim3/bin/python"

set hidden " automatically transfers edited files to hidden buffers so that we can navigate to other onea

set encoding=utf-8
set number relativenumber
syntax enable
set noswapfile
set scrolloff=7

set tabstop=4
set softtabstop=4
set shiftwidth=4
set expandtab
set autoindent
set fileformat=unix

set nohlsearch
let mapleader=','

" Map escape to jh 
inoremap jk <Esc>

call plug#begin('~/.nvim/plugged')


Plug 'morhetz/gruvbox'
Plug 'preservim/nerdtree'
Plug 'preservim/nerdcommenter'
Plug 'norcalli/nvim-colorizer.lua'
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'SirVer/ultisnips'

Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'heavenshell/vim-pydocstring'
" Intellisense engine
Plug 'neoclide/coc.nvim', {'branch': 'release'}
" Git integration
Plug 'tpope/vim-fugitive'
" Auto-close braces and scopes
Plug 'jiangmiao/auto-pairs'
"Plug 'averms/black-nvim', {'do': ':UpdateRemotePlugins'}
Plug 'psf/black', { 'branch': 'main' }
Plug 'fisadev/vim-isort'
call plug#end()



colorscheme gruvbox
let g:airline_theme='gruvbox'

if (has("termguicolors"))
    set termguicolors
endif

lua require 'colorizer' .setup()

"NERD commenter
"
nmap <C-_> <Plug>NERDCommenterToggle 
nmap <C-_> <Plug>NERDCommenterToggle<CR>gv

"NERD TREE
let NERDTreeQuitOnOpen=1
nmap <C-t> :NERDTreeToggle<CR>

" Tabs 
let g:airline#extensions#tabline#enabled=1
let g:airline#extensions#tabline#fnamemode=':t'
nmap <leader>1 :bp<CR>
nmap <leader>2 :bn<CR>
"nmap <C-w> :bd<CR>



" use gh, gj, etc. for mapping
nnoremap gh <C-W><C-H>
nnoremap gj <C-W><C-J>
nnoremap gk <C-W><C-K>
nnoremap gl <C-W><C-L>


" for fuzzy fiel finder
nnoremap <C-p> :Files<Cr>
let g:fzf_preview_window = ['right:50%', 'ctrl-/']

" Py docstring configuration
let g:pydocstring_doq_path = '/usr/local/bin/doq'
let g:pydocstring_formatter = 'google'
nnoremap <silent> <C-c> :Pydocstring<CR>


" Isort settings
let g:vim_isort_map = '<c-i>'

let g:black_virtualenv = '/Users/bhuwanbhatt/.pyenv/versions/3.7.11/envs/neovim3/lib/python3.7/site-packages/black' 
let g:black_linelength = 79
" Black and isort settings
" This triggers all formatting before coc linter is triggered
aug python
    au!
    autocmd BufWritePre *.py Isort
    autocmd BufWritePre *.py Black
aug END
"" black settings
"nnoremap <buffer><silent> <c-q> <cmd>call Black()<cr>
"inoremap <buffer><silent> <c-q> <cmd>call Black()<cr>

"let g:black#settings = {
    "\ 'line_length': 79
"\}

"For adding coc config
source $HOME/.config/nvim/plug-config/coc.vim
