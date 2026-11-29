-- Fixture: features intentionally NOT implemented (yet). These assertions
-- pin the *current* behavior; update them when a feature is added.
-- Assertion syntax: see test/highlight/run.vim.

-- Declaration names are not highlighted.
  def foo := 1
--@ foo NONE

-- true / false are plain identifiers.
  true false
--@ true NONE
--@ false NONE

-- `attribute [..]` arguments are not highlighted (only `@[..]` is).
  attribute [simp] foo
--@ attribute leanCommand
--@ [simp] NONE

-- Interpolated strings: the `{expr}` part is highlighted as string text.
  s!"a {x} b" def afterInterp := 1
--@ s! NONE
--@ {x} leanString
--@ def leanDecl

-- «quoted identifiers» are plain text; keywords inside them still match.
  «my name» «end»
--@ «my NONE
--@ end leanCommand

-- Tactic names are plain identifiers (left to LSP semantic tokens).
  by simp; exact h; omega
--@ simp NONE
--@ exact NONE
--@ omega NONE

-- A keyword followed by an identifier character above U+00FF that Vim
-- classes as punctuation (subscripts, letter-like symbols) still matches:
-- 'iskeyword' cannot contain code points > 255.
  forall₂_congr Typeℕ funα
--@ forall leanKeyword
--@ ₂_congr NONE
--@ Type leanSort
--@ funα NONE   Greek letters are word characters in Vim, so this is fine
