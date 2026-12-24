module

public import Derivations.Algebra
import Mathlib.Tactic.Ring

/-!
# Motion in one dimension

Assume constant acceleration `a` for a time interval `t`. The velocities `u`
and `v` and the displacement `s` are signed quantities along the same axis.
The two equations of motion are hypotheses, with all values in consistent units.
-/

namespace Derivations.Mechanics

/-- Eliminate time without dividing by acceleration, so the proof also covers `a = 0`. -/
public theorem eliminate_time {u v a t s : ℝ}
    (hvel : v = u + a * t)
    (hdisp : s = u * t + a * t ^ 2 / 2) :
    v ^ 2 - u ^ 2 = 2 * a * s := by
  calc
    v ^ 2 - u ^ 2 = (u + a * t) ^ 2 - u ^ 2 := by rw [hvel]
    _ = 2 * u * (a * t) + (a * t) ^ 2 := square_increment u (a * t)
    _ = 2 * a * (u * t + a * t ^ 2 / 2) := by ring
    _ = 2 * a * s := by rw [hdisp]

/-- With constant net force `F = m a`, the work done equals the change in kinetic energy. -/
public theorem work_energy {m F u v a t s : ℝ}
    (hforce : F = m * a)
    (hvel : v = u + a * t)
    (hdisp : s = u * t + a * t ^ 2 / 2) :
    F * s = m * v ^ 2 / 2 - m * u ^ 2 / 2 := by
  calc
    F * s = (m * a) * s := by rw [hforce]
    _ = m * (2 * a * s) / 2 := by ring
    _ = m * (v ^ 2 - u ^ 2) / 2 := by rw [eliminate_time hvel hdisp]
    _ = m * v ^ 2 / 2 - m * u ^ 2 / 2 := by ring

end Derivations.Mechanics
