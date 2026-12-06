import Game.Levels.InverseSemigroupWorld.L03_idempotents

World "InverseSemigroupWorld"

Level 4

Title "Idempotents Are Their Own Inverses"

Introduction "
In this level you'll show that if $e$ is an idempotent, then $e⁻¹ = e$.

As in Level 2, the idea is to show that $e$ satisfies the two equations that characterise the inverse of $e$, and then use `inv_unique`.
"

open MySemigroup
open MyInvSemigroup

variable {S : Type} [inst : MyInvSemigroup S]

namespace MyInvSemigroup

/--
Let $S$ be an inverse semigroup and let $e ∈ S$ be an idempotent. Then $e⁻¹ = e$.
-/
Statement inv_of_idempotent (e : S) (h : Idempotent e) : e⁻¹ = e := by
  Hint (hidden := true) "`rewrite [Idempotent] at h` turns `h` into an equation you can rewrite with."
  rewrite [Idempotent] at h
  symm
  apply inv_unique
  · Hint (hidden := true) "Use `h` twice."
    rewrite [h]
    rewrite [h]
    rfl
  · rewrite [h]
    rewrite [h]
    rfl

Conclusion "
Nice! Combined with Level 3, this shows that $(a * a⁻¹)⁻¹ = a * a⁻¹$ for every $a ∈ S$.
"

end MyInvSemigroup

NewTheorem MyInvSemigroup.inv_of_idempotent
