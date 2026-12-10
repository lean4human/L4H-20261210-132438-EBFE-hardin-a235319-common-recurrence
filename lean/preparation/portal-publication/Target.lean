import Mathlib

abbrev HardinA235319Grid (M n k : ℕ) := Fin (n + 1) × Fin (k + 1) → Fin (M + 1)

def hardinA235319Legal {M n k : ℕ} (S : ℕ) (a : HardinA235319Grid M n k) : Prop :=
  ∀ (r : Fin n) (c : Fin k),
    Int.natAbs (((a (r.castSucc, c.castSucc)).val : ℤ) + ((a (r.succ, c.succ)).val : ℤ) -
      (((a (r.castSucc, c.succ)).val : ℤ) + ((a (r.succ, c.castSucc)).val : ℤ))) = S

noncomputable def hardinA235319Count (M S n k : ℕ) : ℕ := Nat.card {a : HardinA235319Grid M n k // hardinA235319Legal S a}

def wishpool_target_prop : Prop :=
  ∀ (n k : ℕ), 0 < n → 0 < k →
    ((hardinA235319Count 6 7 (n + 18) k : ℤ) =
      4 * (hardinA235319Count 6 7 (n + 17) k : ℤ) + 47 * (hardinA235319Count 6 7 (n + 16) k : ℤ) - 200 * (hardinA235319Count 6 7 (n + 15) k : ℤ)
      - 901 * (hardinA235319Count 6 7 (n + 14) k : ℤ) + 4204 * (hardinA235319Count 6 7 (n + 13) k : ℤ) + 8957 * (hardinA235319Count 6 7 (n + 12) k : ℤ)
      - 48440 * (hardinA235319Count 6 7 (n + 11) k : ℤ) - 47194 * (hardinA235319Count 6 7 (n + 10) k : ℤ) + 334096 * (hardinA235319Count 6 7 (n + 9) k : ℤ)
      + 101948 * (hardinA235319Count 6 7 (n + 8) k : ℤ) - 1410080 * (hardinA235319Count 6 7 (n + 7) k : ℤ) + 170136 * (hardinA235319Count 6 7 (n + 6) k : ℤ)
      + 3549696 * (hardinA235319Count 6 7 (n + 5) k : ℤ) - 1446912 * (hardinA235319Count 6 7 (n + 4) k : ℤ) - 4861440 * (hardinA235319Count 6 7 (n + 3) k : ℤ)
      + 2954880 * (hardinA235319Count 6 7 (n + 2) k : ℤ) + 2764800 * (hardinA235319Count 6 7 (n + 1) k : ℤ) - 2073600 * (hardinA235319Count 6 7 n k : ℤ)) ∧
    ((hardinA235319Count 6 7 n (k + 18) : ℤ) =
      4 * (hardinA235319Count 6 7 n (k + 17) : ℤ) + 47 * (hardinA235319Count 6 7 n (k + 16) : ℤ) - 200 * (hardinA235319Count 6 7 n (k + 15) : ℤ)
      - 901 * (hardinA235319Count 6 7 n (k + 14) : ℤ) + 4204 * (hardinA235319Count 6 7 n (k + 13) : ℤ) + 8957 * (hardinA235319Count 6 7 n (k + 12) : ℤ)
      - 48440 * (hardinA235319Count 6 7 n (k + 11) : ℤ) - 47194 * (hardinA235319Count 6 7 n (k + 10) : ℤ) + 334096 * (hardinA235319Count 6 7 n (k + 9) : ℤ)
      + 101948 * (hardinA235319Count 6 7 n (k + 8) : ℤ) - 1410080 * (hardinA235319Count 6 7 n (k + 7) : ℤ) + 170136 * (hardinA235319Count 6 7 n (k + 6) : ℤ)
      + 3549696 * (hardinA235319Count 6 7 n (k + 5) : ℤ) - 1446912 * (hardinA235319Count 6 7 n (k + 4) : ℤ) - 4861440 * (hardinA235319Count 6 7 n (k + 3) : ℤ)
      + 2954880 * (hardinA235319Count 6 7 n (k + 2) : ℤ) + 2764800 * (hardinA235319Count 6 7 n (k + 1) : ℤ) - 2073600 * (hardinA235319Count 6 7 n k : ℤ))
