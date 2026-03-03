call plug#begin()
" The default plugin directory will be as follows:
"   - Vim (Linux/macOS): '~/.vim/plugged'
" You can specify a custom plugin directory by passing it as the argument
"   - e.g. `call plug#begin('~/.vim/plugged')`
"   - Avoid using standard Vim directory names like 'plugin'

" Make sure you use single quotes

" Shorthand notation for GitHub; translates to https://github.com/junegunn/seoul256.vim.git
Plug 'junegunn/seoul256.vim'

" Any valid git URL is allowed
Plug 'https://github.com/junegunn/vim-easy-align.git'

" On-demand loading: loaded when the specified command is executed
Plug 'preservim/nerdtree', { 'on': 'NERDTreeToggle' }

" On-demand loading: loaded when a file with a specific file type is opened
Plug 'tpope/vim-fireplace', { 'for': 'clojure' }

" Unmanaged plugin (manually installed and updated)
Plug '~/my-prototype-plugin'

" MEUS PLUGINS

" colorschemes
Plug 'bluz71/vim-moonfly-colors', { 'as': 'moonfly' }
" não está funcionando
Plug 'projekt0n/github-nvim-theme'

" You Complete Me
Plug 'ycm-core/YouCompleteMe'

" Auto-Pairs
Plug 'jiangmiao/auto-pairs'

" Snippets para C/C++ (o supertab trabalho junto com o utilsnips)
Plug 'SirVer/ultisnips'
Plug 'honza/vim-snippets'
Plug 'ervandew/supertab'

" VIM AIRLINES
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'

" Terlang highlights
Plug 'terroo/ter-vim'

call plug#end()


set nu!
set nowrap
set mouse=a
set title
set cursorline
set encoding=utf-8
"set noexpandtab
set expandtab
set softtabstop=2
set shiftwidth=2
set tabstop=2
set syntax=on

" Define o estilo da linha do cursor para sublinhado
"highlight CursorLine ctermbg=NONE cterm=underline
"highlight CursorLine guibg=NONE gui=underline
"highlight CursorLine guibg=NONE cterm=underline

" TRANSPARENT COLORSCHEMES
"colorscheme default
"colorscheme murphy
"colorscheme elflord
"  colorscheme industry
colorscheme koehler
"colorscheme lunarpeche
"colorscheme pablo
"colorscheme zaibatsu
"colorscheme sobrio

"colorscheme moonfly

" WHITE COLORSCHEMES
"colorscheme delek
"colorscheme peachpuff
"colorscheme retrobox
"colorscheme shine
"colorscheme zellner

" ATALHOS
map q :quit<CR>
map <C-s> :write<CR>

" PARA AS CONFIGURAÇÕES EXTRAS DO YCM
let g:ycm_global_ycm_extra_conf = '~/.vim/.ycm_extra_conf.py'
set completeopt-=preview
let g:ycm_language_server =
  \ [{
  \   'name': 'ccls',
  \   'cmdline': [ 'ccls' ],
  \   'filetypes': [ 'c', 'cpp', 'cc', 'h', 'hpp' ],
  \   'project_root_files': [ '.ccls-root', 'compile_commands.json' ]
  \ }]

" PARA O ULTISNIPS
let g:ycm_key_list_select_completion = ['<C-n>', '<Down>']
let g:ycm_key_list_previous_completion = ['<C-p>', '<Up>']
let g:SuperTabDefaultCompletionType = '<C-n>'
let g:UltiSnipsExpandTrigger = "<tab>"
let g:UltiSnipsJumpForwardTrigger = "<tab>"
let g:UltiSnipsJumpBackwardTrigger = "<s-tab>"
