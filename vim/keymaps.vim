" keymaps.vim  —  your own key shortcuts
"
" Quick guide to the commands used below:
"   nnoremap  = map a key in Normal mode
"   inoremap  = map a key in Insert mode
"   vnoremap  = map a key in Visual mode
" The "nore" part means "don't chain into other mappings" (always use it).
" <CR> means Enter, so the command runs straight away.

" Leader Key = <Space>
let mapleader = ' '
nnoremap <Space> <Nop>

" --- Getting out of insert mode ----------------------------------------
inoremap jk <Esc>

" --- Switching between open files (buffers) ----------------------------
nnoremap <leader>b :ls<CR>:buffer<Space>
nnoremap <leader>n :bnext<CR>
nnoremap <leader>p :bprevious<CR>
nnoremap <leader>x :bdelete<CR>

" --- Moving between split windows --------------------------------------
" Ctrl + h/j/k/l jumps to the window left/down/up/right.
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" --- Small conveniences -------------------------------------------------
nnoremap <leader>h :nohlsearch<CR>
vnoremap < <gv
vnoremap > >gv
nnoremap <leader>r :source $MYVIMRC<CR>:echo "config reloaded"<CR>
