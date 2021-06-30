call plug#begin('~/.vim/plugged')

Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'

Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'

"Plug 'davidhalter/jedi-vim'
Plug 'preservim/nerdtree'
"Plug 'neoclide/coc.nvim', {'branch': 'release'}
"
"For python code completion and linting
Plug 'python-mode/python-mode', { 'for': 'python', 'branch': 'develop' }
call plug#end()

set rtp+=~/.vim/bundle/Vundle.vim
call vundle#begin()
    Plugin 'VundleVim/Vundle.vim'
"Plugin 'valloric/youcompleteme'
call vundle#end()


set backspace=indent,eol,start
set background=dark

syntax enable
" enable all Python syntax highlighting features
let python_highlight_all = 1
set relativenumber 
colorscheme codedark

set tabstop=4  " tabstop is the no. of space a tab counts for
set shiftwidth=4 " Use standard 4 character indentation
set softtabstop=4 " is the number of spaces a tab counts for when editing
set expandtab " tab counts as space, tab is equal to inserting 4 spaces
set autoindent " indent in smart way instead of returning to the left margin
set hls

set number " show line number
set showcmd " show command in bottom bar
set cursorline " highlight current line
filetype indent on " load filetype specific indent files
set showmatch " show matches of parenthesis, braces
set lazyredraw

" SEARCHING
set incsearch " search as character are entered
set hlsearch " highlight matches
" turn off search highlight
"nnoremap <leader><space> :nohlsearch<CR>
set ignorecase " do case insensitive searching
set smartcase " when a search phrase has upper case don't be case insensitive


"Open split windows to the right and bottom
set splitbelow
set splitright
"Set comma as the leader
let mapleader = ","
" MOVEMENT
nnoremap j gj
nnoremap k gk
vnoremap j gj
vnoremap k gk
" move to beginning/end of line
nnoremap B ^
nnoremap E $

" $/^ doesn't do anything
nnoremap $ <nop>
nnoremap ^ <nop>

" Remove stupid backup
set nobackup
set nowritebackup
set noswapfile


set shiftwidth=4 
set autoindent
set ruler

"split navigations
nnoremap <C-J> <C-W><C-J>
nnoremap <C-K> <C-W><C-K>
nnoremap <C-L> <C-W><C-L>
nnoremap <C-H> <C-W><C-H>

" Remap jh to escape key
inoremap jjk <Esc>
" For python coloring at line 80
set colorcolumn=80

" For adding fzf support to vim
"set rtp+=/usr/local/opt/fzf
set rtp+=~/.fzf

" Fonts for the airline theme
let g:airline_powerline_fonts = 1

let g:fzf_action = {
  \ 'ctrl-t': 'tab split',
  \ 'ctrl-x': 'split',
  \ 'ctrl-v': 'vsplit' }


" For fzf access
nnoremap <silent> <C-f> :Files<CR>

" switches nerd tree open close
nnoremap <C-t> :NERDTreeToggle<CR>

" Start NERDTree and put the cursor back in the other window.
autocmd VimEnter * NERDTree | wincmd p

" Exit Vim if NERDTree is the only window left.
autocmd BufEnter * if tabpagenr('$') == 1 && winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() |
    \ quit | endif


" Pymode configurations
let g:pymode = 1
let g:pymode_virtualenv = 1
let g:pymode_rope = 1
let g:pymode_rope_show_doc_bind = 'K'
let g:pymode_rope_goto_definition_bind = '<leader>g'

" Code completion support using rope
set completeopt=menuone,noinsert
let g:pymode_rope_completion = 1
let g:pymode_rope_complete_on_dot = 1
let g:pymode_rope_lookup_project = 0
let g:pymode_rope_regenerate_on_write = 0

" Auto import sort
let g:pymode_rope_organize_imports_bind = '<leader>si'
