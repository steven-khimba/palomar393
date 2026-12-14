module

public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.NumberTheory.Primorial
public import Mathlib.Data.Nat.Prime.Factorial
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Erdős problem 393

For `n : ℕ`, let `f n` be the minimum width of a set of at least two
distinct positive integers whose product is `n!`. The problem asks whether
`f n` tends to infinity, and in particular whether width one occurs
infinitely often.
-/

@[expose] public section

open Filter
open scoped Nat

namespace Erdos393

noncomputable def f (n : ℕ) : ℕ :=
  sInf {m : ℕ | 1 ≤ m ∧ ∃ a : ℕ, ∃ s ⊆ Finset.Icc a (a + m), a ∈ s ∧ a + m ∈ s ∧
    ∏ i ∈ s, i = n !}

theorem erdos_393 : Tendsto f atTop atTop := by
  sorry

theorem finite_width_one : {n : ℕ | f n = 1}.Finite := by
  sorry

end Erdos393
