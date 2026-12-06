import Game.Levels.InverseSemigroupWorld.L01_inverses
import Game.Levels.InverseSemigroupWorld.L02_inv_inv
import Game.Levels.InverseSemigroupWorld.L03_idempotents
import Game.Levels.InverseSemigroupWorld.L04_idempotent_self_inverse
import Game.Levels.InverseSemigroupWorld.L05_inverse_product_idempotent
import Game.Levels.InverseSemigroupWorld.L06_idempotent_inverse
import Game.Levels.InverseSemigroupWorld.L07_idempotent_product
import Game.Levels.InverseSemigroupWorld.L08_idempotents_commute
import Game.Levels.InverseSemigroupWorld.L09_product_inverse

World "InverseSemigroupWorld"

Title "Inverse Semigroup World"

Introduction "Welcome to Inverse Semigroup World!

An inverse semigroup is a semigroup $S$ in which every element has a unique inverse. Since inverse semigroups don't have a distinguished identity element, we have to be careful about what we mean by this.

The first level of this world introduces the three axioms: `mul_inv_mul`, `inv_mul_inv` and the uniqueness axiom `inv_unique`. After that, we'll prove some basic facts about inverse semigroups, building up to one of the most important: any two idempotents commute.

Don't forget `mul_assoc`! Inverse semigroups are semigroups after all, and so associativity still holds.
"
