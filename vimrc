source $VIMRUNTIME/defaults.vim

set background=dark
set noswapfile
set shiftwidth=2
set expandtab
set autoindent
set pastetoggle=<C-y>
set laststatus=2
set statusline=%f%(\ %m%r%)\ -\ line\ %l\ of\ %L%=%c%V
set mouse=

highlight Comment ctermfg=darkgray
highlight MatchParen cterm=underline ctermbg=NONE

let g:mapleader = ","
let g:netrw_keepdir = 0
let g:netrw_dirhistmax = 0
let g:netrw_sort_sequence = '\/$,*'

nnoremap qq :q<CR>
nnoremap <Tab> gt
nnoremap <S-Tab> gT
nnoremap - :e .<CR>
nnoremap + <C-]>
nnoremap # <C-^>

" insert mode
inoremap ö <Esc>
inoremap § ö
vnoremap ö <Esc>
inoremap <Tab> <C-p>

" terminal
nnoremap ü :vert bo ter<CR>
nnoremap ä <C-w>w<C-p><CR><C-w>W
nnoremap Ä <C-w>w<C-w>""<CR><C-w>W
nnoremap ö yy<C-w>w<C-w>""<C-w>W<CR>
nnoremap Ö y$<C-w>w<C-w>""<CR><C-w>W<CR>

" netrw
nmap <Space> <CR>
nmap X yy:!rm -r <C-r>"<BS>

" git
nmap <Leader>e :!clear && git add %<CR>
nmap <Leader>r :!clear && git rm --cached %<CR>
nmap <Leader>a :!clear && git add --all --verbose<CR>
nmap <Leader>s :!clear && git status<CR>
nmap <Leader>d :!clear && git diff --staged<CR>
nmap <Leader>f :!clear && git diff<CR>
nmap <Leader>g :!clear && git pull --ff-only<CR>
nmap <Leader>y :!clear && git push<CR>
nmap <Leader>x :!clear && git commit -a -m ''<Left>
nmap <Leader>c :!clear && git commit -m ''<Left>

" misc
nmap <Leader>w :setl wrap!<CR>
nmap <Leader>i :let &l:cc=(empty(&l:cc) ? '80' : '')<CR>
nmap <Leader>p :ter env MANPAGER=cat python -m pydoc 
nmap <Leader><Leader> :cc<CR>
nmap <Leader>j :cn<CR>
nmap <Leader>k :cp<CR>
nmap <Leader>l :setl list!<CR>
nmap <Leader>v :vim // *<Left><Left><Left>
nmap <Leader>n :sp new<CR>
nmap <Leader>m :set term=xterm-256color<CR>

