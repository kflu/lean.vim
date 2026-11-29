/-
Fixture: realistic Lean 4 code.
Assertion syntax: see test/highlight/run.vim.
-/
import Std.Data.HashMap
--@ import leanCommand
--@ Std.Data.HashMap NONE

namespace Demo
--@ namespace leanCommand
--@ Demo NONE

open Nat in
--@ open leanCommand
--@ in leanKeyword

universe u v
--@ universe leanCommand

variable {α : Type u} [Inhabited α]
--@ variable leanCommand
--@ Type leanSort

/-- A point in the plane. -/
structure Point (α : Type u) extends Inhabited α where
--@ structure leanDecl
--@ Point NONE
--@ extends leanCommand
--@ where leanCommand
  x : α
  y : α
  deriving Repr
--@ deriving leanCommand

inductive Tree (α : Type u) : Type u where
--@ inductive leanDecl
--@ Type leanSort 2
  | leaf : Tree α
  | node : Tree α → α → Tree α → Tree α
--@ → leanOperator

class Shape (σ : Type) where
--@ class leanDecl
  area : σ → Float

instance : Shape (Point Float) where
--@ instance leanDecl
  area p := p.x * p.y
--@ := leanOperator

private def Tree.size : Tree α → Nat
--@ private leanModifier
--@ def leanDecl
--@ Tree.size NONE
  | .leaf => 0
--@ .leaf NONE
--@ => leanOperator
--@ 0 leanNumber
  | .node l _ r => l.size + 1 + r.size
--@ l.size NONE

theorem Tree.size_leaf : (Tree.leaf : Tree α).size = 0 := by
--@ theorem leanDecl
--@ by leanKeyword
  simp [Tree.size]
--@ simp NONE   tactic names are not highlighted
  exact rfl

@[simp] protected theorem add_comm' (a b : Nat) : a + b = b + a := by
--@ @[simp] leanAttribute
--@ protected leanModifier
--@ add_comm' NONE
  induction a with
--@ with leanKeyword
  | zero => simp
  | succ n ih => omega

noncomputable def choose (h : ∃ x : α, True) : α := Classical.choose h
--@ noncomputable leanModifier
--@ ∃ leanOperator

partial def loop (n : Nat) : IO Unit := do
--@ partial leanModifier
--@ do leanKeyword
  let mut acc := 0
--@ let leanKeyword
--@ mut leanKeyword
  for i in [0:n] do
--@ for leanKeyword
--@ in leanKeyword
--@ do leanKeyword
    if i % 2 == 0 then
--@ if leanKeyword
--@ then leanKeyword
      acc := acc + i
    else
--@ else leanKeyword
      continue
--@ continue leanKeyword
  unless acc > 0 do
--@ unless leanKeyword
    return
--@ return leanKeyword
  try
--@ try leanKeyword
    IO.println s!"acc = {acc}"
--@ "acc leanString
  catch e =>
--@ catch leanKeyword
    throw e
  finally
--@ finally leanKeyword
    pure ()

def fib : Nat → Nat
  | 0 | 1 => 1
  | n + 2 => fib n + fib (n + 1)
termination_by n => n
--@ termination_by leanKeyword
decreasing_by all_goals omega
--@ decreasing_by leanKeyword

example : 2 + 2 = 4 := by decide
--@ example leanDecl
--@ by leanKeyword

theorem foo (h : a = b) : b = a :=
  have h' : a = b := h
--@ have leanKeyword
--@ h' NONE
  show b = a from h'.symm
--@ show leanKeyword
--@ from leanKeyword

def g (n : Nat) : Nat :=
  match n with
--@ match leanKeyword
--@ with leanKeyword
  | 0 => fun x => x
--@ fun leanKeyword
  | _ => calc n = n := rfl
--@ calc leanKeyword

set_option maxHeartbeats 400000 in
--@ set_option leanCommand
--@ 400000 leanNumber
--@ in leanKeyword
theorem big : True := trivial

section Inner
--@ section leanCommand
end Inner
--@ end leanCommand

macro "my_tac" : tactic => `(tactic| simp)
--@ macro leanCommand
--@ "my_tac" leanString

syntax "foo" term : term
--@ syntax leanCommand

end Demo
--@ end leanCommand
