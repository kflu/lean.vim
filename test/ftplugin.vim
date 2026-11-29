" ftdetect + ftplugin tests; run via test/run.sh with the plugin dir as
" $LEAN_VIM_ROOT. Writes "N checks, M failures" (plus FAIL lines) to
" $LEAN_TEST_OUT.

let s:out = []
let s:checks = 0
let s:fails = 0

function s:Eq(what, got, want) abort
  let s:checks += 1
  if a:got !=# a:want
    let s:fails += 1
    call add(s:out, printf('FAIL %s: want %s, got %s', a:what, string(a:want), string(a:got)))
  endif
endfunction

if !has('syntax') || !filereadable($VIMRUNTIME . '/filetype.vim')
  call writefile(['FAIL this Vim has no +syntax or cannot find its runtime files'
        \ . ' ($VIMRUNTIME=' . $VIMRUNTIME . ')', '0 checks, 1 failures'], $LEAN_TEST_OUT)
  qall!
endif

let s:tmp = tempname()
call mkdir(s:tmp)

" ftdetect alone (Vim's own filetype.vim is not loaded: no :filetype on).
execute 'source' fnameescape($LEAN_VIM_ROOT . '/ftdetect/lean.vim')
execute 'silent edit' fnameescape(s:tmp . '/A.lean')
call s:Eq('ftdetect: *.lean', &filetype, 'lean')
execute 'silent edit' fnameescape(s:tmp . '/A.txt')
call s:Eq('ftdetect: *.txt untouched', &filetype, '')
" setfiletype must not override a filetype that is already set.
autocmd! BufNewFile,BufRead *.lean
autocmd BufNewFile,BufRead *.lean setfiletype other
execute 'source' fnameescape($LEAN_VIM_ROOT . '/ftdetect/lean.vim')
execute 'silent edit' fnameescape(s:tmp . '/B.lean')
call s:Eq('ftdetect: does not override an earlier setfiletype', &filetype, 'other')
autocmd! BufNewFile,BufRead *.lean

" ftplugin + syntax through the normal runtime machinery.
let &runtimepath = escape($LEAN_VIM_ROOT, '\,') . ',' . $VIMRUNTIME
filetype plugin on
syntax on
execute 'silent edit' fnameescape(s:tmp . '/C.lean')
setfiletype lean
call s:Eq('ftplugin: b:did_ftplugin', get(b:, 'did_ftplugin', 0), 1)
call s:Eq('ftplugin: comments', &l:comments, ':--')
call s:Eq('ftplugin: commentstring', &l:commentstring, '-- %s')
call s:Eq('ftplugin: formatoptions has c', stridx(&l:formatoptions, 'c') >= 0, 1)
call s:Eq('ftplugin: formatoptions has no t', stridx(&l:formatoptions, 't') >= 0, 0)
call s:Eq('syntax: b:current_syntax', get(b:, 'current_syntax', ''), 'lean')
call s:Eq('ftplugin: b:undo_ftplugin set', exists('b:undo_ftplugin'), 1)
" Switching filetype runs b:undo_ftplugin and restores global values
" (use a filetype without an ftplugin of its own).
set filetype=nosuchfiletype
call s:Eq('undo: comments restored', &l:comments, &g:comments)
call s:Eq('undo: commentstring restored', &l:commentstring, &g:commentstring)

call delete(s:tmp, 'rf')
call add(s:out, printf('%d checks, %d failures', s:checks, s:fails))
call writefile(s:out, $LEAN_TEST_OUT)
qall!
