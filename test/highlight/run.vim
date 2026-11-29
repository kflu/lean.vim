" Assertion-based highlight tests; run via test/run.sh.
"
" Every line of a fixture is either a *target* line (ordinary Lean code) or an
" *assertion* line about the nearest target line above it:
"
"   --@ TOKEN GROUP [N]   every character of the N-th (default 1st) literal
"                         occurrence of TOKEN in the target line has GROUP
"   --  ^^^ GROUP         the columns under the carets have GROUP
"   --  <- GROUP          the column where this line's `--` starts has GROUP
"
" GROUP is a syntax group name (innermost item, transparent items resolved),
" NONE for no highlighting, or !GROUP for "anything but GROUP".
" Anything after GROUP [N] is ignored, so assertions can carry a note.

let s:out = []
let s:checks = 0
let s:fails = 0

if !has('syntax') || !filereadable($VIMRUNTIME . '/filetype.vim')
  call writefile(['FAIL this Vim has no +syntax or cannot find its runtime files'
        \ . ' ($VIMRUNTIME=' . $VIMRUNTIME . ')', '0 checks, 1 failures'], $LEAN_TEST_OUT)
  qall!
endif

function s:Group(lnum, col) abort
  let name = synIDattr(synID(a:lnum, a:col, 1), 'name')
  return empty(name) ? 'NONE' : name
endfunction

function s:Fail(msg) abort
  let s:fails += 1
  call add(s:out, 'FAIL ' . a:msg)
endfunction

" Check that byte column a:col of line a:lnum has group a:want.
function s:Check(where, lnum, col, want) abort
  let s:checks += 1
  let got = s:Group(a:lnum, a:col)
  let ok = a:want[0] ==# '!' ? got !=# a:want[1:] : got ==# a:want
  if !ok
    call s:Fail(printf('%s col %d: want %s, got %s', a:where, a:col, a:want, got))
    call add(s:out, '     | ' . getline(a:lnum))
    call add(s:out, '     | ' . repeat(' ', strdisplaywidth(strpart(getline(a:lnum), 0, a:col - 1))) . '^')
  endif
endfunction

" Byte column of the character at screen column a:vcol (virtcol2col() needs
" Vim 9.0.1xxx).
function s:VcolToCol(lnum, vcol) abort
  let line = getline(a:lnum)
  let col = 1
  for ch in split(line, '\zs')
    if strdisplaywidth(strpart(line, 0, col - 1 + len(ch))) >= a:vcol
      return col
    endif
    let col += len(ch)
  endfor
  return col
endfunction

" Byte columns of the characters in [byteidx, byteidx + len) of line a:lnum.
function s:CharCols(lnum, byteidx, len) abort
  let cols = []
  let text = strpart(getline(a:lnum), a:byteidx, a:len)
  let off = 0
  for ch in split(text, '\zs')
    call add(cols, a:byteidx + off + 1)
    let off += len(ch)
  endfor
  return cols
endfunction

let s:token_re = '^\s*--@\s\+\(\S\+\)\s\+\(\S\+\)\%(\s\+\(\d\+\)\)\=\%(\s.*\)\=$'
let s:caret_re = '^\(\s*\)--\(\s*\)\(<-\|\^\+\)\s\+\(\S\+\)\%(\s.*\)\=$'

for s:file in argv()
  execute 'silent edit' fnameescape(s:file)
  if &filetype !=# 'lean'
    call s:Fail(s:file . ': filetype is "' . &filetype . '", not lean')
    continue
  endif
  let s:fname = fnamemodify(s:file, ':t')
  let s:target = 0
  let s:nchecks = s:checks
  for s:lnum in range(1, line('$'))
    let s:line = getline(s:lnum)
    let s:tm = matchlist(s:line, s:token_re)
    let s:cm = empty(s:tm) ? matchlist(s:line, s:caret_re) : []
    if empty(s:tm) && empty(s:cm)
      let s:target = s:lnum
      continue
    endif
    let s:where = printf('%s:%d (assertion line %d)', s:fname, s:target, s:lnum)
    if s:target == 0
      call s:Fail(s:where . ': assertion before any target line')
      continue
    endif
    if !empty(s:tm)
      let [s:tok, s:want, s:nth] = [s:tm[1], s:tm[2], empty(s:tm[3]) ? 1 : str2nr(s:tm[3])]
      let s:idx = -1
      for s:i in range(s:nth)
        let s:idx = stridx(getline(s:target), s:tok, s:idx + 1)
        if s:idx < 0 | break | endif
      endfor
      if s:idx < 0
        call s:Fail(printf('%s: occurrence %d of "%s" not found', s:where, s:nth, s:tok))
        continue
      endif
      for s:col in s:CharCols(s:target, s:idx, len(s:tok))
        call s:Check(s:where, s:target, s:col, s:want)
      endfor
    else
      " Assertion lines are ASCII, so byte offsets equal screen columns.
      if s:cm[3] ==# '<-'
        let s:vcols = [strdisplaywidth(s:cm[1]) + 1]
      else
        let s:first = strdisplaywidth(s:cm[1]) + 2 + len(s:cm[2]) + 1
        let s:vcols = range(s:first, s:first + len(s:cm[3]) - 1)
      endif
      for s:vcol in s:vcols
        if s:vcol > strdisplaywidth(getline(s:target))
          call s:Fail(printf('%s: caret column %d is past the end of the target line', s:where, s:vcol))
          continue
        endif
        call s:Check(s:where, s:target, s:VcolToCol(s:target, s:vcol), s:cm[4])
      endfor
    endif
  endfor
  if s:checks == s:nchecks
    call s:Fail(s:fname . ': no assertions')
  endif
endfor

call add(s:out, printf('%d checks, %d failures', s:checks, s:fails))
call writefile(s:out, $LEAN_TEST_OUT)
qall!
