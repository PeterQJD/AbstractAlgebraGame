import Game.Levels.InverseSemigroupWorld.L01_inverses

World "InverseSemigroupWorld"

Level 2

Title "The Inverse of an Inverse"

Introduction "
In this level you'll prove that $(a⁻¹)⁻¹ = a$, using the uniqueness axiom `inv_unique`.

`inv_unique` concludes `b = a⁻¹`, so it can prove a goal of the form `b = a⁻¹` once you have shown that $a * b * a = a$ and $b * a * b = b$. That is a job for the `apply` tactic.
"

open MyInvSemigroup

variable {S : Type} [inst : MyInvSemigroup S]

namespace MyInvSemigroup

/--
Let $S$ be an inverse semigroup and let $a ∈ S$. Then $(a⁻¹)⁻¹ = a$.
-/
Statement inv_inv (a : S) : a⁻¹⁻¹ = a := by
  Hint "The goal has the form `a⁻¹⁻¹ = a`, but `inv_unique` proves goals of the form `b = a⁻¹`. Try `symm` first."
  symm
  Hint "Now `apply inv_unique` turns the goal into the two equations that say `a` is an inverse of `a⁻¹`."
  apply inv_unique
  · Hint (hidden := true) "This is one of the axioms."
    rewrite [inv_mul_inv]
    rfl
  · rewrite [mul_inv_mul]
    rfl

Conclusion "
Well done! In other words, $a$ is the inverse of $a⁻¹$: the two axioms for $a⁻¹$ are exactly the two equations that say $a$ is an inverse of $a⁻¹$.
"

end MyInvSemigroup

NewTheorem MyInvSemigroup.inv_inv
