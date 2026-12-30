/-
Copyright (c) 2026 Olivia Appleton. All rights reserved.
Released under GPLv3 license as described in the file LICENSE
Authors: Olivia Appleton
-/

module

meta import Mathlib.Data.Nat.Digits.Defs

import Mathlib.Data.Nat.Digits.Defs

meta import Euler.Lib.Answers

import Euler.Lib.Answers

/-!
Project Euler Problem 20

Another good one for code golf

Problem:

n! means n × (n − 1) × ... × 3 × 2 × 1

For example, 10! = 10 × 9 × ... × 3 × 2 × 1 = 3628800,
and the sum of the digits in the number 10! is 3 + 6 + 2 + 8 + 8 + 0 + 0 = 27.

Find the sum of the digits in the number 100!
-/


/--
The simplest framing of the problem definition
-/
public def problemDef (n : Nat) : Nat :=
  (Nat.digits 10 n.factorial).sum


/--
The faster solution to the problem
-/
public def fast := problemDef


#eval check 20 (fast 100)


public theorem agrees_for_all (l : Nat) : problemDef l = fast l :=
  by rw [fast]


public theorem agrees_for_input : problemDef 100 = fast 100 :=
  by apply agrees_for_all
