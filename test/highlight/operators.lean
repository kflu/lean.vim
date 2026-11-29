-- Fixture: operators.
-- Assertion syntax: see test/highlight/run.vim.

  def f : Nat → Nat := fun x => x
--@ → leanOperator
--@ := leanOperator
--@ => leanOperator
  ← ↔ ∀ ∃ λ ⟨ ⟩ ¬ ∧ ∨ ≠ ≤ ≥ ∘ × ▸ ∈
--@ ← leanOperator
--@ ↔ leanOperator
--@ ∀ leanOperator
--@ ∃ leanOperator
--@ λ leanOperator
--@ ⟨ leanOperator
--@ ⟩ leanOperator
--@ ¬ leanOperator
--@ ∧ leanOperator
--@ ∨ leanOperator
--@ ≠ leanOperator
--@ ≤ leanOperator
--@ ≥ leanOperator
--@ ∘ leanOperator
--@ × leanOperator
--@ ▸ leanOperator
--@ ∈ leanOperator
  xs |>.map f <| g
--@ |> leanOperator
--@ <| leanOperator
--@ .map NONE
-- plain ASCII operators are not highlighted
  a = b + c * d - e / f : T
--@ = NONE
--@ + NONE
--@ * NONE
--@ / NONE
--@ : NONE
  ∀ x, ∃ y, x ≤ y ∧ ¬ (y = x)
--@ ∀ leanOperator
--@ , NONE
--@ ∃ leanOperator
--@ ≤ leanOperator
--@ ∧ leanOperator
--@ ¬ leanOperator
  h ▸ rfl
--@ ▸ leanOperator
--@ rfl NONE
-- operators are inert inside comments and strings
  "→ :=" -- ∀ =>
--@ → leanString
--@ := leanString
--@ ∀ leanLineComment
--@ => leanLineComment
