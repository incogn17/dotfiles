set nocompatible
syntax on
filetype plugin indent on

set number relativenumber
set expandtab tabstop=4 shiftwidth=4 softtabstop=4
set autoindent smartindent
set incsearch hlsearch ignorecase smartcase
set backspace=indent,eol,start
set scrolloff=5
set mouse=a
set clipboard=unnamedplus

let mapleader=","
nnoremap <leader><space> :nohlsearch<CR>
nnoremap <leader>w :w<CR>

autocmd FileType yaml,json,html setlocal ts=2 sw=2 sts=2

" plugins (vim-plug)
if empty(glob('~/.vim/autoload/plug.vim'))
  silent !curl -fLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
endif
call plug#begin('~/.vim/plugged')
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-fugitive'
Plug 'airblade/vim-gitgutter'
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
call plug#end()

nnoremap <C-p> :Files<CR>
