" The part of the Vim configuration that needs no plugin, or only these:
"
" - CamelCaseMotion
" - CtrlP
" - NERDTree
" - surround
"
" The .vimrc of this repository loads it, and adds more plugins. It also works on
" its own as ~/.vimrc, for a minimal Vim: the plugins are then Vim packages (see
" :help packages), and what needs a missing one does nothing until it is used.

set nocompatible

set encoding=utf-8

set number
set backspace=2
set autoindent

set noswapfile       " Disable .swp file creation.
set nobackup         " Don't make a backup before overwriting a file.
set nowritebackup    " And again.

set tabstop=2        " Global tab width.
set shiftwidth=2     " And again, related.
set expandtab        " Use spaces instead of tabs.

" ignores
set wildignore+=dist/**
set wildignore+=bower_components/**
set wildignore+=node_modules/**
set wildignore+=tmp/**
set wildignore+=vendor/**

" add the hyphen as a keyword character
set iskeyword+=-

" 256 colors
set t_Co=256

filetype plugin indent on

syntax on

" highlight alt-space
highlight BadSpaces term=standout ctermbg=yellow guibg=yellow
call matchadd('BadSpaces', ' ')

" hilight tabs and trailing spaces
set listchars=tab:→\ ,trail:•
set list

" highlight fenced code blocks in markdown
let g:markdown_fenced_languages = [
  \ 'css', 'less', 'sass', 'scss', 'stylus',
  \ 'html', 'slim',
  \ 'javascript', 'js=javascript',
  \ 'json',
  \ 'python',
  \ 'ruby', 'rb=ruby',
  \ 'typescript', 'ts=typescript'
\ ]

" leader
let mapleader = ","

" Camel-case motion
let g:camelcasemotion_key = '<leader>'

" NERD Tree
com TREE NERDTree
let NERDTreeShowHidden=1

" Pasting
com P set paste
com NP set nopaste

" Auto wrap current paragraph
nnoremap <leader>w {<S-v>}gq

" Auto-wrap git commit messages at 72 chars
autocmd Filetype gitcommit setlocal textwidth=72

" Open/Close with `Shift-T o` and `Shift-T c`.
nmap <S-T>o :NERDTree<Enter>
nmap <S-T>c :NERDTreeClose<Enter>

" delete key
imap  <Del>

" ctags
nnoremap t <C-]>
nnoremap <leader>T :CtrlPTag<cr>

" split navigation
nnoremap <leader>h <C-w>h
nnoremap <leader>l <C-w>l

" Syntax highlighting
nnoremap <leader>s :syntax sync fromstart<cr>

" auto-completion
autocmd FileType ruby,eruby set omnifunc=rubycomplete#Complete
au BufNewFile,BufRead *.adoc set filetype=asciidoc
au BufNewFile,BufRead *.ejs set filetype=javascript
au BufNewFile,BufRead *.hamlc set filetype=haml
au BufNewFile,BufRead *.god set filetype=ruby
au BufNewFile,BufRead *.md set filetype=markdown
au BufNewFile,BufRead *.god set filetype=ruby
au BufNewFile,BufRead *.god.j2 set filetype=ruby
au BufNewFile,BufRead *.raml set filetype=yaml
au BufNewFile,BufRead *.slm set filetype=slim
au BufNewFile,BufRead *.yml.j2 set filetype=yaml
au BufNewFile,BufRead {config.ru,Capfile,Gemfile,Guardfile,Puppetfile,Rakefile,Thorfile,Vagrantfile} set ft=ruby
au BufNewFile,BufRead {.nycrc} set filetype=json
set completeopt=longest,menuone

" mouse scrolling with mouseterm
if has("mouse")
  set mouse=a
endif

" asciidoc list formatting
autocmd BufRead,BufNewFile *.adoc,*.asciidoc
        \ setlocal autoindent expandtab tabstop=8 softtabstop=2 shiftwidth=2 filetype=asciidoc
        \ textwidth=80 wrap formatoptions=tcqn
        \ formatlistpat=^\\s*\\d\\+\\.\\s\\+\\\\|^\\s*<\\d\\+>\\s\\+\\\\|^\\s*[a-zA-Z.]\\.\\s\\+\\\\|^\\s*[ivxIVX]\\+\\.\\s\\+
        \ comments=s1:/*,ex:*/,://,b:#,:%,:XCOMM,fb:-,fb:*,fb:+,fb:.,fb:>

" Toggles paste mode
function! TogglePaste()
  if(&paste == 0)
    set paste
    echo "Paste Mode Enabled"
  else
    set nopaste
    echo "Paste Mode Disabled"
  endif
endfunction

" Toggle the paste mode with <Leader>p
map <leader>p :call TogglePaste()<cr>

" Show what is being committed in a vertical split, on the left, when writing a
" commit message.
autocmd VimEnter COMMIT_EDITMSG call OpenCommitMessageDiff()
function! OpenCommitMessageDiff()
  leftabove vertical new
  silent 0read !git diff --cached --no-color --no-ext-diff
  setlocal buftype=nofile bufhidden=wipe noswapfile filetype=diff
  setlocal nomodifiable
  silent execute 'file' fnameescape('[Changes to be committed]')
  normal! gg

  " Get back to the commit message
  wincmd p
endfunction
