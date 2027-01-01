/-
Copyright (c) 2026 Olivia Appleton. All rights reserved.
Released under GPLv3 license as described in the file LICENSE
Authors: Olivia Appleton
-/

module

meta import Std.Data.HashSet.Basic

import Std.Data.HashSet.Basic

import Mathlib.Tactic

meta import Euler.Lib.Answers

import Euler.Lib.Answers

/-!
Project Euler Problem 48

Another good problem for code golf

Problem:

The series, 1^1 + 2^2 + 3^3 + ... + 10^10 = 10405071317.

Find the last ten digits of the series, 1^1 + 2^2 + 3^3 + ... + 1000^1000.
-/

/--
The simplest framing of the problem definition
-/
public def problemDef (start : Nat) (stop : Nat) : Nat :=
  ((start...=stop).toList.map fun x => x^x).sum % (10^10)


/--
The faster solution to the problem
-/
public def fast := problemDef


#eval check 48 (fast 1 1000)


public theorem agrees_for_all : problemDef = fast :=
  by rfl


public theorem agrees_for_input : problemDef 1 1000 = fast 1 1000 :=
  by rfl
