" Open plain text files as markdown, so they get Obsidian-style formatting.
" Vim has already picked a filetype by now, so only plain text (or nothing)
" is switched: requirements.txt, CMakeLists.txt and help files keep theirs.
autocmd BufNewFile,BufRead *.txt,*.text
      \ if index(['', 'text'], &filetype) >= 0 |
      \   setlocal filetype=markdown |
      \ endif
