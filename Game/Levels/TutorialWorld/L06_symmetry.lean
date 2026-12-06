import Game.Levels.TutorialWorld.L05_theorems

World "TutorialWorld"
Level 6

Title "The symm tactic"

Introduction "
The `symm` tactic will rewrite the current goal from `m = n` to `n = m`.

We can also apply this to the hypothesis `h` by writing `symm at h`.

Try either approach to close the current goal."

NewTactic symm

/--If $n$ and $m$ are natural numbers, and $n = m$, then $m = n$.-/
Statement (n m : ℕ) (h : n = m): m = n := by
  Branch
    symm
    exact h
  -- After `symm` and after `symm at h` the proof states only differ by swapping `n` and `m`,
  -- so a hint can't tell the two routes apart: this one is written to fit both.
  symm at h
  Hint (hidden := false) "The goal now matches the hypothesis `h` exactly, so the `exact` tactic will help."
  exact h

Conclusion "
Well done!

The `at` syntax also works for the `rewrite` tactic: `rewrite g at h` will rewrite `h` using `g`.
"
