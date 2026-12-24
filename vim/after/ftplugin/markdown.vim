" Hide the markers around formatted text (**bold**, *italic*, ~~strike~~).
"   conceallevel=2   markers are hidden completely
"   concealcursor=   the cursor line shows the raw markers while you edit it
setlocal conceallevel=2
setlocal concealcursor=

" Undo these settings if the buffer later changes to another filetype.
let b:undo_ftplugin = get(b:, 'undo_ftplugin', '') . '|setlocal conceallevel< concealcursor<'
