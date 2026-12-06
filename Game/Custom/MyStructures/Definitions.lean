universe u

class MySemigroup (S : Type u) extends Mul S where
  mul_assoc (a b c : S): a * b * c = a * (b * c)

namespace MySemigroup

def Idempotent {S : Type u} [MySemigroup S] (x : S) :  Prop := x * x = x

end MySemigroup

class MyCommSemigroup (S : Type u) extends MySemigroup S where
  mul_comm (a b : S) : a * b = b * a

class MyInvSemigroup (I : Type u) extends MySemigroup I, Inv I where
  mul_inv_mul (a : I) : a * a⁻¹ * a = a
  inv_mul_inv (a : I) : a⁻¹ * a * a⁻¹ = a⁻¹
  /-- `a⁻¹` is the only element `b` with `a * b * a = a` and `b * a * b = b`. Without this,
  the axioms describe a regular semigroup with a chosen inverse, not an inverse semigroup. -/
  inv_unique (a b : I) (h₁ : a * b * a = a) (h₂ : b * a * b = b) : b = a⁻¹

class MyMonoid (M : Type u) extends MySemigroup M where
  e : M
  id_mul (a : M) : e * a = a
  mul_id (a : M) : a * e = a

class MyCommMonoid (M : Type u) extends MyMonoid M where
  mul_comm (a b : M) : a * b = b * a

class MyGroup (G : Type u) extends MyMonoid G, Inv G where
  mul_inv (a : G) : a * a⁻¹ = e
  inv_mul (a : G) : a⁻¹ * a = e

class MyCommGroup (G : Type u) extends MyGroup G where
  mul_comm (a b : G) : a * b = b * a
