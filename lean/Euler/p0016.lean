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
Project Euler Problem 16

This was a fun excuse to attempt some code golf

Problem:


2**15 = 32768 and the sum of its digits is 3 + 2 + 7 + 6 + 8 = 26.

What is the sum of the digits of the number 2**1000?
-/


/--
The simplest framing of the problem definition
-/
public def problemDef : Nat :=
  (Nat.digits 10 (2^1000)).sum


/--
The faster solution to the problem
-/
public def fast := problemDef


#eval check 16 fast


public theorem agrees_for_input : problemDef = fast :=
  by rfl
