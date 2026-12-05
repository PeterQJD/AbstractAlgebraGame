import GameApi
import Mathlib.Tactic.NthRewrite
import Mathlib.Tactic.Common

/-! Imports available in every level: the game commands and the Mathlib tactics used by the game.

Keep one Lean file per world that imports all of its levels (see `Game/Levels/*.lean`):
the game engine misbehaves if the levels of different worlds are imported in a random order.
-/
