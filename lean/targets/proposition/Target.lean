import Mathlib

-- The rational power series for cos(√2 x).
noncomputable def a126156CosSqrtTwo : PowerSeries ℚ :=
  PowerSeries.mk fun j =>
    if Even j then ((-2 : ℚ) ^ (j / 2)) / (Nat.factorial j : ℚ) else 0

def a126156IsSourceEGF (A : PowerSeries ℚ) : Prop :=
  PowerSeries.constantCoeff A = 1 ∧ A ^ 2 * a126156CosSqrtTwo = 1

def wishpool_target_prop : Prop :=
  (∃ A : PowerSeries ℚ, a126156IsSourceEGF A) ∧
  ∀ A : PowerSeries ℚ, a126156IsSourceEGF A →
    ∀ k : ℕ, 0 < k →
      ∃ N : ℕ, ∃ p : ℕ, 0 < p ∧ p ∣ Nat.totient k ∧
        ∀ n : ℕ, N ≤ n → ∃ z : ℤ,
          (Nat.factorial (2 * (n + p)) : ℚ) * PowerSeries.coeff (2 * (n + p)) A -
            (Nat.factorial (2 * n) : ℚ) * PowerSeries.coeff (2 * n) A =
              (k : ℚ) * (z : ℚ)
