import Mathlib

private abbrev hardinA235281Grid (m : ℕ) := Fin (m + 1) → Fin (m + 1) → Fin 4

/-- Every adjacent block has absolute diagonal sum difference four. -/
private def hardinA235281Legal {m : ℕ} (a : hardinA235281Grid m) : Prop :=
  ∀ (i j : Fin m),
    Int.natAbs (((a i.castSucc j.castSucc).val : ℤ) + ((a i.succ j.succ).val : ℤ) -
      (((a i.castSucc j.succ).val : ℤ) + ((a i.succ j.castSucc).val : ℤ))) = 4

/-- Count arrays by their indexed cell assignments and use integers for the signed recurrence. -/
private noncomputable def hardinA235281Count (m : ℕ) : ℤ :=
  Nat.card {a : hardinA235281Grid m // hardinA235281Legal a}

def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 1 ≤ m →
    hardinA235281Count (m + 7) =
      hardinA235281Count (m + 6) + 9 * hardinA235281Count (m + 5) -
      9 * hardinA235281Count (m + 4) - 26 * hardinA235281Count (m + 3) +
      26 * hardinA235281Count (m + 2) + 24 * hardinA235281Count (m + 1) -
      24 * hardinA235281Count m
