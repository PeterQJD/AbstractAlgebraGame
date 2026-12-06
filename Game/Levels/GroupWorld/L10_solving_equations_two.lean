import Game.Levels.GroupWorld.L09_left_cancellation

World "GroupWorld"

Level 10

Title "Solving Equations 2"

Introduction "
In this level you will show that $x = b * a⁻¹$ is a solution of the equation $x * a = b$. Together with Level 5, this shows that it is the *unique* solution.

There is an obvious route to closing the goal, but an alternative approach is to use the theorem introduced in the previous level.
"

open MySemigroup
open MyMonoid
open MyGroup

variable {G : Type} [inst : MyGroup G]

namespace MyGroup

/--
Let $G$ be a group and let $a, b, x ∈ G$. If $x = b * a⁻¹$ then $x * a = b$.
-/
Statement mul_eq_of_eq_mul_inv (a b x : G) (h : x = b * a⁻¹) : x * a = b := by
  apply mul_left_cancel x⁻¹
  nth_rewrite 2 [h]
  rewrite [mul_assoc b]
  rewrite [inv_mul]
  rewrite [mul_id]
  rfl

Conclusion "
Well done!
"

end MyGroup

NewTheorem MyGroup.mul_eq_of_eq_mul_inv
