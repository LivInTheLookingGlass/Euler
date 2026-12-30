/-
Copyright (c) 2026 Olivia Appleton. All rights reserved.
Released under GPLv3 license as described in the file LICENSE
Authors: Olivia Appleton
-/

module

meta import Euler.Lib.Answers
meta import Euler.Lib.Primes

import Euler.Lib.Answers
import Euler.Lib.Primes

/-!
Project Euler Problem 7

I have mixed feelings about this. On the one hand, writing prime number code is typically how I
prove to myself that I've mastered a language. On the other, this language is _explicitly for math_,
and as such has robust prime number code already. I think that for now this is the pragmatic choice,
but I'm not completely happy about it.

Update 1:

As it turned out, the runtime of the solution using Mathlib was wildly too high. It worked
essentially only for single digit indices. I'll be rolling my own prime number generator, and
incrementally improving it over time. It likely won't have as much robust proofing around it.

Problem:

By listing the first six prime numbers: 2, 3, 5, 7, 11, and 13, we can see that
the 6th prime is 13.

What is the 10 001st prime number?
-/

/--
The simplest framing of the problem definition
-/
public def problemDef (x : Nat) : Nat :=
  nthPrime x

/--
The faster solution to the problem
-/
public def fast (x : Nat) : Nat :=
  problemDef x


#eval check 7 (fast 10000)


public theorem agrees_for_input : problemDef 10000 = fast 10000 :=
  by rw [fast]
