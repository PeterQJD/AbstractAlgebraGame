import Game.Metadata
import Game.Custom.MyStructures.Definitions
import Game.Doc.Theorems
import Game.Doc.Tactics
import Game.Doc.Definitions


World "InverseSemigroupWorld"

Level 1

Title "Inverses"

Introduction "
In an inverse semigroup $S$ every element has a unique inverse. This means that for all $a ∈ S$ there exists $a⁻¹ ∈ S$ such that $a * a⁻¹ * a = a$ and $a⁻¹ * a * a⁻¹ = a⁻¹$.

The first of these identities is called `mul_inv_mul` and the second is called `inv_mul_inv`.

The third axiom, `inv_unique`, says that $a⁻¹$ is the *only* element with this property: if $b ∈ S$ satisfies $a * b * a = a$ and $b * a * b = b$, then $b = a⁻¹$. Together with `mul_assoc`, these are the axioms of an inverse semigroup.

Try out the first two axioms! You'll need `inv_unique` in the next level.
"

open MyInvSemigroup

NewDefinition MyInvSemigroup

NewTheorem MyInvSemigroup.mul_inv_mul MyInvSemigroup.inv_mul_inv MyInvSemigroup.inv_unique

variable {S : Type} [inst : MyInvSemigroup S]

/--
Let $S$ be an inverse semigroup. Then for all $a ∈ S$, $a * a⁻¹ * a = a$ and $a⁻¹ * a * a⁻¹ = a⁻¹$.
-/
Statement (a : S) : a * a⁻¹ * a = a ∧ a⁻¹ * a * a⁻¹ = a⁻¹ := by
  constructor
  · rewrite [mul_inv_mul]
    rfl
  · rewrite [inv_mul_inv]
    rfl

Conclusion "
Good job!

Without `inv_unique`, the first two axioms describe a *regular* semigroup in which each element comes with a chosen inverse. Regular semigroups can have elements with many inverses, and then several of the results in this world are false.
"
