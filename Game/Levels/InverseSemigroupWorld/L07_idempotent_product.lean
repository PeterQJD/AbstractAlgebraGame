import Game.Levels.InverseSemigroupWorld.L06_idempotent_inverse

World "InverseSemigroupWorld"

Level 7

Title "Products of Idempotents"

Introduction "
In Semigroup World you proved that a product of idempotents is an idempotent in a *commutative* semigroup. In an inverse semigroup it's true without assuming commutativity!

Here's the idea. Let $a$ and $b$ be idempotents and let $x = (a * b)⁻¹$. Then:

* $a * b = ((a * b)⁻¹)⁻¹$, by Level 2;
* $(a * b)⁻¹ = b * x * a$, by Level 6;
* $b * x * a$ is an idempotent, by Level 5, so it is its own inverse, by Level 4.

Putting these together, $a * b = b * x * a$, which is an idempotent.
"

open MySemigroup
open MyInvSemigroup

variable {S : Type} [inst : MyInvSemigroup S]

namespace MyInvSemigroup

/--
Let $S$ be an inverse semigroup and let $a, b ∈ S$ be idempotents. Then $a * b$ is an idempotent.
-/
Statement idempotent_mul (a b : S) (ha : Idempotent a) (hb : Idempotent b) : Idempotent (a * b) := by
  Hint "Start by writing `a * b` as `((a * b)⁻¹)⁻¹`: `rewrite [← inv_inv (a * b)]`."
  rewrite [← inv_inv (a * b)]
  Hint "Now replace the inner `(a * b)⁻¹` using the theorem from Level 6: `rewrite [← idempotent_inv a b (a * b)⁻¹]`. Lean will ask you to prove its hypotheses afterwards."
  rewrite [← idempotent_inv a b (a * b)⁻¹]
  Hint "The element inside the inverse is an idempotent, so it is its own inverse: `rewrite [inv_of_idempotent]`. Again, you'll need to prove the hypothesis afterwards."
  rewrite [inv_of_idempotent]
  · Hint (hidden := true) "This is the theorem from Level 5: `apply inv_prod_idempotent`."
    apply inv_prod_idempotent
    rfl
  · apply inv_prod_idempotent
    rfl
  · rfl
  · exact ha
  · exact hb

Conclusion "
Excellent! Rewriting with a theorem that has hypotheses leaves those hypotheses as new goals, which is what happened here.
"

end MyInvSemigroup

NewTheorem MyInvSemigroup.idempotent_mul
