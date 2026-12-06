/--The natural numbers. These are used in Tutorial World to demonstrate certain tactics.-/
inductive MyNat where
| zero : MyNat
| succ : MyNat → MyNat

attribute [pp_nodot] MyNat.succ

@[inherit_doc]
notation (name := MyNatNotation) (priority := 1000000) "ℕ" => MyNat
-- Note: as long as we do not import `Mathlib.Init.Data.Nat.Notation` this is fine.

namespace MyNat

instance : Inhabited MyNat where
  default := MyNat.zero

def ofNat (x : Nat) : MyNat :=
  match x with
  | Nat.zero    => MyNat.zero
  | Nat.succ b  => MyNat.succ (ofNat b)

def toNat (x : MyNat) : Nat :=
  match x with
  | MyNat.zero    => Nat.zero
  | MyNat.succ b  => Nat.succ (toNat b)

instance instOfNat {n : Nat} : OfNat MyNat n where
  ofNat := ofNat n

instance : ToString MyNat where
  toString p := toString (toNat p)

def one : MyNat := MyNat.succ 0

universe u

/-- Induction on `ℕ`, stated with `0` instead of `MyNat.zero`: `induction` uses it, so the
zero case of a proof by induction shows `0`. -/
@[induction_eliminator]
def rec' {motive : MyNat → Sort u} (zero : motive 0)
    (succ : (n : MyNat) → (n_ih : motive n) → motive (succ n)) : (t : MyNat) → motive t
  | .zero => zero
  | .succ n => succ n (rec' zero succ n)

end MyNat
