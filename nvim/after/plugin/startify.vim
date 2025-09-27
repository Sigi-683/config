" ----------------------------
" Startify custom colors & style
" ----------------------------
autocmd ColorScheme * call s:configure_startify()

function! s:configure_startify()
    " Header (titre avec ASCII art)
    hi StartifyHeader guifg=#F5E0DC guibg=NONE gui=bold
    " Sections (Recent, Bookmarks, Sessions)
    hi StartifySection guifg=#E0DEF4 guibg=NONE gui=bold
    " Séparateurs / brackets
    hi StartifyBracket guifg=#B4BEFE guibg=NONE
    " Fichiers
    hi StartifyFile guifg=#F6C177 guibg=NONE
    " Footer / message
    hi StartifyFooter guifg=#94E2D5 guibg=NONE gui=italic
    " Ligne sélectionnée
    hi StartifySelect guifg=#E0DEF4 guibg=#292C3A gui=bold
endfunction

" ----------------------------
" ASCII art header
" ----------------------------
let g:startify_custom_header = [
      \ '   ____  _             _         ',
      \ '  |  _ \| |_   _  __ _| | ___    ',
      \ '  | |_) | | | | |/ _` | |/ _ \   ',
      \ '  |  __/| | |_| | (_| | |  __/   ',
      \ '  |_|   |_|\__,_|\__, |_|\___|   ',
      \ '                  |___/           ',
      \ ]

" ----------------------------
" Options supplémentaires
" ----------------------------
let g:startify_files_number = 10     " nombre de fichiers récents
let g:startify_bookmarks = [
      \ {'i': '~/.config/nvim/init.vim'},
      \ {'d': '~/Documents'},
      \ {'p': '~/Projects'},
      \ ]
let g:startify_change_to_vcs_root = 1

" ----------------------------
" Ajouter icônes pour les fichiers
" ----------------------------
let g:startify_enable_special = 1
let g:startify_fortune_use_unicode = 1

" Optionnel : custom footer
let g:startify_custom_footer = ['💖 Happy coding with Rose Pine Moon! 💖']
