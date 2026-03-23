set nocompatible number autoread expandtab relativenumber
set tabstop=4 shiftwidth=4 clipboard+=unnamed wildmenu hidden noswapfile
set t_Co=256
set termguicolors
set noshowmode
set scrolloff=8
set signcolumn=yes
set updatetime=100
set shortmess+=c
syntax on
packadd cfilter

set laststatus=2
set splitbelow splitright

set guioptions-=r
set guioptions-=R
set guioptions-=l
set guioptions-=L

try
    set undodir=~/.vim_runtime/temp_dirs/undodir
    set undofile
catch
endtry

iab xdate <C-r>=strftime("%d/%m/%y %H:%M:%S")<cr>

call plug#begin()
Plug 'morhetz/gruvbox'

Plug 'easymotion/vim-easymotion'
Plug 'ggVGc/vim-fuzzysearch'
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'preservim/nerdtree'
Plug 'unblevable/quick-scope'
Plug 'wellle/targets.vim'

Plug 'neoclide/coc.nvim', {'branch': 'release'}
Plug 'antoinemadec/coc-fzf'

Plug 'tpope/vim-fugitive'
Plug 'tpope/vim-rhubarb'
Plug 'airblade/vim-gitgutter'

Plug 'fatih/vim-go', { 'do': ':GoUpdateBinaries' }
Plug 'octol/vim-cpp-enhanced-highlight'
Plug 'rust-lang/rust.vim'

Plug 'jiangmiao/auto-pairs'
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-surround'
Plug 'tpope/vim-repeat'

Plug 'itchyny/lightline.vim'
Plug 'itchyny/lightline-gitbranch.vim'
Plug 'mbbill/undotree'
Plug 'mileszs/ack.vim'
Plug 'tpope/vim-dispatch'
call plug#end()


let g:gruvbox_contrast_dark = 'medium'
let g:gruvbox_italic = 1
set background=dark
colorscheme gruvbox


nnoremap <SPACE> <Nop>
let mapleader=" "

nnoremap / :FuzzySearch<CR>
let g:fuzzysearch_prompt = ' > '

map <leader>f  :FZF<CR>
map <leader>b  :Buffers!<CR>
map <leader>bn :bnext<CR>
map <leader>bp :bprevious<CR>
map <leader>bd :bdelete<CR>
map <leader>g  :GFiles?<CR>
map <leader>w  :Windows<CR>
map <leader>l  :Lines<CR>
map <leader>t  :AgC<CR>
map <leader>n  :NERDTreeToggle<CR>
map <leader>nf :NERDTreeFind<CR>
map <leader>ut :UndotreeToggle<CR>
nnoremap <leader>im :!chafa %<CR>

nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

vnoremap J :m '>+1<CR>gv=gv
vnoremap K :m '<-2<CR>gv=gv

nnoremap n nzzzv
nnoremap N Nzzzv
nnoremap <C-d> <C-d>zz
nnoremap <C-u> <C-u>zz

vnoremap <leader>p "_dP

nnoremap Y y$

nnoremap <leader>s :w<CR>
nnoremap <leader>q :q<CR>

nnoremap <leader>h :nohlsearch<CR>

silent! tnoremap <Esc> <C-\><C-n>

let g:EasyMotion_leader_key = '<Leader><Leader>'


nnoremap <leader>gs :Git<CR>
nnoremap <leader>gc :Git commit<CR>
nnoremap <leader>gp :Git push<CR>
nnoremap <leader>gd :Git diff<CR>
nnoremap <leader>gl :Git log --oneline --graph<CR>
nnoremap <leader>gh :GBrowse<CR>

nmap ]h <Plug>(GitGutterNextHunk)
nmap [h <Plug>(GitGutterPrevHunk)
nmap <leader>hs <Plug>(GitGutterStageHunk)
nmap <leader>hu <Plug>(GitGutterUndoHunk)
nmap <leader>hv <Plug>(GitGutterPreviewHunk)

let g:gitgutter_sign_added    = '▎'
let g:gitgutter_sign_modified = '▎'
let g:gitgutter_sign_removed  = '▁'


inoremap <silent><expr> <TAB>
            \ coc#pum#visible() ? coc#pum#next(1) :
            \ CheckBackspace() ? "\<Tab>" :
            \ coc#refresh()
inoremap <expr><S-TAB> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"

inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm()
            \: "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"

function! CheckBackspace() abort
    let col = col('.') - 1
    return !col || getline('.')[col - 1] =~# '\s'
endfunction

inoremap <silent><expr> <C-Space> coc#refresh()

nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gr <Plug>(coc-references)

nnoremap <silent> K :call ShowDocumentation()<CR>
function! ShowDocumentation()
    if CocAction('hasProvider', 'hover')
        call CocActionAsync('doHover')
    else
        call feedkeys('K', 'in')
    endif
endfunction

nmap <leader>rn <Plug>(coc-rename)

nmap <leader>ca <Plug>(coc-codeaction-cursor)
nmap <leader>cf <Plug>(coc-fix-current)
nmap <leader>cl <Plug>(coc-codelens-action)

nmap <silent> [d <Plug>(coc-diagnostic-prev)
nmap <silent> ]d <Plug>(coc-diagnostic-next)
nnoremap <leader>cd :CocDiagnostics<CR>

xmap <leader>F <Plug>(coc-format-selected)
nmap <leader>F <Plug>(coc-format-selected)

autocmd CursorHold * silent call CocActionAsync('highlight')


let g:lightline = {
            \ 'colorscheme': 'gruvbox',
            \ 'active': {
            \   'left':  [['mode', 'paste'],
            \             ['gitbranch', 'readonly', 'filename', 'modified']],
            \   'right': [['lineinfo'],
            \             ['percent'],
            \             ['fileformat', 'fileencoding', 'filetype'],
            \             ['cocstatus']]
            \ },
            \ 'component_function': {
            \   'gitbranch': 'gitbranch#name',
            \   'cocstatus': 'coc#status',
            \ },
            \ }

autocmd User CocStatusChange,CocDiagnosticChange call lightline#update()

set wildignore+=*/.git/*,*/node_modules/*,*/.hg/*,*/.svn/*,*/.DS_Store
set wildmode=list:longest,list:full
set ignorecase smartcase incsearch

autocmd VimEnter * command! -nargs=* -bang AgC call fzf#vim#ag(<q-args>, <bang>0)
autocmd BufWritePre * :%s/\s\+$//e
autocmd BufWritePre *.c,*.cpp,*.h,*.hpp :silent! execute '!clang-format -i ' . shellescape(@%)
autocmd BufReadPost * call AutoPreviewImage()

nnoremap <F5> :call RunCurrentFile()<CR>

function! RunCurrentFile()
    write
    let l:dir = expand('%:p:h')

    if filereadable(l:dir . '/Makefile') || filereadable(l:dir . '/makefile')
        execute '!cd ' . shellescape(l:dir) . ' && make'
    elseif filereadable(l:dir . '/CMakeLists.txt')
        execute '!cd ' . shellescape(l:dir) . ' && cmake --build .'
    elseif filereadable(l:dir . '/Cargo.toml')
        execute '!cd ' . shellescape(l:dir) . ' && cargo run'
    elseif filereadable(l:dir . '/package.json')
        execute '!cd ' . shellescape(l:dir) . ' && npm start'
    elseif filereadable(l:dir . '/pom.xml')
        execute '!cd ' . shellescape(l:dir) . ' && mvn exec:java'
    else
        let l:ft   = &filetype
        let l:file = shellescape(expand('%:p'))
        if l:ft ==# 'python'          | execute '!python3 '   . l:file
        elseif l:ft ==# 'javascript'  | execute '!node '      . l:file
        elseif l:ft ==# 'typescript'  | execute '!ts-node '   . l:file
        elseif l:ft ==# 'sh'
                    \|| l:ft ==# 'bash'       | execute '!bash '      . l:file
        elseif l:ft ==# 'zsh'         | execute '!zsh '       . l:file
        elseif l:ft ==# 'ruby'        | execute '!ruby '      . l:file
        elseif l:ft ==# 'perl'        | execute '!perl '      . l:file
        elseif l:ft ==# 'php'         | execute '!php '       . l:file
        elseif l:ft ==# 'lua'         | execute '!lua '       . l:file
        elseif l:ft ==# 'r'           | execute '!Rscript '   . l:file
        elseif l:ft ==# 'go'          | execute '!go run '    . l:file
        elseif l:ft ==# 'rust'
            execute '!rustc ' . l:file . ' -o /tmp/vim_run_out && /tmp/vim_run_out'
        elseif l:ft ==# 'c'
            execute '!gcc '   . l:file . ' -o /tmp/vim_run_out && /tmp/vim_run_out'
        elseif l:ft ==# 'cpp'
            execute '!g++ '   . l:file . ' -o /tmp/vim_run_out && /tmp/vim_run_out'
        elseif l:ft ==# 'java'
            execute '!cd ' . shellescape(l:dir) . ' && javac ' . expand('%:t') . ' && java ' . expand('%:t:r')
        elseif l:ft ==# 'kotlin'
            execute '!kotlinc ' . l:file . ' -include-runtime -d /tmp/vim_run_out.jar && java -jar /tmp/vim_run_out.jar'
        elseif l:ft ==# 'haskell'     | execute '!runhaskell ' . l:file
        elseif l:ft ==# 'swift'       | execute '!swift '      . l:file
        elseif l:ft ==# 'julia'       | execute '!julia '      . l:file
        elseif l:ft ==# 'elixir'      | execute '!elixir '     . l:file
        elseif l:ft ==# 'vim'         | source %
        else
            echo 'No runner configured for filetype: ' . l:ft
        endif
    endif
endfunction

function! AutoPreviewImage()
    if expand('%:e') =~? 'png\|jpg\|jpeg\|gif\|bmp'
        redraw
        silent execute '!chafa %'
        redraw
    endif
endfunction

nnoremap <leader>? :vsplit ~/.vim_cheatsheet.txt<CR>
