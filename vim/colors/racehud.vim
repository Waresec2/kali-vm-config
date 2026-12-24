" racehud.vim  —  colour scheme drawn from the wallpaper (race car in fog)
" Same palette as Alacritty, the Starship prompt and LS_COLORS.
" The editor background is left unset, so Alacritty keeps it see-through.

hi clear
if exists('syntax_on')
  syntax reset
endif
set background=dark
let g:colors_name = 'racehud'

" --- Palette ---------------------------------------------------------
" name: [gui hex, terminal colour 0-15]  (the 0-15 values are only used
" if true colour is off, e.g. on the Linux console)
let s:p = {}
let s:p.fg      = ['#ede4dd', 15]   " text (the car paint, desaturated)
let s:p.fog     = ['#cccfc6',  7]   " secondary text (sky mist)
let s:p.mist    = ['#929889',  8]   " comments, line numbers
let s:p.dim     = ['#73766e',  8]   " non-text: ~ lines, whitespace, split lines
let s:p.coral   = ['#f4a297',  1]   " keywords, errors (car livery)
let s:p.peach   = ['#edbaa7',  9]   " current line number, titles
let s:p.orange  = ['#eba57b', 11]   " special chars, current match (lane line)
let s:p.olive   = ['#eace8c',  3]   " types, directories (grass)
let s:p.green   = ['#acd19a',  2]   " strings, added
let s:p.blue    = ['#91bff0',  4]   " functions, variables, changed
let s:p.rose    = ['#e3a8d5',  5]   " numbers, constants
let s:p.cyan    = ['#8dd2d7',  6]   " imports, preprocessor
let s:p.ink     = ['#181818',  0]   " dark text on coloured blocks
let s:p.line    = ['#2d2f29',  0]   " surface: cursor line, folds
let s:p.float   = ['#343630',  0]   " surface: popup menu, tabline
let s:p.select  = ['#404538',  0]   " surface: visual selection, status bar
let s:p.addbg   = ['#2b3a29',  0]   " diff: added line
let s:p.chgbg   = ['#27323f',  0]   " diff: changed line
let s:p.chgtext = ['#33465c',  0]   " diff: changed text
let s:p.delbg   = ['#3d2a27',  0]   " diff: deleted line

" markdown emphasis: the text colour blended halfway to olive / rose
let s:p.boldtint = ['#ecd9b4',  3]
let s:p.italtint = ['#e8c6d9',  5]

" s:hi(group, fg, bg [, attributes [, underline colour]])   "NONE" = unset
function! s:hi(group, fg, bg, ...) abort
  let l:attr = get(a:, 1, 'NONE')
  let l:sp   = get(a:, 2, 'NONE')
  let l:cmd  = 'hi ' . a:group . ' gui=' . l:attr . ' cterm=' . l:attr
  for [l:key, l:name] in [['fg', a:fg], ['bg', a:bg]]
    let l:cmd .= printf(' gui%s=%s cterm%s=%s', l:key,
          \ l:name ==# 'NONE' ? 'NONE' : s:p[l:name][0], l:key,
          \ l:name ==# 'NONE' ? 'NONE' : s:p[l:name][1])
  endfor
  let l:cmd .= ' guisp=' . (l:sp ==# 'NONE' ? 'NONE' : s:p[l:sp][0])
  if l:sp !=# 'NONE'
    let l:cmd .= ' ctermul=' . s:p[l:sp][1]
  endif
  execute l:cmd
endfunction

" --- Editor --------------------------------------------------------------
call s:hi('Normal',       'fg', 'NONE')
call s:hi('LineNr',       'mist', 'NONE')
call s:hi('CursorLineNr', 'peach', 'line', 'bold')
call s:hi('CursorLine',   'NONE', 'line')
call s:hi('CursorColumn', 'NONE', 'line')
call s:hi('ColorColumn',  'NONE', 'line')
call s:hi('SignColumn',   'mist', 'NONE')
call s:hi('FoldColumn',   'mist', 'NONE')
call s:hi('Folded',       'fog', 'line', 'italic')
call s:hi('NonText',      'dim', 'NONE')
call s:hi('SpecialKey',   'dim', 'NONE')
call s:hi('Conceal',      'mist', 'NONE')
call s:hi('VertSplit',    'dim', 'NONE')
call s:hi('Visual',       'NONE', 'select')
call s:hi('VisualNOS',    'NONE', 'select')
call s:hi('MatchParen',   'orange', 'NONE', 'bold,underline', 'orange')
call s:hi('Cursor',       'ink', 'peach')
call s:hi('lCursor',      'ink', 'peach')
call s:hi('Directory',    'olive', 'NONE', 'bold')
call s:hi('Title',        'peach', 'NONE', 'bold')

" --- Search --------------------------------------------------------------
call s:hi('Search',    'ink', 'olive')
call s:hi('IncSearch', 'ink', 'orange', 'bold')
call s:hi('CurSearch', 'ink', 'orange', 'bold')

" --- Messages ------------------------------------------------------------
call s:hi('ErrorMsg',   'coral', 'NONE', 'bold')
call s:hi('WarningMsg', 'orange', 'NONE', 'bold')
call s:hi('ModeMsg',    'fog', 'NONE', 'bold')
call s:hi('MoreMsg',    'green', 'NONE', 'bold')
call s:hi('Question',   'green', 'NONE', 'bold')

" --- Popup menu & command-line completion --------------------------------
call s:hi('Pmenu',         'fog', 'float')
call s:hi('PmenuSel',      'ink', 'peach', 'bold')
call s:hi('PmenuMatch',    'olive', 'float', 'bold')
call s:hi('PmenuMatchSel', 'ink', 'peach', 'bold,underline', 'ink')
call s:hi('PmenuKind',     'olive', 'float')
call s:hi('PmenuExtra',    'fog', 'float')
call s:hi('PmenuSbar',     'NONE', 'float')
call s:hi('PmenuThumb',    'NONE', 'mist')
call s:hi('PmenuShadow',   'NONE', 'ink')
call s:hi('WildMenu',      'ink', 'peach', 'bold')

" --- Status & tab line (lightline draws over these while it runs) --------
call s:hi('StatusLine',       'fg', 'select', 'bold')
call s:hi('StatusLineNC',     'mist', 'line')
call s:hi('StatusLineTerm',   'fg', 'select', 'bold')
call s:hi('StatusLineTermNC', 'mist', 'line')
call s:hi('TabLine',          'fog', 'float')
call s:hi('TabLineFill',      'NONE', 'float')
call s:hi('TabLineSel',       'ink', 'peach', 'bold')
call s:hi('ToolbarLine',      'NONE', 'float')
call s:hi('ToolbarButton',    'ink', 'fog', 'bold')

" --- Diffs (:diffsplit, vimdiff) -----------------------------------------
call s:hi('DiffAdd',    'NONE', 'addbg')
call s:hi('DiffChange', 'NONE', 'chgbg')
call s:hi('DiffText',   'NONE', 'chgtext', 'bold')
call s:hi('DiffDelete', 'coral', 'delbg')
call s:hi('Added',      'green', 'NONE')
call s:hi('Changed',    'blue', 'NONE')
call s:hi('Removed',    'coral', 'NONE')

" --- Spelling: wavy underline, text keeps its own colour -----------------
call s:hi('SpellBad',   'NONE', 'NONE', 'undercurl', 'coral')
call s:hi('SpellCap',   'NONE', 'NONE', 'undercurl', 'blue')
call s:hi('SpellLocal', 'NONE', 'NONE', 'undercurl', 'cyan')
call s:hi('SpellRare',  'NONE', 'NONE', 'undercurl', 'rose')

" --- Code ----------------------------------------------------------------
call s:hi('Comment',    'mist', 'NONE', 'italic')
call s:hi('Constant',   'rose', 'NONE')
call s:hi('String',     'green', 'NONE')
call s:hi('Identifier', 'blue', 'NONE')
call s:hi('Statement',  'coral', 'NONE')
call s:hi('Operator',   'fog', 'NONE')
call s:hi('PreProc',    'cyan', 'NONE')
call s:hi('Type',       'olive', 'NONE')
call s:hi('Special',    'orange', 'NONE')
call s:hi('Delimiter',  'fog', 'NONE')
call s:hi('Underlined', 'blue', 'NONE', 'underline', 'blue')
call s:hi('Ignore',     'dim', 'NONE')
call s:hi('Error',      'coral', 'NONE', 'bold,undercurl', 'coral')
call s:hi('Todo',       'ink', 'olive', 'bold')

hi! link Character String

" --- Markdown emphasis ---------------------------------------------------
" A soft tint on top of bold/italic so emphasis stands out in notes.
" Defined here, the markdown syntax file's own 'hi def link' lines skip them.
call s:hi('markdownBold',       'boldtint', 'NONE', 'bold')
call s:hi('markdownItalic',     'italtint', 'NONE', 'italic')
call s:hi('markdownBoldItalic', 'boldtint', 'NONE', 'bold,italic')

delfunction s:hi
unlet s:p
