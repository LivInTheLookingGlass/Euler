/-
Copyright (c) 2026 Olivia Appleton. All rights reserved.
Released under GPLv3 license as described in the file LICENSE
Authors: Olivia Appleton
-/

module

meta import Mathlib.NumberTheory.PrimeCounting

import Mathlib.NumberTheory.PrimeCounting

meta import Euler.Lib.Answers

import Euler.Lib.Answers

/-!
Project Euler Problem 10

Fortunately, in this case Mathlib has a reasonable runtime. It's not great, and I know I could do
better with enough time, but it's more than good enough. The most obvious optimization would be to
use my `nextPrime` function, however that would require a rigorous proof of equivalence between the
two that I don't yet have the infrastructure to write. I plan to do so when
`Euler.Primes.nthPrime_is_nth_Prime` is finished.

Problem:

The sum of the primes below 10 is 2 + 3 + 5 + 7 = 17.

Find the sum of all the primes below two million.
-/

/--
The simplest framing of the problem definition
-/
public def problemDef (x : Nat) : Nat :=
  x.primesLE.sum id

/--
The faster solution to the problem
-/
public def fast : Nat → Nat := problemDef


#eval check 10 (fast 2000000)


public theorem agrees_for_all : problemDef = fast :=
  by trivial


public theorem agrees_for_input : problemDef 2000000 = fast 2000000 :=
  by rw [fast]
