-- Fixture: comments. Assertion syntax: see test/highlight/run.vim.
-- <- leanLineComment

-- a line comment with def, theorem and "a string"
--@ -- leanLineComment
--@ def leanLineComment
--@ theorem leanLineComment
--@ "a leanLineComment
  def x := 1 -- trailing comment
--@ def leanDecl
--@ 1 leanNumber
--@ -- leanLineComment
--@ trailing leanLineComment
  def y := 2 --no space after dashes
--@ --no leanLineComment
--@ def leanDecl

-- TODO: todo words FIXME XXX NOTE are highlighted; lowercase todo is not
--@ TODO leanTodo
--@ FIXME leanTodo
--@ XXX leanTodo
--@ NOTE leanTodo
--@ todo leanLineComment 2
--@ words leanLineComment

/- block comment with def -/ def z := 3
--@ /- leanBlockComment
--@ def leanBlockComment
--@ -/ leanBlockComment
--@ def leanDecl 2
--@ z NONE

/- outer /- inner /- innermost -/ inner again -/ outer again -/ def w := 4
--@ outer leanBlockComment
--@ inner leanBlockComment
--@ innermost leanBlockComment
--@ again leanBlockComment
--@ again leanBlockComment 2
--@ def leanDecl

/- multi-line
   block comment with theorem and "quote
   TODO inside block
--@ TODO leanTodo
--@ inside leanBlockComment
-/
  theorem t : True := trivial
--@ theorem leanDecl
--@ : NONE

/- a -- line comment marker does not hide the end -/ def v := 5
--@ def leanDecl
--@ line leanBlockComment

-- a line comment cannot open a block: /- not a block
  def u := 6
--@ def leanDecl

/-- A doc comment with def and `code`. -/
--@ /-- leanDocComment
--@ def leanDocComment
--@ `code` leanDocComment
--@ -/ leanDocComment
  def documented := 7
--@ def leanDecl

/-- doc /- nested block -/ doc again -/ def afterDoc := 8
--@ nested leanBlockComment
--@ again leanDocComment
--@ def leanDecl

/-- FIXME in a doc comment -/
--@ FIXME leanTodo
--@ in leanDocComment

/-!
# Module doc
Code samples are not highlighted:
  def foo := "bar"
--@ def leanDocComment
--@ "bar" leanDocComment
-/
  def afterModDoc := 9
--@ def leanDecl

/-! One-line module doc. -/ def afterModDoc2 := 10
--@ /-! leanDocComment
--@ def leanDecl

/--
Multi-line doc comment
with an inline /- nested -/ block.
--@ nested leanBlockComment
--@ block leanDocComment
-/
  instance : Inhabited Nat := ⟨0⟩
--@ instance leanDecl

  def s := "-- not /- a comment"
--@ -- leanString
--@ /- leanString
  def afterString := 11
--@ def leanDecl

  def c := '-' -- comment after a char literal
--@ '-' leanChar
--@ -- leanLineComment

/- block comment ending the line -/
  def afterBlock := 12
--@ def leanDecl
