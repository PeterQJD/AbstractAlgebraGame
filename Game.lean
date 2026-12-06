import GameApi
import Game.Levels.TutorialWorld
import Game.Levels.SemigroupWorld
import Game.Levels.MonoidWorld
import Game.Levels.InverseSemigroupWorld
import Game.Levels.GroupWorld

import I18n

Game "MyGame"

Title "The Abstract Algebra Game"
Introduction
"
Welcome to **The Abstract Algebra Game**!

This is a game about proving basic propositions in different algebraic structures. Its primary aim is to get students who are unfamiliar with this type of mathematics comfortable in using the basic techniques of the subject.

The game also provides a gentle introduction to the world of mathematical formalisation and, in particular, the interactive proof assistant Lean.

Lean is a programming language and in order to play the game, we will need to learn some of its basic syntax. This syntax is introduced in **Tutorial World**, so let's start there by clicking on the title of the world.
"

Info "
*Game version 0.3 (December 2026)*

## About this game

The game has five worlds:

* **Tutorial World** introduces the Lean tactics used throughout the game.
* **Semigroup World**, **Monoid World**, **Inverse Semigroup World** and **Group World**
  build up the basic theory of each structure from its axioms.

After Tutorial World, the worlds unlock as you complete the ones they build on.

## What's new in version 0.3

* Inverse Semigroup World now includes the axiom that inverses are unique, and five new levels
  building up to the theorem that idempotents commute. Its levels have been reordered, so the
  levels marked as completed in that world may not match the ones you played.
* A new final level in Group World: every group is an inverse semigroup.
* Group World now opens as soon as you complete Monoid World.

## Progress saving

The game stores your progress in your local browser storage.
If you delete it, your progress will be lost!

Warning: In most browsers, deleting cookies will also clear the local storage
(or \"local site data\"). Make sure to download your game progress first!

## Credits

* **Creators:** Peter Davidson, Alexander Brown, Adam Kennedy (University of Strathclyde)
* **Game Engine:** Alexander Bentkamp, Jon Eugster, Patrick Massot

## Problems?

If you experience issues or bugs, please open a GitHub issue:

* For issues with the game engine, please open an
[issue at the lean4game](https://github.com/leanprover-community/lean4game/issues) repo.
* For issues about the game's content, please open an
[issue at the Abstract Algebra Game](https://github.com/PeterQJD/AbstractAlgebraGame/issues) repo.
"

/-! Information to be displayed on the servers landing page. -/
Languages "en"
CaptionShort "A game for students new to abstract algebra."
CaptionLong "In this game you will prove basic propositions in different algebraic structures. You will also learn a little bit about the interactive proof assistant Lean."
-- Prerequisites "" -- add this if your game depends on other games
-- CoverImage "images/cover.png"

-- Manually adding dependencies as a consequence of more modular handling of structures.
Dependency SemigroupWorld → MonoidWorld
Dependency SemigroupWorld → InverseSemigroupWorld
Dependency MonoidWorld → GroupWorld

/-! Build the game. Show's warnings if it found a problem with your game. -/

MakeGame
