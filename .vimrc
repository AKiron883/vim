let mapleader = ","
"****************************************************************
"vim system conifg
"*****************
syntax on
syntax enable
filetype on
filetype plugin on
set nocompatible
set tabstop=4
set shiftwidth=4
set number
set cursorline
set backspace=2
set relativenumber
set mouse=a
set hlsearch
set incsearch
set ignorecase
set wildmode=longest,list
"set wildmenu
set completeopt-=preview
set nrformats=
set history=200

set nowrap
set sidescroll=10
set nofoldenable

set fenc=utf-8
set langmenu=zh_CN.UTF-8
set helplang=cn
set termencoding=utf-8
set encoding=utf-8
set fileencodings=utf8,ucs-bom,gbk,cp936,gb2312,gb18030

set expandtab
set tabstop=4
set shiftwidth=4
set autowrite
"set hidden
set t_Co=256
set showcmd
set laststatus=2
set autoindent

set list
set listchars=tab:~~>

autocmd BufReadPost * if line("'\"") > 1 && line ("'\"") <= line("$") | execute "normal! g'\"" | endif

"****************************************************************
"----------------------------------------------------------------
"vim system shortcut map config
"------------------------------
"Speed up movement
nnoremap <S-j> 10j 
nnoremap <S-k> 10k
nnoremap <S-h> 10h
nnoremap <S-l> 10l

"Split screen jump
noremap <leader>j <C-w>j
noremap <leader>h <C-w>h
noremap <leader>k <C-w>k
noremap <leader>l <C-w>l

"Adjust Split screen size
noremap <silent><leader><leader>k :res +5<CR>
noremap <silent><leader><leader>j :res -5<CR>
noremap <silent><leader><leader>h :vertical resize-5<CR>
noremap <silent><leader><leader>l :vertical resize+5<CR>   

"clear highlight
noremap <silent><leader><space> :nohlsearch<cr>

noremap <leader><Tab> <C-r><C-w>

noremap <leader>?n :%s///gn<CR>

"Insert mode remap movement key
inoremap <C-h> <Left>
inoremap <C-j> <Down>
inoremap <C-k> <Up>
inoremap <C-l> <Right>

"Command mode remap movement key
cnoremap <C-j> <Down>
cnoremap <C-k> <Up>
cnoremap <C-h> <Left>
cnoremap <C-l> <Right>

"Command mode remap autocompletement
cnoremap <leader><Tab> <C-r><C-w>

"Code jump
nnoremap <C-d> <C-]>

"screen scroll
nnoremap <C-S-h> 10zh
nnoremap <C-S-l> 10zl

nnoremap <silent><leader><leader>sh :set filetype=sh<CR>
nnoremap <silent><leader><leader>nm :set norelativenumber<CR>:set number<CR>
nnoremap <silent><leader><leader>rnm :set number<CR>:set relativenumber<CR>

"cscope config
"查找C语言符号,即查找函数名,宏,枚举值等出现的地方
nnoremap <silent><leader><leader>ffs :cs find s <C-R>=expand("<cword>")<CR><CR>
nnoremap <leader><leader>fs :cs find s 

"查找函数,宏,枚举等定义的位置,类似ctags所提供的功能
nnoremap <silent><leader><leader>ffg :cs find g <C-R>=expand("<cword>")<CR><CR>
nnoremap <leader><leader>fg :cs find g 

"查找调用本函数的函数
nnoremap <silent><leader><leader>ffc :cs find c <C-R>=expand("<cword>")<CR><CR>
nnoremap <leader><leader>fc :cs find c 

"查找本函数调用的的函数
nnoremap <silent><leader><leader>ffd :cs find d <C-R>=expand("<cword>")<CR><CR>
nnoremap <leader><leader>fd :cs find d 

"查找指定的字符串
nnoremap <silent><leader><leader>fft :cs find t <C-R>=expand("<cword>")<CR><CR>
nnoremap <leader><leader>ft :cs find t 

"查找egrep模式,相当于egrep功能,但查找速度快多了
nnoremap <silent><leader><leader>ffe :cs find e <C-R>=expand("<cword>")<CR><CR>
nnoremap <leader><leader>fe :cs find e 

"查找并打开文件,类似vim的find功能
nnoremap <silent><leader><leader>fff :cs find f <C-R>=expand("<cword>")<CR><CR>
nnoremap <leader><leader>ff :cs find f 

"查找包含本文件的文件
nnoremap <silent><leader><leader>ffi :cs find i <C-R>=expand("<cword>")<CR><CR>
nnoremap <leader><leader>fi :cs find i 

"重新生成tags文件
":autocmd BufWritePost * call system("ctags -R")
nnoremap <leader><leader>cn :!rm tags;ctags -R *;<CR>
nnoremap <leader><leader>cu :cs add cscope.out<CR>
nnoremap <leader><leader>cc :!rm cscope*;rm tags;<CR>

if filereadable("cscope.out")
    cs add cscope.out
endif

xnoremap * :<C-u>call <SID>VSetSearch()<C-R>/<C-R>=@/<CR><CR>
xnoremap # :<C-u>call <SID>VSetSearch()<C-R>?<C-R>=@/<CR><CR>

function! s:VSetSearch()
    let temp = @s
    norm! gv"sy
    let @/ = 'V' . substitute(escape(@s, '/\'), '\n', '\\n', 'g')
    let @s = temp
endfunction


"CCtree
let g:CCTreeCscopeDb = "cscope.out"
let g:CCTreeRecursiveDepth = 3
let g:CCTreeMinVisibleDepth = 3
let g:CCTreeOrientation = "leftabove"
let g:CCTreeWindowVertical = 1

"----------------------------------------------------------------

"################################################################
"vim plugin config
"#################
call plug#begin('~/.vim/plugged')

Plug 'Yggdroot/LeaderF'
Plug 'preservim/nerdtree'
Plug 'theniceboy/vim-deus'
Plug 'Valloric/YouCompleteMe'
Plug 'preservim/tagbar'
Plug 'luochen1990/rainbow'
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'hari-rangarajan/CCTree'
Plug 'chxuan/cpp-mode'
Plug 'easymotion/vim-easymotion'
Plug 'tpope/vim-commentary'

call plug#end()
"################################################################


"++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
"vim shortcut of plugin
"++++++++++++++++++++++
"""""""""""""""""""""""""""""""""""""""""""""""""
"vim-deus
:color deus
"""""""""""""""""""""""""""""""""""""""""""""""""

"""""""""""""""""""""""""""""""""""""""""""""""""
"LeaderF shortcut key
nnoremap <leader>f :LeaderfFile .<cr>
let g:Lf_WildIgnore = {
                    \ 'dir': ['.svn', '.git'],
                    \ 'file': ['*.bak', '*.so', '*.o', '*.bin']  
                    \}
let g:Lf_UseCache = 0
"""""""""""""""""""""""""""""""""""""""""""""""""

"""""""""""""""""""""""""""""""""""""""""""""""""
"Nerdtree shortcut key
nnoremap <silent><leader>n :NERDTreeToggle<cr>
let NERDTreeIgnore = [ '.o$', '.out$', 'tags']
""""""""""""""""""""""""""""""""""""""""""""""""

"""""""""""""""""""""""""""""""""""""""""""""""""
"rainbow
let g:rainbow_active = 1

"""""""""""""""""""""""""""""""""""""""""""""""""

"""""""""""""""""""""""""""""""""""""""""""""""""
"tagbar
let g:tagbar_width = 30
nnoremap <silent> <leader>t :TagbarToggle<cr>
"""""""""""""""""""""""""""""""""""""""""""""""""

"""""""""""""""""""""""""""""""""""""""""""""""""
"vim-airline
let g:airline_theme="onedark"
let g:airline_powerline_fonts=1
let g:airline#extensions#tabline#enable=1
let g:airline#extensions#tabline#buffer_nr_show = 1
"""""""""""""""""""""""""""""""""""""""""""""""""

"""""""""""""""""""""""""""""""""""""""""""""""""
"cpp-mode
nnoremap <silent><leader>s :Switch<CR>
"""""""""""""""""""""""""""""""""""""""""""""""""

"""""""""""""""""""""""""""""""""""""""""""""""""
"vim-easymotion
let g:EasyMotion_smartcase = 1
map <leader><leader>es <Plug>(easymotion-bd-w)
nmap <leader>es <Plug>(easymotion-overwin-w)
"""""""""""""""""""""""""""""""""""""""""""""""""

"""""""""""""""""""""""""""""""""""""""""""""""""
"vim-commentary
"gcc    注释当前行(普通模式)
"gc     可视模式下,注释当前选中的部分
"gcu    撤销上一次注释的部分,可以是一行,也是可以是多行
"gcgc   撤销注释当前行和邻近的上下两行
"""""""""""""""""""""""""""""""""""""""""""""""""
"+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
