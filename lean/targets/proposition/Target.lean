import Mathlib.Analysis.SpecialFunctions.Exp

/-- The unit-weight Delannoy array with self-power values on both axes. -/
def powerBorderDelannoy : ℕ → ℕ → ℕ
  | 0, n => n ^ n
  | m + 1, 0 => (m + 1) ^ (m + 1)
  | m + 1, n + 1 =>
      powerBorderDelannoy m (n + 1) + powerBorderDelannoy (m + 1) n +
        powerBorderDelannoy m n

open scoped Topology in
def wishpool_target_prop : Prop :=
  Filter.Tendsto
    (fun n : ℕ =>
      (powerBorderDelannoy (n + 1) (n + 1) : ℝ) / (powerBorderDelannoy n n : ℝ) -
        Real.exp 1 * ((n : ℝ) + 1 / 2))
    Filter.atTop (𝓝 0)
