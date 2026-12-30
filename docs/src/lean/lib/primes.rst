Primes.lean
===========

View source code :source:`lean/Euler/Lib/Primes.lua`

.. note::

   This library is a work in progress and is expected to see a lot of churn. It also depends
   heavily on `Mathlib <https://leanprover-community.github.io/mathlib4_docs>`_

.. lean:fun:: Nat.Primes := { p : Nat // Nat.Prime p }

   This definition comes from `Mathlib`_, utilizing
   `Nat.Primes <https://leanprover-community.github.io/mathlib4_docs/Mathlib/Data/Nat/Prime/Defs.html#Nat.Primes>`__
   and `Nat.Prime <https://leanprover-community.github.io/mathlib4_docs/Mathlib/Data/Nat/Prime/Defs.html#Nat.Prime>`__

   Specifically, this is the subtype of natural numbers which are prime.

.. lean:fun:: private def _nextPrime (fuel x : Nat) (_h_gt_2 : x > 2) (_h_odd : x % 2 = 1) : Option Nat.Primes

   The simplest reasonable function that returns the next prime number, given some seed.
   It uses the concept of fuel to prove that the recursion will eventually terminate. Proof
   that this fuel is never exhausted is in the following lemmas.

.. lean:lemma:: private lemma _nextPrime_never_none_within_bound (fuel x q : Nat) (h_gt_2 : x > 2) (h_odd : x % 2 = 1) (h_x_le_q : x ≤ q) (h_q_within_fuel : q < x + 2 * fuel) (h_q_prime : Nat.Prime q) : _nextPrime fuel x h_gt_2 h_odd ≠ none

   This proves that, within a set of strict bounds, :lean:fun:`_nextPrime` will always return something

.. lean:lemma:: private lemma _nextPrime_never_none (fuel x : Nat) (h_fuel : x = fuel) (h_gt_2 : x > 2) (h_odd : x % 2 = 1) : _nextPrime fuel x h_gt_2 h_odd ≠ none

   This elaborates on the above proof, specifying a set of starting conditions that are sufficient in all search cases.

.. lean:lemma:: private lemma _nextPrime_always_some (fuel x : Nat) (h_fuel : x = fuel) (h_gt_2 : x > 2) (h_odd : x % 2 = 1) : (_nextPrime fuel x h_gt_2 h_odd).isSome = true

   This is a dumb helper lemma to avoid needing to rephrasing the above in other contexts.

.. lean:fun:: public def nextPrime (x : Nat): Nat.Primes

   This is the public interface of the :lean:fun:`nextPrime` family of functions. It takes care of all of the
   minor optimizations found in the start cases, as well as providing the starting conditions for a
   well-founded proof of recursive termination and of finding a result.

.. lean:fun:: private def _upToNthPrime (x : Nat) (ret : List Nat.Primes) (h_ne : ret ≠ []) : List Nat.Primes

.. lean:fun:: public def upToNthPrime (x : Nat) : List Nat.Primes

   The simplest reasonable function that returns up to the nth prime number.
   It leverages :lean:fun:`nextPrime` for efficiency and proof of soundness.

   Note that this definition is less efficient than the other implementations
   in this project. This is intentional. While the Sieve of Eratosthenes runs
   in :math:`O(p \cdot \log\log p)` for some prime :math:`p`, this implementation runs in
   :math:`O(p \cdot (\log p)^k)`.\ [1]_ The tradeoff at play here is provability.
   Demonstrating the logical behavior of a more efficient implementation is
   wildly more difficult, so this loss of performance is minor in comparison.

.. lean:fun:: private def _nthPrime (x : Nat) (ret : Nat.Primes) : Nat.Primes

.. lean:fun:: public def nthPrime (x : Nat) : Nat.Primes
   
   The simplest reasonable function that returns the nth prime number.
   It leverages :lean:fun:`nextPrime` for efficiency and proof of soundness.

   Note that this definition is less efficient than the other implementations
   in this project. This is intentional. While the Sieve of Eratosthenes runs
   in :math:`O(p \cdot \log\log p)` for some prime :math:`p`, this implementation runs in
   :math:`O(p \cdot (\log p)^k)`.\ [1]_ The tradeoff at play here is provability.
   Demonstrating the logical behavior of a more efficient implementation is
   wildly more difficult, so this loss of performance is minor in comparison.

.. lean:lemma:: public lemma nthPrime_zero_eq_two : nthPrime 0 = ⟨2, Nat.prime_two⟩

.. lean:lemma:: public lemma upToNthPrime_zero_eq_two : upToNthPrime 0 = [⟨2, Nat.prime_two⟩]

.. lean:lemma:: private lemma _upToNthPrime_never_empty {n : Nat} {l : List Nat.Primes} {h : l ≠ []} : _upToNthPrime n l h ≠ []

.. lean:theorem:: public theorem upToNthPrime_never_empty {n : Nat} : upToNthPrime n ≠ []

.. lean:lemma:: private lemma _upToNthPrime_len_eq_n_succ (n : Nat) (l : List Nat.Primes) (h : l ≠ []) : (_upToNthPrime n l h).length = n + l.length

.. lean:theorem:: public theorem upToNthPrime_len_eq_n_succ {n : Nat} : (upToNthPrime n).length = n + 1

.. lean:lemma:: private lemma _upToNthPrime_equiv_nthPrime {n : Nat} {p : Nat.Primes} {l : List Nat.Primes} {h_ne : l ≠ []} {h_lp : l.getLast h_ne = p} : _nthPrime n p = (_upToNthPrime n l (by trivial)).getLast _upToNthPrime_never_empty

.. lean:theorem:: public theorem upToNthPrime_equiv_nthPrime {n : Nat} : nthPrime n = (upToNthPrime n).getLast upToNthPrime_never_empty

.. lean:theorem:: private theorem _upToNthPrime_subset_next {n : Nat} {p : Nat.Primes} {l : List Nat.Primes} {h_ne : l ≠ []} {h_lp : l.getLast h_ne = p} : _upToNthPrime n l h_ne = (_upToNthPrime (n + 1) l h_ne).dropLast

.. lean:theorem:: public theorem upToNthPrime_subset_next {n : Nat} : upToNthPrime n = (upToNthPrime (n + 1)).dropLast

.. lean:theorem:: public theorem upToNthPrime_recurr {n : Nat} : upToNthPrime (n + 1) = upToNthPrime n ++ [nthPrime (n + 1)]

.. note::

   The following theorems are *works in progress*. Each of them depend in some way upon ``sorry``.
   They are very likely to be true, but I cannot guarantee that until they are fleshed out.
   Use them at your own discretion.







.. lean:theorem:: public theorem nthPrime_is_nth_Prime {n : Nat} : Nat.nth Nat.Prime n = nthPrime n

   Very likely true, but requires a proof. This is only false if I made an error that appears after the 10001st prime.

.. lean:theorem:: public theorem upToNthPrime_getLast_is_nth_Prime {n : Nat} : Nat.nth Nat.Prime n = (upToNthPrime n).getLast upToNthPrime_never_empty

   Proven, assuming :lean:theorem:`nthPrime_is_nth_Prime`

.. lean:theorem:: public theorem nextPrime_of_nthPrime_is_nthPrime_succ {n : Nat} : nextPrime (nthPrime n + 1) = nthPrime (n + 1)

   Very likely true, but requires a proof. This is only false if I made an error that appears after the 10001st prime.

.. lean:theorem:: public theorem nextPrime_of_nthPrime_is_n_succth_prime {n : Nat} : nextPrime (nthPrime n + 1) = Nat.nth Nat.Prime (n + 1)

   Proven, assuming :lean:theorem:`nextPrime_of_nthPrime_is_nthPrime_succ` and :lean:theorem:`nthPrime_is_nth_Prime`

.. [1] The value of :math:`k` is controlled by Mathlib, and is likely between
   :math:`2 + \epsilon` and :math:`6 + \epsilon`. It is possible but unlikely that
   they use trial division, in which case this algorithm would actually be
   :math:`O(p \cdot \sqrt{p} \cdot \log p)`

.. literalinclude:: ../../../../lean/Euler/Lib/Primes.lean
   :language: Lean
   :linenos:
