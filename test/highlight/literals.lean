-- Fixture: numbers, strings, chars, and identifiers containing quotes/digits.
-- Assertion syntax: see test/highlight/run.vim.

-- ===== numbers =====
  def n := 42
--@ 42 leanNumber
  0 7 007 1234567890 (3) -5
--@ 0 leanNumber
--@ 7 leanNumber
--@ 007 leanNumber
--@ 1234567890 leanNumber
--@ 3 leanNumber
--@ 5 leanNumber
--@ - NONE
  0x1F 0XAB 0xdeadBEEF
--@ 0x1F leanNumber
--@ 0XAB leanNumber
--@ 0xdeadBEEF leanNumber
  0b1010 0B11 0o17 0O7
--@ 0b1010 leanNumber
--@ 0B11 leanNumber
--@ 0o17 leanNumber
--@ 0O7 leanNumber
  3.14 2.5e10 1e-3 6.02E+23 0.5
--@ 3.14 leanNumber
--@ 2.5e10 leanNumber
--@ 1e-3 leanNumber
--@ 6.02E+23 leanNumber
--@ 0.5 leanNumber
-- digits inside identifiers and field projections are not numbers
  x1 foo2bar a₁ p.1 h.2.1 Fin.mk
--@ x1 NONE
--@ foo2bar NONE
--@ p.1 NONE
--@ h.2.1 NONE

-- ===== strings =====
  def s := "hello world"
--@ "hello leanString
--@ world" leanString
--@ := leanOperator
  def e := ""
--@ "" leanString
  "esc \\ \" \n \t \r \' \x41 \u03B1 end"
--@ \\ leanEscape
--@ \" leanEscape
--@ \n leanEscape
--@ \t leanEscape
--@ \r leanEscape
--@ \' leanEscape
--@ \x41 leanEscape
--@ \u03B1 leanEscape
--@ end" leanString
-- invalid escapes are plain string text
  "bad: \q \x4G \u12G"
--@ \q leanString
--@ \x4G leanString
--@ \u12G leanString
  "keywords def theorem sorry and #check and 42 are plain string text"
--@ def leanString
--@ sorry leanString
--@ #check leanString
--@ 42 leanString
  "multi-line
  string with def"
--@ def leanString
  def afterMulti := 1
--@ def leanDecl
  "string gap \
     continues" def afterGap := 1
--@ continues" leanString
--@ def leanDecl
  "ends with escaped backslash \\" def afterBackslash := 1
--@ \\ leanEscape
--@ def leanDecl
  "ends with escaped quote \"" def afterQuote := 1
--@ def leanDecl
  "unicode α → ∀" def afterUnicode := 1
--@ α leanString
--@ → leanString
--@ def leanDecl
-- raw strings: no escapes; r#"..."# may contain quotes
  r"C:\dir\n" def afterRaw := 1
--@ r"C:\dir\n" leanString
--@ def leanDecl
  r#"say "hi" \"# def afterRawHash := 1
--@ r#"say leanString
--@ "hi" leanString
--@ \"# leanString
--@ def leanDecl
  r##"a "# b"## def afterRaw2 := 1
--@ "# leanString
--@ b"## leanString
--@ def leanDecl
  r#"multi-line "raw"
  string with def"# def afterRawMulti := 1
--@ def leanString
--@ def leanDecl 2
  bar"x" r x"y"
--@ bar NONE   `r` must start a token
--@ r NONE 2

-- ===== chars =====
  'a'
--@ 'a' leanChar
  'Z' '0' ' ' '-'
--@ 'Z' leanChar
--@ '0' leanChar
--        ^^^ leanChar
--@ '-' leanChar
  '"' def afterQuoteChar := 1
--@ '"' leanChar
--@ def leanDecl
  'α' '→' '⟨'
--@ 'α' leanChar
--@ '→' leanChar
--@ '⟨' leanChar
  '\\'
--^ leanChar
-- ^^ leanEscape
--   ^ leanChar
  '\''
--^ leanChar
-- ^^ leanEscape
--   ^ leanChar
  '\n' '\t' '\x41' '\u03B1'
--@ \n leanEscape
--@ \t leanEscape
--@ \x41 leanEscape
--@ \u03B1 leanEscape

-- ===== identifiers with primes are not char literals =====
  x' h' f'' a'b h'.symm
--@ x' NONE
--@ h' NONE
--@ f'' NONE
--@ a'b NONE
--@ h'.symm NONE
  f' x' (y') ⟨z'⟩
--@ f' NONE
--@ x' NONE
--@ (y') NONE
--@ ⟨z'⟩ !leanChar
  α' β' a₁' Foo.bar'
--@ α' NONE
--@ β' NONE
--@ a₁' NONE
--@ Foo.bar' NONE
  xs[i]'h
--@ ]'h NONE   `]'` is a Lean token (getElem with proof), not a char literal
  b[i]'h' = m[a]'(mem h') ∧ (t.f k)[(k')]'h' = v
--@ ]'h' NONE
--@ ]'(mem NONE
--@ h') NONE
--@ ]'h' NONE 2
  xs[i]'a' and xs[i] 'a'
--@ ]'a' NONE
--@ 'a' leanChar 2   after a space it is a char literal again
  α ×' β ×'b' 
--@ ×' !leanChar   `×'` is a Lean token (PProd), not a char literal
--@ 'b' !leanChar
