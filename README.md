# Lean proof template

Write a mathematical derivation as a chain of equalities and let Lean 4 check
each step. This project uses [Mathlib](https://leanprover-community.github.io/mathlib4_docs/)
and pins both Lean and Mathlib to **v4.37.1**.

## Start a project

1. Select **Use this template → Create a new repository** on GitHub.
2. Clone your new repository and open its root folder. Install
   [Lean via Elan](https://lean-lang.org/install/) if you don't have it yet.
3. Run the following commands in the project folder. The first downloads
   precompiled dependencies for the modules you use. The second checks every
   Lean file under `Derivations/`.

```sh
lake exe cache get 'Derivations.*'
lake build --wfail
```

In VS Code, install the recommended **Lean 4** extension. Open
[`Derivations/Mechanics.lean`](Derivations/Mechanics.lean) and place your cursor
on a line of a proof to see the hypotheses and goal in the Lean Infoview.

## Follow a derivation

Start with the change in a square, $(x+h)^2-x^2=2xh+h^2$, proved in
[`Algebra.lean`](Derivations/Algebra.lean). For motion along one axis, assume
constant acceleration and write $v=u+at$ and $s=ut+at^2/2$.

Substituting $x=u$ and $h=at$ eliminates time without dividing by $a$.

$$
v^2-u^2 = (u+at)^2-u^2 = 2u(at)+(at)^2 = 2a(ut+at^2/2) = 2as.
$$

[`Mechanics.lean`](Derivations/Mechanics.lean) checks this calculation in
`eliminate_time`, then uses it with $F=ma$ to prove the work–energy relation
$Fs=mv^2/2-mu^2/2$ in `work_energy`.

Each line of a `calc` block gives a new expression and a justification.
The underscore stands for the previous expression. Use `rw` to substitute
an equality, a theorem name to reuse a result, or `ring` to check polynomial algebra.

## Add your own result

Create `Derivations/Step.lean`. This example specializes the algebra proof to a
step of one. Try replacing the step with two and updating the right-hand side.

```lean
module

public import Derivations.Algebra
import Mathlib.Tactic.Ring

namespace Derivations

public theorem square_step (x : ℝ) : (x + 1) ^ 2 - x ^ 2 = 2 * x + 1 := by
  calc
    (x + 1) ^ 2 - x ^ 2 = 2 * x * 1 + 1 ^ 2 := square_increment x 1
    _ = 2 * x + 1 := by ring

end Derivations
```

Run `lake build Derivations.Step` to check just this module and its imports.
Add `public import Derivations.Step` to [`Derivations.lean`](Derivations.lean)
to make the result available to anyone who imports `Derivations`.

The [GitHub Actions workflow](.github/workflows/lean.yml) runs the same two
setup and build commands on pushes and pull requests. It checks new files
even before you add them to the root module. The `--wfail` flag makes warnings,
including unfinished proofs marked with `sorry`, fail the build.
