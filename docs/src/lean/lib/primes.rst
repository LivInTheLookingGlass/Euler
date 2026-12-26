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


.. literalinclude:: ../../../../lean/Euler/Lib/Primes.lean
   :language: Lean
   :linenos:
