# The Abstract Algebra Game

The Abstract Algebra Game has been developed by Peter Davidson, Alexander Brown and Adam Kennedy at the University of Strathclyde. It uses the [Lean 4 Game Engine](https://github.com/leanprover-community/lean4game).

**Play it at [adam.math.hhu.de/g/peterqjd/abstractalgebragame](https://adam.math.hhu.de/g/peterqjd/abstractalgebragame).**

## Getting Started

You can develop the game as any Lean project and use `lake build` to build it.

To play the game locally while developing it, use one of these options, described in
[Running Games Locally](https://github.com/leanprover-community/lean4game/blob/main/doc/game/running_locally.md):

- **Dev Container** (recommended): open the repository in VS Code and choose "Reopen in Container".
  It builds the game and starts the game server at http://localhost:3000.
- **Manual setup**: clone the game server next to this repository, in a folder named `leangame`:

  ```bash
  git clone https://github.com/leanprover-community/lean4game.git leangame
  ```

  Check out the tag matching `lean-toolchain` (e.g. `v4.36.0`) in `leangame`, and follow the guide above.
  To build the game against this local server, use `lake update -R -Kleangame.local --keep-toolchain`.

## Updating Lean

See [How to update your Game](https://github.com/leanprover-community/lean4game/blob/main/doc/game/update_game.md).
The game server at adam.math.hhu.de expects games built against a recent GameServer version:
if levels stop working after a server update, update the game.

## Contributing

PRs/Issues fixing typos, inconsistencies, missing hints, etc. are very welcome!

## Documentation

See [Creating a Game](https://github.com/leanprover-community/lean4game/blob/main/doc/game/create_game.md) at
the [lean4game repo](https://github.com/leanprover-community/lean4game) for a detailed explanation.
