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
Project Euler Problem 7

I have mixed feelings about this. On the one hand, writing prime number code is typically how I
prove to myself that I've mastered a language. On the other, this language is _explicitly for math_,
and as such has robust prime number code already. I think that for now this is the pragmatic choice,
but I'm not completely happy about it.

Problem:

By listing the first six prime numbers: 2, 3, 5, 7, 11, and 13, we can see that
the 6th prime is 13.

What is the 10 001st prime number?
-/

/--
The simplest framing of the problem definition

I use 3 rather than e because it keeps things as an integer
-/
public def problemDef (x : Nat) : Nat :=
  (3^x).primesBelow.sort[x]!

/--
The faster solution to the problem
-/
public def fast (x : Nat) : Nat := problemDef x


#eval check 7 (fast 10001)


public theorem agrees_for_input : problemDef = fast :=
  by trivial
