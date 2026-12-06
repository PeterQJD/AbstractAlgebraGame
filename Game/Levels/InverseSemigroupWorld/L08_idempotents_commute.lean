import Game.Levels.InverseSemigroupWorld.L07_idempotent_product

World "InverseSemigroupWorld"

Level 8

Title "Idempotents Commute"

Introduction "
This is the key theorem about inverse semigroups: any two idempotents commute.

Let $a$ and $b$ be idempotents. By the previous level, $a * b$ is an idempotent, so by Level 4 it is its own inverse. So it's enough to show that $b * a$ is *also* an inverse of $a * b$, and then `inv_unique` does the rest.
"

open MySemigroup
open MyInvSemigroup

variable {S : Type} [inst : MyInvSemigroup S]

namespace MyInvSemigroup

/--
Let $S$ be an inverse semigroup and let $a, b ∈ S$ be idempotents. Then $a * b = b * a$.
-/
Statement idempotent_comm (a b : S) (ha : Idempotent a) (hb : Idempotent b) : a * b = b * a := by
  Hint "First replace the `a * b` on the left with its inverse: `nth_rewrite 1 [← inv_of_idempotent (a * b)]`."
  nth_rewrite 1 [← inv_of_idempotent (a * b)]
  Hint "Now the goal has the form `(a * b)⁻¹ = b * a`. After `symm`, you can `apply inv_unique`."
  symm
  apply inv_unique
  · Hint (hidden := true) "`rewrite [Idempotent] at ha hb` lets you use `ha` and `hb` to remove `a * a` and `b * b`. Rearrange the brackets with `mul_assoc` until they appear."
    rewrite [Idempotent] at ha hb
    rewrite [← mul_assoc (a * b) b a]
    rewrite [mul_assoc a b b]
    rewrite [hb]
    rewrite [← mul_assoc (a * b * a) a b]
    rewrite [mul_assoc (a * b) a a]
    rewrite [ha]
    Hint (hidden := true) "The goal says that `a * b` is an idempotent, up to brackets. Level 7 helps."
    rewrite [mul_assoc (a * b) a b]
    exact idempotent_mul a b ha hb
  · rewrite [Idempotent] at ha hb
    rewrite [← mul_assoc (b * a) a b]
    rewrite [mul_assoc b a a]
    rewrite [ha]
    rewrite [← mul_assoc (b * a * b) b a]
    rewrite [mul_assoc (b * a) b b]
    rewrite [hb]
    rewrite [mul_assoc (b * a) b a]
    exact idempotent_mul b a hb ha
  · Hint (hidden := true) "This is the hypothesis of `inv_of_idempotent`: Level 7 proves it."
    exact idempotent_mul a b ha hb

Conclusion "
Brilliant! This is one of the most important facts about inverse semigroups. In fact, a semigroup in which every element has *some* inverse is an inverse semigroup *exactly* when its idempotents commute.
"

end MyInvSemigroup

NewTheorem MyInvSemigroup.idempotent_comm
