/-
Copyright (c) 2026 Olivia Appleton. All rights reserved.
Released under GPLv3 license as described in the file LICENSE
Authors: Olivia Appleton
-/

module

public meta import Mathlib.Data.Nat.Prime.Defs

public import Mathlib.Data.Nat.Prime.Defs

meta import Mathlib.Data.Nat.Prime.Defs

import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Tactic

/-!
This module contains the functions that support my prime number toolset. Importantly, this module
will begin operating somewhat inefficiently, then improve over time.
-/


/--
The simplest reasonable function that returns the nth prime number.
TODO: Replace with Sieve of Eratosthenes, as in other implementations.
-/
public def nthPrime (x : Nat) : Nat.Primes := Id.run do
  if x = 0 then
    return ⟨2, by exact Nat.prime_two⟩
  let mut p? : Nat := 3
  let mut seen : Nat := 0
  repeat
    if hp: Nat.Prime p? then
      seen := seen + 1
      if seen = x then
        return ⟨p?, by exact hp⟩
    p? := p? + 2


/--
A helper lemma that proves the obvious fact that `nthPrime` does in fact return a prime
-/
public lemma nthPrime_is_prime {n : Nat} : Nat.Prime (nthPrime n) :=
  by exact (nthPrime n).property
