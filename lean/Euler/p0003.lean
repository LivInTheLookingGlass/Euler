/-
Copyright (c) 2026 Olivia Appleton. All rights reserved.
Released under GPLv3 license as described in the file LICENSE
Authors: Olivia Appleton
-/

module

import Mathlib.Tactic
import Mathlib.Data.Nat.Factorization.Defs

meta import Euler.Lib.Answers

import Euler.Lib.Answers

/-!
Project Euler Problem 3

Normally to work this out I write my own prime number generator. While for problems in the
future I'll need to do that, the overhead of writing proofs makes that difficult here. Therefore, I
defer that until it's actually needed.

Given that decision was already made, there is no way to make it more optimal than simply utilizing
the standard library. This this is another solution where `problemDef = fast`, and therefore lacks
a "real" proof of equivalence between the two.

Problem:

The prime factors of 13195 are 5, 7, 13 and 29.

What is the largest prime factor of the number 600851475143 ?
-/

/--
The simplest framing of the problem definition
-/
public def problemDef (x : Nat) : Nat :=
  let l := x.primeFactorsList
  if h : l ≠ [] then
    l.max h
  else
    0  -- this is technically a domain error, but it will never happen anyways


/--
The faster solution to the problem
-/
public def fast (x : Nat) : Nat :=
  problemDef x


#eval! check 3 (fast 600851475143)


private theorem agrees_for_all (x : Nat) : problemDef x = fast x :=
  by simp [fast]


public theorem agrees_for_input : problemDef 600851475143 = fast 600851475143 :=
  by apply agrees_for_all
