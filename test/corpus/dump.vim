" Dump the highlighting of every character of the files in the argument
" list to $LEAN_DUMP_OUT, for test/corpus/check.py. Format per file:
"   \x01<path>
"   one line of class characters per buffer line, one per code point:
"     C comment   S string/char   K keyword   T sort   W sorry
"     H #command  A attribute     N number    X operator
"     O none      ? unknown group

set synmaxcol=0 noswapfile
" Only this plugin and Vim's runtime: no user ~/.vim files.
let &runtimepath = escape($LEAN_VIM_ROOT, '\,') . ',' . $VIMRUNTIME
filetype plugin on
syntax on
let s:class = {
      \ 'leanLineComment': 'C', 'leanBlockComment': 'C', 'leanDocComment': 'C', 'leanTodo': 'C',
      \ 'leanString': 'S', 'leanChar': 'S', 'leanEscape': 'S',
      \ 'leanCommand': 'K', 'leanDecl': 'K', 'leanModifier': 'K', 'leanKeyword': 'K',
      \ 'leanSort': 'T', 'leanSorry': 'W', 'leanHashCommand': 'H', 'leanAttribute': 'A',
      \ 'leanNumber': 'N', 'leanOperator': 'X', '': 'O'}
let s:cache = {}

function s:Class(id) abort
  if !has_key(s:cache, a:id)
    let s:cache[a:id] = get(s:class, synIDattr(a:id, 'name'), '?')
  endif
  return s:cache[a:id]
endfunction

let s:out = $LEAN_DUMP_OUT
call writefile([], s:out)
for s:file in argv()
  execute 'silent edit' fnameescape(s:file)
  if &filetype !=# 'lean'
    set filetype=lean
  endif
  let s:lines = ["\x01" . s:file]
  for s:lnum in range(1, line('$'))
    let s:res = []
    let s:b = 1
    for s:cp in str2list(getline(s:lnum))
      call add(s:res, s:Class(synID(s:lnum, s:b, 1)))
      let s:b += s:cp < 0x80 ? 1 : s:cp < 0x800 ? 2 : s:cp < 0x10000 ? 3 : 4
    endfor
    call add(s:lines, join(s:res, ''))
  endfor
  call writefile(s:lines, s:out, 'a')
  bwipeout!
endfor
qall!
