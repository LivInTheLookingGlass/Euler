/-
Copyright (c) 2026 Olivia Appleton. All rights reserved.
Released under GPLv3 license as described in the file LICENSE
Authors: Olivia Appleton
-/

module

meta import Euler.Lib.Answers
meta import Euler.Lib.Utils

import Euler.Lib.Answers
import Euler.Lib.Utils

/-!
Project Euler Problem 36

Another good problem for code golf

Problem:

The series, 1^1 + 2^2 + 3^3 + ... + 10^10 = 10405071317.

Find the last ten digits of the series, 1^1 + 2^2 + 3^3 + ... + 1000^1000.
-/

/--
The simplest framing of the problem definition
-/
public def problemDef (start : Nat) (stop : Nat) : Nat :=
  ((start...=stop).toList.filter fun x => (isPalindrome 10 x ∧ isPalindrome 2 x)).sum


/--
The faster solution to the problem
-/
public def fast := problemDef


#eval check 36 (fast 1 1000000)


public theorem agrees_for_all : problemDef = fast :=
  by rfl


public theorem agrees_for_input : problemDef 1 1000000 = fast 1 1000000 :=
  by rfl
