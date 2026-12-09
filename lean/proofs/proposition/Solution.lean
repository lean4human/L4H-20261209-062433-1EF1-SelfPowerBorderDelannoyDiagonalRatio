-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Combinatorics.Delannoy.GrauOllerMarcenVaronaPowerBorderGrowth

open D5.S3.Combinatorics.Delannoy.GrauOllerMarcenVaronaFactorialBorderGrowth (f) in
private theorem powerBorderDelannoy_eq_upstream (m n : ℕ) :
    powerBorderDelannoy m n = f (fun k : ℕ => k ^ k) m n := by
  induction m generalizing n with
  | zero => simp only [powerBorderDelannoy, f]
  | succ m previousRow =>
    induction n with
    | zero => simp only [powerBorderDelannoy, f]
    | succ n previousColumn =>
      simp only [powerBorderDelannoy, f, previousRow, previousColumn]

open D5.S3.Combinatorics.Delannoy.GrauOllerMarcenVaronaPowerBorderGrowth in
theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, claimPower, powerBorderDelannoy_eq_upstream] using result
