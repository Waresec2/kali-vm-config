" plugins.vim  —  plugins, and the settings/keys that belong to them
"
" vim-plug (the plugin manager) and every plugin listed below install
" themselves the first time Vim starts on a new machine. They're stored in
" ~/.local/share/vim, so this folder only ever holds your own files.
"
" Add a plugin:  add a Plug line, then restart Vim
" Update all:    :PlugUpdate

let s:data = expand('~/.local/share/vim')

" --- Get vim-plug -------------------------------------------------------
if !filereadable(s:data . '/autoload/plug.vim')
  silent execute '!curl -fsLo ' . s:data . '/autoload/plug.vim --create-dirs'
        \ 'https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
endif
if !filereadable(s:data . '/autoload/plug.vim')
  finish
endif
execute 'set runtimepath+=' . s:data

" --- Plugin list --------------------------------------------------------
call plug#begin(s:data . '/plugged')
Plug 'preservim/nerdtree'               " file tree sidebar
Plug 'itchyny/lightline.vim'
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
call plug#end()

" --- NERDTree -----------------------------------------------------------
" Remember where Vim was launched. The exists() check stops Space r
" (config reload) from overwriting it later.
if !exists('g:start_dir')
  let g:start_dir = getcwd()
endif

" Space e: open/close the tree, always rooted at the launch directory.
function! s:ToggleTreeAtStart() abort
  if g:NERDTree.IsOpen()
    NERDTreeClose
  elseif g:NERDTree.ExistsForTab()
        \ && getbufvar(t:NERDTreeBufName, 'NERDTree').root.path.str() ==# g:start_dir
    NERDTreeToggle
  else
    call g:NERDTreeCreator.CreateTabTree(g:start_dir)
  endif
endfunction

nnoremap <silent> <leader>e :call <SID>ToggleTreeAtStart()<CR>
nnoremap <leader>f :NERDTreeFind<CR>

let NERDTreeShowHidden = 1
let NERDTreeMinimalUI  = 1

" Vim waits up to 1s after a key if a longer shortcut starts with it.
" NERDTree has C + CD and F + FL, which made C and F slow. Moving the
" rarely used long ones onto g makes C and F instant.
let NERDTreeMapCWD             = 'gC'   " was CD: tree root = Vim's cwd
let NERDTreeMapToggleFileLines = 'gF'   " was FL: show line counts
" NERDTree uses Ctrl-j/k inside the tree, which would override the
" window-moving keys from keymaps.vim. Give them back.
let NERDTreeMapJumpNextSibling = 'gj'
let NERDTreeMapJumpPrevSibling = 'gk'

" --- Fuzzy file finder (fzf) --------------------------------------------
" Space o = files in your home folder,  Space s = files on the whole system
function! s:FindFiles(roots) abort
  " In the sidebar? Hop to the file window, so the pick doesn't replace the tree.
  if exists('b:NERDTree') && b:NERDTree.isTabTree()
    wincmd p
  endif
  call fzf#vim#files('', fzf#vim#with_preview({'options':
        \ ['--prompt', 'Find> ', '--walker=file,hidden',
        \  '--walker-skip=.git,node_modules,.cache,__pycache__,.venv,Trash',
        \  '--walker-root'] + a:roots}))
endfunction

" Top-level folders worth searching. /proc, /sys, /dev and /run aren't real
" files on disk, /tmp is throwaway, and links like /bin -> /usr/bin would
" list everything twice.
function! s:SystemRoots() abort
  return filter(glob('/*', 1, 1), 'isdirectory(v:val) && getftype(v:val) !=# "link"'
        \ . ' && index(["/proc", "/sys", "/dev", "/run", "/tmp"], v:val) < 0')
endfunction

nnoremap <silent> <leader>o :call <SID>FindFiles([$HOME])<CR>
nnoremap <silent> <leader>s :call <SID>FindFiles(<SID>SystemRoots())<CR>

" LightLine config
set laststatus=2
set noshowmode
let g:lightline = { 'colorscheme': 'racehud' }

" --- Automatic actions --------------------------------------------------
" (The augroup stops Space r from adding these again on every reload.)
augroup my_plugins
  autocmd!
  " On startup, install any plugin in the list that isn't installed yet.
  autocmd VimEnter * if !empty(filter(copy(g:plugs), '!isdirectory(v:val.dir)'))
        \ | PlugInstall --sync | source $MYVIMRC | endif
  " Close Vim when the file tree is the only window left.
  autocmd BufEnter * if winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree()
        \ | call feedkeys(":quit\<CR>:\<BS>") | endif
augroup END
