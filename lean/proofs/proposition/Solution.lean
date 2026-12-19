-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S1.Recurrence.Algebraic.IndecomposablePermutationDoubleArray

open D5.S1.Recurrence.Algebraic.IndecomposablePermutationDoubleArray in
theorem wishpool_solution : wishpool_target_prop := by
  have hU : wishpool_target_prop.U = U := by
    funext m
    induction m with
    | zero => funext k; simp only [wishpool_target_prop.U, U]
    | succ m ih =>
      funext k
      simp only [wishpool_target_prop.U, U, ih]
  have hV : wishpool_target_prop.V = V := by
    funext m
    induction m with
    | zero => funext k; simp only [wishpool_target_prop.V, V]
    | succ m ih =>
      funext k
      simp only [wishpool_target_prop.V, V, ih]
  unfold wishpool_target_prop
  rw [hU, hV]
  exact result
