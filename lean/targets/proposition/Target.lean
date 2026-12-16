import Mathlib

def E415Realizes (n k : ℕ) (p : Equiv.Perm (Fin k)) : Prop :=
  ∃ u : ℕ, u + k < n ∧
    ∀ i j : Fin k, Nat.totient (u + i.val + 1) < Nat.totient (u + j.val + 1) ↔ p i < p j

def E415AllPatterns (n k : ℕ) : Prop :=
  ∀ p : Equiv.Perm (Fin k), E415Realizes n k p

noncomputable def E415Threshold (n : ℕ) : ℕ := by
  classical
  exact ((Finset.range n).filter (E415AllPatterns n)).sup id

noncomputable def E415TripleLog (n : ℕ) : ℝ :=
  Real.log (Real.log (Real.log (n : ℝ)))

def wishpool_target_prop : Prop :=
  ∃ c C : ℝ, 0 < c ∧ 0 ≤ C ∧
    ∃ N : ℕ, 0 < N ∧
      ∀ n : ℕ, N ≤ n → |(E415Threshold n : ℝ) - c * E415TripleLog n| ≤ C
