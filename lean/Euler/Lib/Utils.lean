/-
Copyright (c) 2026 Olivia Appleton. All rights reserved.
Released under GPLv3 license as described in the file LICENSE
Authors: Olivia Appleton
-/

module

public meta import Mathlib.Data.Nat.Digits.Defs

public import Mathlib.Data.Nat.Digits.Defs

/-!
This module contains utility functions that don't rightly belong anywhere else
-/


@[expose]
public def isPalindrome (b x : Nat) : Bool :=
  let digits := Nat.digits b x
  digits = digits.reverse
