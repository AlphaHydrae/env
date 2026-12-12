" Vundle
set nocompatible
filetype off
set rtp+=~/.vim/bundle/Vundle.vim
call vundle#begin()

Plugin 'VundleVim/Vundle.vim'
Plugin 'ctrlpvim/ctrlp.vim'
Plugin 'ervandew/supertab'
Plugin 'flazz/vim-colorschemes'
Plugin 'godlygeek/tabular'
Plugin 'leafgarland/typescript-vim'
Plugin 'majutsushi/tagbar'
Plugin 'scrooloose/nerdtree'       " Tree explorer
Plugin 'tpope/vim-fugitive'        " Git wrapper
Plugin 'tpope/vim-markdown'
Plugin 'Quramy/tsuquyomi'          " TypeScript plugin
Plugin 'Shougo/vimproc.vim'        " Interactive command execution
Plugin 'alvan/vim-closetag'        " Close XHTML tags
Plugin 'jiangmiao/auto-pairs'      " Close brackets, quotes, etc
Plugin 'tpope/vim-surround'        " Surround text with brackets, quotes, etc
Plugin 'pangloss/vim-javascript'   " JavaScript syntax
Plugin 'mxw/vim-jsx'               " JSX syntax (depends on pangloss/vim-javascript)
Plugin 'ianks/vim-tsx'             " TSX syntax
Plugin 'b4b4r07/vim-hcl'           " HashiCorp HCL syntax
Plugin 'asciidoc/vim-asciidoc'     " AsciiDoc syntax
Plugin 'fatih/vim-go'              " Golang development
Plugin 'w0rp/ale'                  " Asynchronous Lint Engine
Plugin 'vim-airline/vim-airline'   " Status line
Plugin 'vim-airline/vim-airline-themes' " Airline themes
Plugin 'cakebaker/scss-syntax.vim' " Sass/SCSS syntax
Plugin 'elixir-editors/vim-elixir' " Elixir syntax
Plugin 'bkad/CamelCaseMotion'      " Camel-case motion

" Vundle Help
" :PluginList       - lists configured plugins
" :PluginInstall    - installs plugins; append `!` to update or just :PluginUpdate
" :PluginSearch foo - searches for foo; append `!` to refresh local cache
" :PluginClean      - confirms removal of unused plugins; append `!` to auto-approve removal

call vundle#end()

" What is shared with a minimal Vim, from this repository (~/.vimrc is a link to
" this file). First: what follows uses its <leader>.
execute 'source' fnameescape(fnamemodify(resolve(expand('<sfile>:p')), ':h') . '/vim/common.vim')

" highlight JSX in JS files
let g:jsx_ext_required=0

" Command-T
com CTF CommandTFlush
let g:CommandTMaxHeight=10

" Tabular
com MT Tab /|
com ASC Tab /:
com AEQ Tab /=

" Tagbar
let g:tagbar_usearrows = 1
nnoremap <leader>b :TagbarToggle<CR>

" Tsuquyomi (TypeScript)
let g:tsuquyomi_completion_detail = 1
let g:tsuquyomi_shortest_import_path = 1
let g:tsuquyomi_single_quote_import = 1
let g:tsuquyomi_use_vimproc = 1
let g:tsuquyomi_disable_quickfix = 1
au BufNewFile,BufRead *.ts,*.tsx nnoremap <leader>d :TsuDefinition<cr>
au BufNewFile,BufRead *.ts,*.tsx nnoremap <leader>D :TsuTypeDefinition<cr>
au BufNewFile,BufRead *.ts,*.tsx nnoremap <leader>i :TsuImport<cr>
au BufNewFile,BufRead *.ts,*.tsx nnoremap <leader>r :TsuReferences<cr>

" ALE (Asynchronous Lint Engine)
let g:ale_completion_enabled = 1
let g:ale_completion_delay = 500
let g:ale_sign_error = 'E!'
let g:ale_sign_warning = 'W!'
let g:ale_lint_delay = 500

" ALE configuration for Vue
" let g:ale_linter_aliases = {'vue': 'typescript'}
" let g:ale_linters = {'vue': ['eslint', 'tsserver']}

" ALE no auto-fixing
let g:ale_fixers = []
let g:ale_fix_on_save = 0

" ALE shortcuts
nnoremap <leader>e :ALENext<cr>

" Always display the warning/error gutter in TypeScript files
au BufNewFile,BufRead *.ts,*.tsx let g:ale_sign_column_always = 1

" Set the gutter's background to black
hi SignColumn ctermbg=black

" Airline
let g:airline_theme='distinguished'
let g:airline#extensions#ale#enabled = 1
