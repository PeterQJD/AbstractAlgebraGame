import Game.Levels.SemigroupWorld
import Game.Levels.InverseSemigroupWorld.L05_inverse_product_idempotent

World "InverseSemigroupWorld"

Level 6

Title "Idempotent Inverse"

Introduction "
In the previous level you proved that $b * x * a$ is an idempotent if $x = (a * b)⁻¹$.

Here, you will show that if $a$ and $b$ are both idempotents, then $b * x * a$ is the inverse of $a * b$: that is, $b * x * a = (a * b)⁻¹$.

Use `apply inv_unique` to get the two equations that say $b * x * a$ is an inverse of $a * b$. Proving them is a fairly tricky exercise in rearranging brackets with `mul_assoc`.
"

open MySemigroup
open MyInvSemigroup

variable {S : Type} [inst : MyInvSemigroup S]

namespace MyInvSemigroup

/--
Let $S$ be an inverse semigroup and let $a, b ∈ S$ be idempotents. Let $x = (a * b)⁻¹$. Then $b * x * a = (a * b)⁻¹$.
-/
Statement idempotent_inv (a b x : S) (h : x = (a * b)⁻¹) (ha : Idempotent a) (hb : Idempotent b) : b * x * a = (a * b)⁻¹ := by
  apply inv_unique
  · Hint (hidden := true) "Use `ha` and `hb` to remove the repeated `a` and `b`, then `h` and `mul_inv_mul`."
    nth_rewrite 1 [mul_assoc a]
    rewrite [mul_assoc b]
    rewrite [← mul_assoc b]
    rewrite [hb]
    nth_rewrite 1 [← mul_assoc a]
    rewrite [mul_assoc]
    rewrite [mul_assoc x]
    rewrite [← mul_assoc a]
    rewrite [ha]
    rewrite [← mul_assoc (a * b)]
    rewrite [h]
    rewrite [mul_inv_mul]
    rfl
  · Hint (hidden := true) "Start with `rewrite [← mul_assoc (b * x * a) a b]` to bring `a * a` together. The theorem from the previous level will help at the end."
    rewrite [← mul_assoc (b * x * a) a b]
    nth_rewrite 1 [mul_assoc b]
    rewrite [mul_assoc b]
    rewrite [mul_assoc x]
    rewrite [ha]
    rewrite [mul_assoc]
    nth_rewrite 2 [mul_assoc b]
    nth_rewrite 2 [← mul_assoc b]
    rewrite [hb]
    nth_rewrite 1 [← mul_assoc b]
    nth_rewrite 1 [← mul_assoc b]
    rewrite [inv_prod_idempotent]
    rfl
    exact h

Conclusion "
Excellent work! That was the trickiest rearrangement in this world.

Next, you'll use this result to show that a product of idempotents is an idempotent.
"

end MyInvSemigroup

NewTheorem MyInvSemigroup.idempotent_inv
