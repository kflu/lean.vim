" Vim syntax file
" Language:  Lean 4
" Basic regex highlighting modeled on vscode-lean4's TextMate grammar.
" Keyword lists taken from Lean's parser (src/lean/Lean/Parser/*.lean).
" Context-aware highlighting (tactics, variables, ...) is left to LSP
" semantic tokens (vim-lsp: let g:lsp_semantic_enabled = 1).

if exists("b:current_syntax")
  finish
endif

let s:cpo_save = &cpo
set cpo&vim

" Identifier chars: '.' so that `Foo.end` / `Nat.rec` don't light up keywords;
" ' ! ? so that `x'`, `assert!`, `termination_by?` are single words.
" Latin-1 letters, but not × (215) and ÷ (247), as in Lean.
syn iskeyword @,48-57,_,192-214,216-246,248-255,',!,?,.

" ----- Keywords -----
syn keyword leanCommand import prelude export open namespace section end
syn keyword leanCommand universe variable omit include mutual attribute
syn keyword leanCommand set_option deriving where extends initialize
syn keyword leanCommand builtin_initialize notation infix infixl infixr
syn keyword leanCommand prefix postfix macro macro_rules syntax elab
syn keyword leanCommand elab_rules declare_syntax_cat

syn keyword leanDecl def theorem lemma abbrev axiom opaque example instance
syn keyword leanDecl structure class inductive coinductive

syn keyword leanModifier private protected public noncomputable partial
syn keyword leanModifier unsafe nonrec scoped local meta

syn keyword leanKeyword fun forall let have show from suffices calc by at in
syn keyword leanKeyword match with nomatch nofun if then else do for unless
syn keyword leanKeyword return mut try catch finally break continue repeat
syn keyword leanKeyword while termination_by decreasing_by

syn keyword leanSort Type Sort Prop
syn keyword leanSorry sorry admit

" #check, #eval, #print, #eval!, ...
syn match leanHashCommand "#[a-z_]\+!\?"

" @[simp], @[inline, reducible], ...
syn cluster leanAttrItems contains=leanString,leanAttrBracket,leanLineComment,leanBlockComment
syn region leanAttribute matchgroup=leanAttribute start="@\[" end="\]" contains=@leanAttrItems
syn region leanAttrBracket start="\[" end="\]" contained transparent contains=@leanAttrItems

" ----- Literals -----
syn match leanNumber "\<\d\+\(\.\d\+\)\?\([eE][-+]\?\d\+\)\?\>"
syn match leanNumber "\<0[xX]\x\+\>"
syn match leanNumber "\<0[bB][01]\+\>"
syn match leanNumber "\<0[oO]\o\+\>"

syn match leanEscape contained "\\\([\\\"'ntr]\|x\x\x\|u\x\x\x\x\)"
syn region leanString start=+"+ skip=+\\\\\|\\"+ end=+"+ contains=leanEscape,@Spell
" Raw strings: r"...", r#"..."#, ... (no escapes).
syn region leanString start=+\<r\z(#*\)"+ end=+"\z1+ contains=@Spell
" Char literal; not after an identifier char (`x'` is an identifier), nor
" after `]` or `×` (`xs[i]'h` and `α ×' β` are Lean tokens).
syn match leanChar "\%(\k\|[]×]\)\@<!'\(\\\([\\\"'ntr]\|x\x\x\|u\x\x\x\x\)\|[^\\']\)'" contains=leanEscape

" ----- Operators -----
syn match leanOperator ":=\|=>\|<|\||>"
syn match leanOperator "[→←↔∀∃λ⟨⟩¬∧∨≠≤≥∘×▸∈]"

" ----- Comments (defined last: they win over everything above) -----
syn keyword leanTodo contained TODO FIXME XXX NOTE
syn match  leanLineComment "--.*$" contains=leanTodo,@Spell
" matchgroup keeps nested comments from matching inside the /-- or /-! opener.
syn region leanBlockComment matchgroup=leanBlockComment start="/-" end="-/" contains=leanBlockComment,leanTodo,@Spell
syn region leanDocComment matchgroup=leanDocComment start="/-[-!]" end="-/" contains=leanBlockComment,leanTodo,@Spell

" Block comments can span many lines.
syn sync fromstart

" ----- Highlight links -----
hi def link leanCommand      Statement
hi def link leanDecl         Keyword
hi def link leanModifier     StorageClass
hi def link leanKeyword      Keyword
hi def link leanSort         Type
hi def link leanSorry        WarningMsg
hi def link leanHashCommand  PreProc
hi def link leanAttribute    PreProc
hi def link leanNumber       Number
hi def link leanString       String
hi def link leanChar         Character
hi def link leanEscape       SpecialChar
hi def link leanOperator     Operator
hi def link leanTodo         Todo
hi def link leanLineComment  Comment
hi def link leanBlockComment Comment
hi def link leanDocComment   SpecialComment

let b:current_syntax = "lean"

let &cpo = s:cpo_save
unlet s:cpo_save
