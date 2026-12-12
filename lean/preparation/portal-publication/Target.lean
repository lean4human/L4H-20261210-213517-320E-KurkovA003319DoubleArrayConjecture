import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Nat.Choose.Sum

def wishpool_target_prop.IndecomposablePerm (n : ℕ) : Type :=
  {p : Equiv.Perm (Fin n) //
    ∀ k : ℕ, 0 < k → k < n →
      ¬ (∀ i : Fin n, (p i).val < k ↔ i.val < k)}

def wishpool_target_prop : Prop :=
  let c (n : ℕ) : ℕ := by
    letI : Finite (wishpool_target_prop.IndecomposablePerm n) :=
      Finite.of_injective
        (Subtype.val : wishpool_target_prop.IndecomposablePerm n → Equiv.Perm (Fin n))
        Subtype.val_injective
    exact @Fintype.card (wishpool_target_prop.IndecomposablePerm n) (Fintype.ofFinite _)
  c 0 = 1 ∧ c 1 = 1 ∧
    ∀ n : ℕ, 2 ≤ n → c n = U (n - 2) 0 ∧ c n = V (n - 2) 0
where
  U : ℕ → ℕ → ℕ
    | 0, _ => 1
    | m + 1, k => (k + 2) * U m (k + 1) + ∑ j ∈ Finset.range (k + 1), U m j
  V : ℕ → ℕ → ℕ
    | 0, _ => 1
    | m + 1, k => ∑ j ∈ Finset.range (k + 2), (k + 2).choose (j + 1) * V m j
