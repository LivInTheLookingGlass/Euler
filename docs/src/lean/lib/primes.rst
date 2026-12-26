Primes.lean
===========

View source code :source:`lean/Euler/Lib/Primes.lua`

.. note::

   This library is a work in progress and is expected to see a lot of churn. It also depends
   heavily on `Mathlib <https://leanprover-community.github.io/mathlib4_docs>`_

.. lean:fun:: Nat.Primes = { p : ℕ // Nat.Prime p }

   This definition comes from `Mathlib`_, utilizing
   `Nat.Primes <https://leanprover-community.github.io/mathlib4_docs/Mathlib/Data/Nat/Prime/Defs.html#Nat.Primes>`__
   and `Nat.Prime <https://leanprover-community.github.io/mathlib4_docs/Mathlib/Data/Nat/Prime/Defs.html#Nat.Prime>`__

   Specifically, this is the subtype of natural numbers which are prime.

.. lean:fun:: public def nthPrime (x : Nat) : Nat.Primes
   
   The simplest reasonable function that returns the nth prime number.
   TODO: Replace with Sieve of Eratosthenes, as in other implementations.

.. lean:lemma:: public lemma nthPrime_is_prime {n : Nat} : Nat.Prime (nthPrime n)

   A helper lemma that proves the value is prime, leveraging the return type


.. literalinclude:: ../../../../lean/Euler/Lib/Primes.lean
   :language: Lean
   :linenos:
