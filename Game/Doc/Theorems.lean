import Game.Metadata

-- MYNAT THEOREMS

/--
For all natural numbers $a$, $a + 0 = a$.
-/
TheoremDoc MyNat.add_zero as "add_zero" in "Tutorial"

/--
For all natural numbers $a$ and $b$, $a + \text{succ}(b) = \text{succ}(a + b)$.

Here, $\text{succ}$ denotes the successor function. For example, if $b = 3$, then $\text{succ}(3) = 4$.
-/
TheoremDoc MyNat.add_succ as "add_succ" in "Tutorial"

-- SEMIGROUP THEOREMS

/--
In a semigroup $S$, multiplication is **associative**: $∀ a, b, c ∈ S$, we have $(a * b) * c = a * (b * c)$.
-/
TheoremDoc MySemigroup.mul_assoc as "mul_assoc" in "Semigroup Axioms"

/--
In a commutative semigroup $S$, multiplication is **commutative**: $∀ a, b ∈ S$, we have $a * b = b * a$.
-/
TheoremDoc MyCommSemigroup.mul_comm as "mul_comm" in "Semigroup Axioms"

/--
Let $S$ be a semigroup. For all $a, b, c ∈ S$, $(a * b * c) * (a * b * c) = a * (b * c * a * b) * c$.
-/
TheoremDoc MySemigroup.sq_assoc as "sq_assoc" in "Semigroup Theorems"

-- INVERSE SEMIGROUP THEOREMS

/--
For all $a$ in an inverse semigroup $S$, $a * a⁻¹ * a = a$.
-/
TheoremDoc MyInvSemigroup.mul_inv_mul as "mul_inv_mul" in "Inverse Semigroup Axioms"

/--
For all $a$ in an inverse semigroup $S$, $a⁻¹ * a * a⁻¹ = a⁻¹$.
-/
TheoremDoc MyInvSemigroup.inv_mul_inv as "inv_mul_inv" in "Inverse Semigroup Axioms"

/--
Inverses in an inverse semigroup $S$ are unique: if $a, b ∈ S$ satisfy $a * b * a = a$ and $b * a * b = b$, then $b = a⁻¹$.

`apply inv_unique` proves a goal of the form `b = a⁻¹` and leaves the two equations as new goals.
-/
TheoremDoc MyInvSemigroup.inv_unique as "inv_unique" in "Inverse Semigroup Axioms"

/--
For all $a$ in an inverse semigroup $S$, $(a⁻¹)⁻¹ = a$.
-/
TheoremDoc MyInvSemigroup.inv_inv as "inv_inv" in "Inverse Semigroup Theorems"

/--
Let $S$ be an inverse semigroup and let $e ∈ S$ be an idempotent. Then $e⁻¹ = e$.
-/
TheoremDoc MyInvSemigroup.inv_of_idempotent as "inv_of_idempotent" in "Inverse Semigroup Theorems"

/--
Let $S$ be an inverse semigroup and let $a, b ∈ S$. Let $x = (a * b)⁻¹$. Then $b * x * a$ is an idempotent.
-/
TheoremDoc MyInvSemigroup.inv_prod_idempotent as "inv_prod_idempotent" in "Inverse Semigroup Theorems"

/--
Let $S$ be an inverse semigroup and let $a, b ∈ S$ be idempotents. Let $x = (a * b)⁻¹$. Then $b * x * a = (a * b)⁻¹$.
-/
TheoremDoc MyInvSemigroup.idempotent_inv as "idempotent_inv" in "Inverse Semigroup Theorems"

/--
Let $S$ be an inverse semigroup and let $a, b ∈ S$ be idempotents. Then $a * b$ is an idempotent.
-/
TheoremDoc MyInvSemigroup.idempotent_mul as "idempotent_mul" in "Inverse Semigroup Theorems"

/--
In an inverse semigroup, idempotents commute: if $a, b ∈ S$ are idempotents, then $a * b = b * a$.
-/
TheoremDoc MyInvSemigroup.idempotent_comm as "idempotent_comm" in "Inverse Semigroup Theorems"

/--
Let $S$ be an inverse semigroup and let $a, b ∈ S$. Then $(a * b)⁻¹ = b⁻¹ * a⁻¹$.
-/
TheoremDoc MyInvSemigroup.product_inv as "product_inv" in "Inverse Semigroup Theorems"

-- MONOID THEOREMS

/--
In a monoid $M$, $e$ denotes the identity element.
-/
TheoremDoc MyMonoid.e as "e" in "Monoid Axioms"

/--
For all elements $a$ in a monoid $M$, $e * a = a$, where $e$ is the **identity element**.
-/
TheoremDoc MyMonoid.id_mul as "id_mul" in "Monoid Axioms"

/--
For all elements $a$ in a monoid $M$, $a * e = a$, where $e$ is the **identity element**.
-/
TheoremDoc MyMonoid.mul_id as "mul_id" in "Monoid Axioms"

/--
In a commutative monoid $M$, multiplication is **commutative**: $∀ a, b ∈ M$, we have $a * b = b * a$.
-/
TheoremDoc MyCommMonoid.mul_comm as "mul_comm" in "Monoid Axioms"

/--
The identity element of a monoid is unique.
-/
TheoremDoc MyMonoid.id_unique as "id_unique" in "Monoid Theorems"

-- GROUP THEOREMS

/--
For all elements $a$ in a group $G$, $a * a⁻¹ = e$, where $e$ is the identity element.
-/
TheoremDoc MyGroup.mul_inv as "mul_inv" in "Group Axioms"

/--
For all elements $a$ in a group $G$, $a ⁻¹ * a = e$, where $e$ is the identity element.
-/
TheoremDoc MyGroup.inv_mul as "inv_mul" in "Group Axioms"

-- Level theorems below, axioms as theorems above:

/--
For all elements $a$ in a group $G$, $(a⁻¹)⁻¹ = a$.
-/
TheoremDoc MyGroup.inv_inv as "inv_inv" in "Group Theorems"

/--
Let $G$ be a group and let $a, b ∈ G$. If $a * b = b$ then $a = e$.
-/
TheoremDoc MyGroup.mul_left_eq_self as "mul_left_eq_self" in "Group Theorems"

/--
Let $G$ be a group and let $a, b, x ∈ G$. If $x * a = b$ then $x = b * a⁻¹$.
-/
TheoremDoc MyGroup.eq_mul_inv_of_mul_eq as "eq_mul_inv_of_mul_eq" in "Group Theorems"

/--
Let $G$ be a group and let $a, b ∈ G$. If $a * b = e$ then $a = b⁻¹$.
-/
TheoremDoc MyGroup.eq_inv_of_mul_eq_id as "eq_inv_of_mul_eq_id" in "Group Theorems"

/--
Let $G$ be a group and let $a, b ∈ G$. If $a * b = e$ then $b = a⁻¹$.
-/
TheoremDoc MyGroup.inv_eq_of_mul_eq_id as "inv_eq_of_mul_eq_id" in "Group Theorems"

/--
Let $G$ be a group and let $a, b ∈ G$. Then $(a * b)⁻¹ = b⁻¹ * a⁻¹$.
-/
TheoremDoc MyGroup.product_inv as "product_inv" in "Group Theorems"

/--
Let $G$ be a group and let $a, b, c ∈ G$. If $a * b = a * c$ then $b = c$.
-/
TheoremDoc MyGroup.mul_left_cancel as "mul_left_cancel" in "Group Theorems"

/--
Let $G$ be a group and let $a, b, x ∈ G$. If $x = b * a⁻¹$ then $x * a = b$.
-/
TheoremDoc MyGroup.mul_eq_of_eq_mul_inv as "mul_eq_of_eq_mul_inv" in "Group Theorems"

/--
Let $G$ be a group. If, for all $x ∈ G$, $x * x = e$ then $G$ is a commutative group.
-/
TheoremDoc MyGroup.mul_comm_of_sq_eq_id as "mul_comm_of_sq_eq_id" in "Group Theorems"
