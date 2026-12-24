" settings.vim  —  how Vim looks and behaves
" Only options live here: no key mappings, no plugins.

syntax on
filetype plugin indent on


" Work out colouring from the top of the file, not from part-way down.
" Otherwise lines after one ending in \ (like `exec swayidle -w \` in
" the sway config) can flash red as errors while scrolling.
augroup syntax_fromstart
  autocmd!
  autocmd Syntax * syntax sync fromstart
augroup END
set encoding=utf-8
set hidden                      " switch files without saving first
set backspace=indent,eol,start  " backspace works like you'd expect
set history=1000                " remember more : commands

" --- Colours ------------------------------------------------------------
" racehud lives in colors/racehud.vim. Not on the Linux console (TERM=linux),
" which can't show true colour or wavy underlines.
if has('termguicolors') && $TERM !=# 'linux'
  set termguicolors
  " Alacritty fixes: Vim reads the wrong undercurl code from terminfo, and
  " drops the underline colour after asking the terminal what it is.
  let &t_Cs = "\e[4:3m"
  let &t_Ce = "\e[4:0m"
  augroup racehud_term
    autocmd!
    autocmd TermResponse * let &t_8u = "\e[58:2::%lu:%lu:%lum"
  augroup END
endif
colorscheme racehud

" --- What you see -------------------------------------------------------
set number relativenumber       " line numbers, relative to the cursor
set cursorline                  " highlight the line you're on
set scrolloff=5                 " keep 5 lines visible above/below cursor
set laststatus=2                " always show the status bar
set showcmd                     " show keys as you type them (e.g. d2w)
set wildmenu                    " menu when tab-completing : commands
set wildmode=longest:full,full
set linebreak                   " wrap long lines at words, not mid-word

" --- Searching ----------------------------------------------------------
set incsearch                   " jump to matches while typing
set hlsearch                    " highlight all matches
set ignorecase smartcase        " case-insensitive, unless you type a capital

" --- Indenting ----------------------------------------------------------
set expandtab                   " Tab key inserts spaces
set shiftwidth=4 tabstop=4 softtabstop=4
set autoindent                  " new line keeps the indent of the last

" --- Splits -------------------------------------------------------------
set splitright splitbelow       " new splits open right / below

" --- Clipboard ----------------------------------------------------------
" Yank and paste use the system clipboard (only if this Vim supports it,
" so this line is harmless on servers without clipboard support).
if has('clipboard')
  set clipboard=unnamedplus
endif

" --- Swap, backup and undo files ---------------------------------------
" Keep Vim's helper files in one folder, so they don't litter /etc or
" wherever you're editing. Undo history is saved too, so you can undo
" changes even after closing and reopening a file.
let s:state = expand('~/.local/state/vim')
for s:d in ['swap', 'backup', 'undo']
  if !isdirectory(s:state . '/' . s:d)
    call mkdir(s:state . '/' . s:d, 'p', 0700)
  endif
endfor
let &directory = s:state . '/swap//'
let &backupdir = s:state . '/backup//'
let &undodir   = s:state . '/undo//'
set undofile
set autoread                    " reload a file if it changed on disk

" Become a server, so programs such as Claude Code can tell this Vim
" to re-check its files. The name includes the process ID so every Vim
" gets its own. The empty() check skips this when Space r reloads the config.
if has('clientserver') && empty(v:servername)
  try
    call remote_startserver('VIM-' . getpid())
  catch
  endtry
endif
