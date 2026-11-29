" Lean 4 filetype detection. Vim 9.1's filetype.vim already does this;
" setfiletype is a no-op when the filetype was already set.
au BufNewFile,BufRead *.lean setfiletype lean
