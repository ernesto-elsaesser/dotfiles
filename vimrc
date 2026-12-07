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

inoremap ö <Esc>
inoremap § ö
vnoremap ö <Esc>

nnoremap qq :q<CR>
nnoremap <Space> <CR>
nnoremap <Tab> gt
nnoremap <S-Tab> gT
nnoremap - :e .<CR>
nnoremap + <C-]>
nnoremap # <C-^>

nnoremap ü :vert bo ter<CR>
nnoremap ä <C-w>l<C-p><CR><C-w>h
nnoremap Ä <C-w>l<C-w>""<CR><C-w>h
nnoremap ö yy<C-w>l<C-w>""<C-w>h<CR>
nnoremap Ö y$<C-w>l<C-w>""<CR><C-w>h<CR>

nnoremap <C-h> :cc<CR>
nnoremap <C-j> :cn<CR>
nnoremap <C-k> :cp<CR>

let g:netrw_keepdir = 0
let g:netrw_dirhistmax = 0
let g:netrw_sort_sequence = '\/$,*'

silent! source ~/dotfiles/leader.vim
