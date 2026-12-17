import Mathlib

def wishpool_target_prop : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ r : ℕ, 2 ≤ r →
    ∀ (n : ℕ) (H : Finset (Finset (Fin n))),
      let colorable (k : ℕ) : Prop :=
        ∃ color : Fin n → Fin k, ∀ e ∈ H, ∃ x ∈ e, ∃ y ∈ e, color x ≠ color y
      (∀ e ∈ H, e.card = r) →
      (∀ e ∈ H, ∀ f ∈ H, e ≠ f → (e ∩ f).Nonempty) →
      (colorable 3 ∧ ¬ colorable 2) →
      ((H.biUnion id).card : ℝ) ≤ C * (r : ℝ) ^ 2
