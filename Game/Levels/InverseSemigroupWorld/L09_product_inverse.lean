import Game.Levels.InverseSemigroupWorld.L08_idempotents_commute

World "InverseSemigroupWorld"

Level 9

Title "The Inverse of a Product"

Introduction "
In this, the final level of Inverse Semigroup World, you'll prove that $(a * b)⁻¹ = b⁻¹ * a⁻¹$, just like in a group.

The proof needs the theorem from the previous level. For example,
$$a * b * (b⁻¹ * a⁻¹) * (a * b) = a * (b * b⁻¹) * (a⁻¹ * a) * b,$$
and $b * b⁻¹$ and $a⁻¹ * a$ are idempotents, so you can swap them with `idempotent_comm`.
"

open MySemigroup
open MyInvSemigroup

variable {S : Type} [inst : MyInvSemigroup S]

namespace MyInvSemigroup

/--
Let $S$ be an inverse semigroup and let $a, b ∈ S$. Then $(a * b)⁻¹ = b⁻¹ * a⁻¹$.
-/
Statement product_inv (a b : S) : (a * b)⁻¹ = b⁻¹ * a⁻¹ := by
  symm
  apply inv_unique
  · Hint "Rearrange the brackets until you can see `(b * b⁻¹) * (a⁻¹ * a)`, then swap them with `rewrite [idempotent_comm (b * b⁻¹) (a⁻¹ * a)]`."
    rewrite [← mul_assoc (a * b) b⁻¹ a⁻¹]
    rewrite [← mul_assoc (a * b * b⁻¹ * a⁻¹) a b]
    rewrite [mul_assoc a b b⁻¹]
    rewrite [mul_assoc (a * (b * b⁻¹)) a⁻¹ a]
    rewrite [mul_assoc a (b * b⁻¹) (a⁻¹ * a)]
    rewrite [idempotent_comm (b * b⁻¹) (a⁻¹ * a)]
    · rewrite [← mul_assoc a (a⁻¹ * a) (b * b⁻¹)]
      rewrite [← mul_assoc a a⁻¹ a]
      rewrite [mul_inv_mul]
      rewrite [mul_assoc a (b * b⁻¹) b]
      rewrite [mul_inv_mul]
      rfl
    · Hint (hidden := true) "You proved that `a * a⁻¹` is an idempotent in Level 3: repeat that proof."
      rewrite [Idempotent]
      rewrite [← mul_assoc]
      rewrite [mul_inv_mul]
      rfl
    · rewrite [Idempotent]
      rewrite [← mul_assoc]
      rewrite [inv_mul_inv]
      rfl
  · rewrite [← mul_assoc (b⁻¹ * a⁻¹) a b]
    rewrite [← mul_assoc (b⁻¹ * a⁻¹ * a * b) b⁻¹ a⁻¹]
    rewrite [mul_assoc b⁻¹ a⁻¹ a]
    rewrite [mul_assoc (b⁻¹ * (a⁻¹ * a)) b b⁻¹]
    rewrite [mul_assoc b⁻¹ (a⁻¹ * a) (b * b⁻¹)]
    rewrite [idempotent_comm (a⁻¹ * a) (b * b⁻¹)]
    · rewrite [← mul_assoc b⁻¹ (b * b⁻¹) (a⁻¹ * a)]
      rewrite [← mul_assoc b⁻¹ b b⁻¹]
      rewrite [inv_mul_inv]
      rewrite [mul_assoc b⁻¹ (a⁻¹ * a) a⁻¹]
      rewrite [inv_mul_inv]
      rfl
    · rewrite [Idempotent]
      rewrite [← mul_assoc]
      rewrite [inv_mul_inv]
      rfl
    · rewrite [Idempotent]
      rewrite [← mul_assoc]
      rewrite [mul_inv_mul]
      rfl

Conclusion "
Excellent work! You've completed Inverse Semigroup World.

Every group is an inverse semigroup, with the same inverse. You can prove this in the last level of Group World.

An inverse semigroup with an identity element is called an **inverse monoid**. Not every inverse monoid is a group: for example, the partial bijections of a set form an inverse monoid with many idempotents. An inverse monoid is a group exactly when its only idempotent is the identity.
"

end MyInvSemigroup

NewTheorem MyInvSemigroup.product_inv
