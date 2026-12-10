import Mathlib

/-- Five compositions of A, starting with the identity series X. -/
noncomputable def a396805FifthIterate (A : PowerSeries ℚ) : PowerSeries ℚ :=
  A.subst (A.subst (A.subst (A.subst (A.subst PowerSeries.X))))

/-- The factorial-scaled coefficients have residues 0, 1, 0 starting at index 3. -/
def wishpool_target_prop : Prop :=
  ∃ (A : PowerSeries ℚ) (a : ℕ → ℕ),
    PowerSeries.constantCoeff A = 0 ∧
    A = PowerSeries.X * (PowerSeries.exp ℚ).subst (a396805FifthIterate A) ∧
    (∀ n : ℕ, (a n : ℚ) = (n.factorial : ℚ) * PowerSeries.coeff n A) ∧
    ∀ n : ℕ, 3 ≤ n → Nat.ModEq 3 (a n) (if n % 3 = 1 then 1 else 0)
