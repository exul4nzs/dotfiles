" Unmap Space so Vim doesn't treat it as 'move right'
unmap <Space>
let mapleader = " "

" Use system clipboard
set clipboard=unnamedplus

" Case-insensitive smart search
set ignorecase
set smartcase

" Clear search highlights with Esc
nmap <Esc> :nohlsearch<CR>

" Quick save
nmap <leader>w :w<CR>

" Use <Space> directly if <leader> still doesn't trigger
nmap <Space>w :w<CR>
nmap <Space>h :nohlsearch<CR>
nmap <Space>F :obcommand vim-motions:vimium-hints<CR>
