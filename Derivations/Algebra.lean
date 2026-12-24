module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring

namespace Derivations

/-- How much does the square change when we add `h` to `x`? -/
public theorem square_increment (x h : ℝ) :
    (x + h) ^ 2 - x ^ 2 = 2 * x * h + h ^ 2 := by
  calc
    (x + h) ^ 2 - x ^ 2 = (x + h + x) * (x + h - x) := sq_sub_sq _ _
    _ = (2 * x + h) * h := by ring
    _ = 2 * x * h + h ^ 2 := by ring

end Derivations
