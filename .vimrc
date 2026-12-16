" vim-plug now sets these
" filetype plugin indent on
" syntax on

set laststatus=2        " Always display the status line
set noshowmode          " Hide default -- INSERT -- text since the plugin shows it

call plug#begin('~/.vim/plugged')

" Choose ONE of the following status line plugins:
Plug 'itchyny/lightline.vim'            " Lightweight, fast, customizable
" Plug 'vim-airline/vim-airline'        " Feature-rich with automatic plugin integrations
" Plug 'vim-airline/vim-airline-themes' " Optional themes for vim-airline

" colorschemes
Plug 'romainl/Apprentice'
Plug 'matveyt/vim-modest'
Plug 'semibran/vim-colors-synthetic'
Plug 'koirand/tokyo-metro.vim'
Plug 'sfi0zy/atlantic-dark.vim'
Plug 'harlanw/vim-kxxe256'
Plug 'vim-scripts/Relaxed-Green'
" Plug 'flazz/vim-colorschemes'
" Plug 'felixhummel/setcolors.vim'
Plug 'drewtempelmeyer/palenight.vim'
Plug 'dracula/vim', {'name':'dracula'}
Plug 'ayu-theme/ayu-vim'
Plug 'vim-scripts/summerfruit256.vim'


call plug#end()

set ruler
set number
set relativenumber
set laststatus=2
set tabstop=2
set softtabstop=2
set shiftwidth=2
set expandtab
set hidden
set hlsearch
set incsearch
set ignorecase
" set nowrapscan
" set autochdir
set sessionoptions=blank,buffers,curdir,folds,tabpages,winsize
" Key Options Explained
" blank: Saves empty windows and keeps your window layout intact, even if a window has no file loaded.
" buffers: Saves all files currently hidden in the background, not just the ones visible on your screen.
" curdir: Remembers your current working directory so relative file paths still work when you restore.
" folds: Manually created folds and your open/closed fold statuses are completely preserved.
" tabpages: Saves all open tabs and their respective window layouts, rather than just the active tab.
" winsize: Preserves the exact height and width of all your splits and windows.
" What is Left Out? By omitting options like options and globals, you prevent Vim from saving local settings
" (like line numbers or search highlights) into the session file. This ensures that your standard configuration
" from your ~/.vimrc always takes precedence when you start a new session.

:map Y y$

" For italics
let &t_ZH="\e[3m"
let &t_ZR="\e[23m"

"let g:airline_symbols_ascii = 1
"let g:airline#extensions#whitespace#enabled = 0
"let g:airline_powerline_fonts = 1

set background=dark
colorscheme relaxedgreen
"colorscheme gotham256
"colorscheme tokyo-metro
"colorscheme pop-punk
"colorscheme sorbet  
"colorscheme wildcharm
"colorscheme bluegreen
"colorscheme thegoodluck
"colorscheme mac_classic
"colorscheme one

if !exists('g:airline_symbols')
  let g:airline_symbols = {}
endif
"
"" unicode symbols
"let g:airline_left_sep = '»'
""let g:airline_left_sep = '▶'
"let g:airline_right_sep = '«'
""let g:airline_right_sep = '◀'
"let g:airline_symbols.crypt = '🔒'
"let g:airline_symbols.linenr = '☰'
""let g:airline_symbols.linenr = '␊'
""let g:airline_symbols.linenr = '␤'
""let g:airline_symbols.linenr = '¶'
""let g:airline_symbols.maxlinenr = ''
"let g:airline_symbols.maxlinenr = '㏑'
""let g:airline_symbols.branch = '⎇'
"let g:airline_symbols.paste = 'ρ'
"let g:airline_symbols.paste = 'Þ'
"let g:airline_symbols.paste = '∥'
"let g:airline_symbols.spell = 'Ꞩ'
"let g:airline_symbols.notexists = 'Ɇ'
"let g:airline_symbols.whitespace = 'Ξ'
"

" powerline symbols
"let g:airline_left_sep = ''
"let g:airline_left_alt_sep = ''
"let g:airline_right_sep = ''
"let g:airline_right_alt_sep = ''
"let g:airline_symbols.branch = ''
"let g:airline_symbols.readonly = ''
"let g:airline_symbols.linenr = ' :'
"let g:airline_symbols.maxlinenr = '☰ '
"let g:airline_symbols.dirty='⚡'

" " ============================================================================
" " Custom Status Line (Zero Plugins)
" " ============================================================================
" set laststatus=2
" set noshowmode
" 
" " 1. Highlight Groups
" highlight ModeNormal   ctermbg=33  ctermfg=255 guibg=#0087d7 guifg=#ffffff cterm=bold gui=bold
" highlight ModeInsert   ctermbg=34  ctermfg=255 guibg=#008700 guifg=#ffffff cterm=bold gui=bold
" highlight ModeVisual   ctermbg=166 ctermfg=255 guibg=#d75f00 guifg=#ffffff cterm=bold gui=bold
" highlight ModeReplace  ctermbg=160 ctermfg=255 guibg=#d70000 guifg=#ffffff cterm=bold gui=bold
" highlight ModeOther    ctermbg=240 ctermfg=255 guibg=#585858 guifg=#ffffff cterm=bold gui=bold
" 
" highlight GitBranch    ctermbg=238 ctermfg=114 guibg=#444444 guifg=#87d787
" highlight StatusBody   ctermbg=236 ctermfg=250 guibg=#303030 guifg=#bcbcbc
" highlight StatusRight  ctermbg=240 ctermfg=255 guibg=#585858 guifg=#ffffff
" highlight StatusInact  ctermbg=234 ctermfg=244 guibg=#1c1c1c guifg=#808080
" 
" " 2. Mode Mapping & Dynamic Color Switcher
" let s:mode_map = {
"       \ 'n'       : 'NORMAL',
"       \ 'no'      : 'OP-PENDING',
"       \ 'nov'     : 'OP-PENDING',
"       \ 'noV'     : 'OP-PENDING',
"       \ "no\<C-v>": 'OP-PENDING',
"       \ 'niI'     : 'NORMAL',
"       \ 'niR'     : 'NORMAL',
"       \ 'niV'     : 'NORMAL',
"       \ 'nt'      : 'NORMAL',
"       \ 'v'       : 'VISUAL',
"       \ 'vs'      : 'VISUAL',
"       \ 'V'       : 'V-LINE',
"       \ 'Vs'      : 'V-LINE',
"       \ "\<C-v>"  : 'V-BLOCK',
"       \ "\<C-v>s" : 'V-BLOCK',
"       \ 's'       : 'SELECT',
"       \ 'S'       : 'S-LINE',
"       \ "\<C-s>"  : 'S-BLOCK',
"       \ 'i'       : 'INSERT',
"       \ 'ic'      : 'INSERT',
"       \ 'ix'      : 'INSERT',
"       \ 'R'       : 'REPLACE',
"       \ 'Rc'      : 'REPLACE',
"       \ 'Rx'      : 'REPLACE',
"       \ 'Rv'      : 'V-REPLACE',
"       \ 'Rvc'     : 'V-REPLACE',
"       \ 'Rvx'     : 'V-REPLACE',
"       \ 'c'       : 'COMMAND',
"       \ 'cv'      : 'EX',
"       \ 'ce'      : 'EX',
"       \ 'r'       : 'PROMPT',
"       \ 'rm'      : 'MORE',
"       \ 'r?'      : 'CONFIRM',
"       \ '!'       : 'SHELL',
"       \ 't'       : 'TERMINAL',
"       \ }
" 
" function! StatuslineModeLabel()
"   return get(s:mode_map, mode(), 'OTHER')
" endfunction
" 
" function! StatuslineModeHighlight()
"   let l:m = mode()
"   if l:m ==# 'n' || l:m ==# 'nt'
"     return '%#ModeNormal#'
"   elseif l:m ==# 'i' || l:m ==# 't'
"     return '%#ModeInsert#'
"   elseif l:m =~# "^[vV\<C-v>sS\<C-s>]"
"     return '%#ModeVisual#'
"   elseif l:m ==# 'R' || l:m ==# 'Rv'
"     return '%#ModeReplace#'
"   else
"     return '%#ModeOther#'
"   endif
" endfunction
" 
" " 3. Cached Live Git Branch Detection
" function! StatuslineGitBranch()
"   if exists('b:git_branch')
"     return empty(b:git_branch) ? '' : ' ' . b:git_branch . ' '
"   endif
" 
"   let l:dir = expand('%:p:h')
"   if empty(l:dir) || !isdirectory(l:dir)
"     let b:git_branch = ''
"     return ''
"   endif
" 
"   let l:cmd = 'git -C ' . shellescape(l:dir) . ' symbolic-ref --short HEAD 2>/dev/null || ' .
"         \ 'git -C ' . shellescape(l:dir) . ' rev-parse --short HEAD 2>/dev/null'
"   let l:branch = trim(system(l:cmd))
" 
"   let b:git_branch = v:shell_error == 0 ? l:branch : ''
"   return empty(b:git_branch) ? '' : ' ' . b:git_branch . ' '
" endfunction
" 
" function! s:RefreshGitBranch()
"   if exists('b:git_branch')
"     unlet b:git_branch
"   endif
"   call StatuslineGitBranch()
"   redrawstatus
" endfunction
" 
" " 4. Active vs. Inactive Window Layouts
" function! StatuslineActive()
"   return '%{StatuslineModeHighlight()} %{StatuslineModeLabel()} '
"         \ . '%#GitBranch#%{StatuslineGitBranch()}'
"         \ . '%#StatusBody# %f %m%r%h%w'
"         \ . '%='
"         \ . '%y [%{&fileencoding?&fileencoding:&encoding}] [%{&fileformat}] '
"         \ . '%#StatusRight# %l:%c %p%% '
" endfunction
" 
" function! StatuslineInactive()
"   return '%#StatusInact# %f %m%r%h%w%=%y %l:%c %p%% '
" endfunction
" 
" " 5. Autocommands (Preserve Colors Across Colorscheme Changes + Window Focus)
" augroup CustomStatusline
"   autocmd!
"   autocmd BufEnter,BufWritePost,DirChanged * call s:RefreshGitBranch()
"   autocmd WinEnter,BufEnter * setlocal statusline=%!StatuslineActive()
"   autocmd WinLeave * setlocal statusline=%!StatuslineInactive()
" augroup END
" 
" set statusline=%!StatuslineActive()

" highlight columns > 80
" let &colorcolumn=join(range(81,999),",")
"
" set colorcolumn=80
highlight OverLength ctermbg=red ctermfg=white guibg=red guifg=white
" guibg=#592929
match OverLength /\%80v.\+/

let mapleader = " "

" type <Space>l to toggle line numbers on/off
nnoremap <Leader>l :set number!  relativenumber!<CR>

" type space-l to highlight current line
" type :match to unhighlight
" May have to use escape sequence for meta/option key
" In iterm, set option key to: +Esc in Settings->Profiles->Keys
" execute "set <M-l>=\el"
nnoremap <silent> <Leader>h ml:execute 'match Search /\%'.line('.').'l/'<CR>
" nnoremap <M-l> ml:execute 'match Search /\%'.line('.').'l/'<CR>

" Whenever entering insert mode the following will save the
" current working directory (cwd) and then set autochdir so the
" new cwd will be the file in the open buffer. When exiting
" insert mode, autochdir is turned off and the previous cwd restored.
" https://superuser.com/questions/604122/vim-file-name-completion-relative-to-current-file
" :autocmd InsertEnter * let save_cwd = getcwd() | set autochdir
" :autocmd InsertLeave * set noautochdir | execute 'cd' fnameescape(save_cwd)

" remap the jump window commands to avoid ctrl-w
" https://superuser.com/questions/280500/how-does-one-switch-between-windows-on-vim
" or vim.fandom.wiki Tip 173
nnoremap <C-H> <C-W>h
nnoremap <C-J> <C-W>j
nnoremap <C-K> <C-W>k
nnoremap <C-L> <C-W>l

" The following should fix syntax highlighting
" problems with long files
" https://vim.fandom.com/wiki/Fix_syntax_highlighting
" syntax sync minlines=1000
autocmd BufEnter * :syntax sync fromstart

" Insert a blank line below cursor, o, or above cursor, O,
" without staying in insert mode
" https://stackoverflow.com/questions/16134457/insert-a-newline-without-entering-in-insert-mode-vim
nmap oo o<Esc>k
nmap OO O<Esc>j

" Comment a single line globally
nnoremap _c I<!-- <Esc>A --><Esc>

iabbrev <expr> spinR ""
    \ . "#' ---\n"
    \ . "#' title: \n"
    \ . "#' author: \"Ryan Putney\"\n"
    \ . "#' date: \"`r Sys.Date()`\"\n"
    \ . "#' output:\n"
    \ . "#'   html_document:\n"
    \ . "#'     toc: true\n"
    \ . "#'     toc_float: true\n"
    \ . "#'     code_folding: hide\n"
    \ . "#' theme: cosmo\n"
    \ . "#' ---\n"

imap <C-H> spinR<C-]>

iabbrev <expr> headR "\<C-O>:set paste\<CR>"
    \ . "---\n"
    \ . "title: \n"
    \ . "author: \"Ryan Putney\"\n"
    \ . "date: \"`r Sys.Date()`\"\n"
    \ . "output:\n"
    \ . "  html_document:\n"
    \ . "    toc: true\n"
    \ . "    toc_float: true\n"
    \ . "    code_folding: hide\n"
    \ . "theme: cosmo\n"
    \ . "---\n"
    \ . "\<C-O>:set nopaste\<CR>"

imap <C-Y> headR<C-]>

