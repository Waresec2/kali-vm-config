" racehud lightline theme  —  each mode has its own colour, dark bold text on it
" NORMAL fog · INSERT green · VISUAL blue · REPLACE coral · COMMAND olive
" SELECT rose · TERMINAL cyan

let s:ink    = ['#181818', 0]
let s:fg     = ['#ede4dd', 15]
let s:fog    = ['#cccfc6', 7]
let s:mist   = ['#929889', 8]
let s:line   = ['#2d2f29', 0]
let s:select = ['#404538', 0]
let s:peach  = ['#edbaa7', 9]
let s:coral  = ['#f4a297', 1]
let s:orange = ['#eba57b', 11]
let s:green  = ['#acd19a', 2]
let s:blue   = ['#91bff0', 4]
let s:olive  = ['#eace8c', 3]
let s:rose   = ['#e3a8d5', 5]
let s:cyan   = ['#8dd2d7', 6]

let s:p = {}
let s:p.normal = {
      \ 'left':   [[s:ink, s:fog, 'bold'], [s:fg, s:select]],
      \ 'middle': [[s:fog, s:line]],
      \ 'right':  [[s:ink, s:fog, 'bold'], [s:fg, s:select]],
      \ 'error':   [[s:ink, s:coral, 'bold']],
      \ 'warning': [[s:ink, s:orange, 'bold']],
      \ }
let s:p.insert = {
      \ 'left':   [[s:ink, s:green, 'bold'], [s:fg, s:select]],
      \ 'middle': [[s:fog, s:line]],
      \ 'right':  [[s:ink, s:green, 'bold'], [s:fg, s:select]],
      \ }
let s:p.visual = {
      \ 'left':   [[s:ink, s:blue, 'bold'], [s:fg, s:select]],
      \ 'middle': [[s:fog, s:line]],
      \ 'right':  [[s:ink, s:blue, 'bold'], [s:fg, s:select]],
      \ }
let s:p.replace = {
      \ 'left':   [[s:ink, s:coral, 'bold'], [s:fg, s:select]],
      \ 'middle': [[s:fog, s:line]],
      \ 'right':  [[s:ink, s:coral, 'bold'], [s:fg, s:select]],
      \ }
let s:p.command = {
      \ 'left':   [[s:ink, s:olive, 'bold'], [s:fg, s:select]],
      \ 'middle': [[s:fog, s:line]],
      \ 'right':  [[s:ink, s:olive, 'bold'], [s:fg, s:select]],
      \ }
let s:p.select = {
      \ 'left':   [[s:ink, s:rose, 'bold'], [s:fg, s:select]],
      \ 'middle': [[s:fog, s:line]],
      \ 'right':  [[s:ink, s:rose, 'bold'], [s:fg, s:select]],
      \ }
let s:p.terminal = {
      \ 'left':   [[s:ink, s:cyan, 'bold'], [s:fg, s:select]],
      \ 'middle': [[s:fog, s:line]],
      \ 'right':  [[s:ink, s:cyan, 'bold'], [s:fg, s:select]],
      \ }
let s:p.inactive = {
      \ 'left':   [[s:mist, s:line], [s:mist, s:line]],
      \ 'middle': [[s:mist, s:line]],
      \ 'right':  [[s:mist, s:line], [s:mist, s:line]],
      \ }
let s:p.tabline = {
      \ 'left':   [[s:fog, s:line]],
      \ 'tabsel': [[s:ink, s:peach, 'bold']],
      \ 'middle': [[s:fog, s:line]],
      \ 'right':  [[s:ink, s:fog, 'bold']],
      \ }

let g:lightline#colorscheme#racehud#palette = lightline#colorscheme#flatten(s:p)
