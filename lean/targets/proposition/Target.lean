import Mathlib

/-- At least one of the next k integers has a prime divisor above the threshold. -/
def erdos1201HasLargePrimeFactor (ε : ℝ) (k n : ℕ) : Prop :=
  ∃ i : ℕ, 1 ≤ i ∧ i ≤ k ∧
    ∃ p : ℕ, Nat.Prime p ∧ p ∣ n + i ∧ (p : ℝ) > Real.rpow (n : ℝ) (1 - ε)

/-- The proportion of positive starting integers at most N satisfying the condition. -/
noncomputable def erdos1201Proportion (ε : ℝ) (k N : ℕ) : ℝ := by
  classical
  exact (((Finset.Icc 1 N).filter (erdos1201HasLargePrimeFactor ε k)).card : ℝ) /
    (N : ℝ)

def wishpool_target_prop : Prop :=
  ∀ (ε η : ℝ), 0 < ε → 0 < η →
    ∃ k : ℕ, 0 < k ∧
      ((1 - η : ℝ) : EReal) <
        Filter.atTop.liminf (fun N : ℕ => (erdos1201Proportion ε k N : EReal))
