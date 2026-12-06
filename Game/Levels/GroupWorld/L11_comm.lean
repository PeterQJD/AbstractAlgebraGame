import Game.Levels.GroupWorld.L10_solving_equations_two

World "GroupWorld"

Level 11

Title "Commutativity"

Introduction "
In this level you will prove that if, for all $x ∈ G$, $x * x = e$ then $G$ is a commutative group.
"

open MySemigroup
open MyMonoid
open MyGroup

NewDefinition MyCommGroup

variable {G : Type} [inst : MyGroup G]

namespace MyGroup

/--
Let $G$ be a group. If, for all $x ∈ G$, $x * x = e$ then $G$ is a commutative group.
-/
Statement mul_comm_of_sq_eq_id {a b : G} (h : ∀ x : G, x * x = e) : a * b = b * a := by
  nth_rewrite 1 [← mul_id b]
  nth_rewrite 1 [← mul_id a]
  nth_rewrite 1 [← mul_inv a]
  nth_rewrite 2 [← mul_assoc]
  nth_rewrite 1 [h, id_mul]
  nth_rewrite 1 [← mul_inv b]
  nth_rewrite 2 [← mul_assoc]
  nth_rewrite 1 [h, id_mul]
  rewrite [← product_inv]
  symm
  apply inv_eq_of_mul_eq_id
  rewrite [h]
  rfl

Conclusion "
Well done! Such a group $G$ is therefore a **commutative group**.
"

end MyGroup

NewTheorem MyGroup.mul_comm_of_sq_eq_id
