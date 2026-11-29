-- Fixture: attributes, #commands, sorry/admit.
-- Assertion syntax: see test/highlight/run.vim.

-- ===== attributes =====
  @[simp] theorem a : True := trivial
--@ @[simp] leanAttribute
--@ theorem leanDecl
  @[simp, inline] def b := 1
--@ @[simp, leanAttribute
--@ inline] leanAttribute
--@ def leanDecl
  @[aesop safe [constructors, cases]] def c := 1
--@ [constructors, leanAttribute
--@ cases]] leanAttribute
--@ def leanDecl
--@ 1 leanNumber
  @[to_additive "doc with ] bracket"] theorem d := x
--@ @[to_additive leanAttribute
--@ "doc leanString
--@ ] leanString
--@ bracket" leanString
--@ theorem leanDecl
  @[simp] private def e := 1
--@ private leanModifier
  @[
    simp,
    inline
  ] def f := 1
--@ ] leanAttribute
--@ def leanDecl
  @[instance high] instance : Inhabited Nat := ⟨0⟩
--@ instance leanAttribute
--@ instance leanDecl 2
  @[expose /- for codegen ] -/] def g2 := 1
--@ /- leanBlockComment
--@ ] leanBlockComment   `]` inside the comment does not close the attribute
--@ -/ leanBlockComment
--@ ] leanAttribute 2
--@ def leanDecl
  @[simp, -- a line comment ]
    inline] def g3 := 1
--@ inline] leanAttribute
--@ def leanDecl
  @[aesop [/- c -/ x]] def g4 := 1
--@ /- leanBlockComment
--@ def leanDecl
  @[local simp] theorem g := x
--@ local leanAttribute
  #[1, 2, 3] xs[0] (x : List Nat)
--@ #[ NONE   array literal is not an attribute
--@ 2 leanNumber
--@ 0 leanNumber
  @f x  @[simp]theorem h := x
--@ @f NONE
--@ theorem leanDecl

-- ===== #commands =====
#check Nat
--@ #check leanHashCommand
#eval 1 + 1
--@ #eval leanHashCommand
--@ 1 leanNumber
#eval! (1 : Nat) - 2
--@ #eval! leanHashCommand
#print axioms foo
--@ #print leanHashCommand
--@ axioms NONE
  #check_failure #reduce #synth #exit #guard_msgs #help #where #version
--@ #check_failure leanHashCommand
--@ #reduce leanHashCommand
--@ #synth leanHashCommand
--@ #exit leanHashCommand
--@ #guard_msgs leanHashCommand
--@ #help leanHashCommand
--@ #where leanHashCommand
--@ #version leanHashCommand
  "#check" -- #check
--@ "#check" leanString
--@ #check leanLineComment 2

-- ===== sorry / admit =====
  theorem i : False := sorry
--@ sorry leanSorry
  theorem j : False := by admit
--@ admit leanSorry
--@ by leanKeyword
  sorryAx Foo.sorry sorry_lemma
--@ sorryAx NONE
--@ Foo.sorry NONE
--@ sorry_lemma NONE
