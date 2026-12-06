import Game.Levels.GroupWorld.L11_comm

World "GroupWorld"

Level 12

Title "Groups Are Inverse Semigroups"

Introduction "
An **inverse semigroup** is a semigroup $S$ in which every element $a$ has exactly one inverse $a⁻¹$: an element with $a * a⁻¹ * a = a$ and $a⁻¹ * a * a⁻¹ = a⁻¹$. (You can explore inverse semigroups in Inverse Semigroup World.)

In this, the final level of Group World, you'll prove that every group is an inverse semigroup, with the same inverse. That is, for all $a ∈ G$:

1. $a * a⁻¹ * a = a$,
2. $a⁻¹ * a * a⁻¹ = a⁻¹$, and
3. if $b ∈ G$ satisfies $a * b * a = a$ and $b * a * b = b$, then $b = a⁻¹$.

Use `constructor` to split the goal.
"

open MySemigroup
open MyMonoid
open MyGroup

variable {G : Type} [inst : MyGroup G]

/--
Let $G$ be a group. Then $G$ is an inverse semigroup: for all $a ∈ G$, $a * a⁻¹ * a = a$, $a⁻¹ * a * a⁻¹ = a⁻¹$, and $a⁻¹$ is the only element $b ∈ G$ with $a * b * a = a$ and $b * a * b = b$.
-/
Statement (a : G) :
    a * a⁻¹ * a = a ∧ a⁻¹ * a * a⁻¹ = a⁻¹ ∧ ∀ b : G, a * b * a = a → b * a * b = b → b = a⁻¹ := by
  constructor
  · rewrite [mul_inv]
    rewrite [id_mul]
    rfl
  constructor
  · rewrite [inv_mul]
    rewrite [id_mul]
    rfl
  Hint "Introduce `b` and the two hypotheses with `intro b h1 h2`."
  intro b h1 h2
  Hint (hidden := true) "Level 7 proves goals of the form `b = a⁻¹`: `apply inv_eq_of_mul_eq_id`."
  apply inv_eq_of_mul_eq_id
  Hint (hidden := true) "`a * b` acts as a left identity on `a`, by `h1`. Level 4 says what that means: `apply mul_left_eq_self`."
  apply mul_left_eq_self
  exact h1

Conclusion "
Excellent work! You've completed Group World.

Notice that you never used `h2`: in a group, $a * b * a = a$ on its own already forces $b = a⁻¹$.

The converse is false: an inverse semigroup with an identity element (an **inverse monoid**) need not be a group. An inverse monoid is a group exactly when its only idempotent is the identity.
"
