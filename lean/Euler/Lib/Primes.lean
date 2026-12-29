/-
Copyright (c) 2026 Olivia Appleton. All rights reserved.
Released under GPLv3 license as described in the file LICENSE
Authors: Olivia Appleton
-/

module

public meta import Mathlib.Data.Nat.Prime.Defs

public import Mathlib.Data.Nat.Nth
public import Mathlib.Data.Nat.Prime.Defs

meta import Mathlib.Data.Nat.Prime.Defs

import Mathlib.Data.Nat.Prime.Defs
import Mathlib.NumberTheory.Bertrand
import Mathlib.Tactic

/-!
This module contains the functions that support my prime number toolset. Importantly, this module
will begin operating somewhat inefficiently, then improve over time.

Unlike in other implementations, efficiency comes at the burden of proving soundness. Inefficient
implementations, like the one seen in `_nextPrime` are _significantly_ easier to prove the behavior
of than something like the Sieve of Eratosthenes, which I have implemented in every other version
in this showcase. Minor optimizations can be made without requiring a full rewrite of the involved
proofs, but for the time being this is likely to be the steady state.
-/

public abbrev prime_two : Nat.Primes := ⟨2, Nat.prime_two⟩
public abbrev prime_three : Nat.Primes := ⟨3, Nat.prime_three⟩

/--
The simplest reasonable function that returns the next prime number, given some seed.
It uses the concept of fuel to prove that the recursion will eventually terminate. Proof
that this fuel is never exhausted is in the following lemmas.
-/
private def _nextPrime (fuel x : Nat) (_h_gt_2 : x > 2) (_h_odd : x % 2 = 1) : Option Nat.Primes :=
  match fuel with
  | 0 => none
  | fuel + 1 =>
    if hp : Nat.Prime x then
      some ⟨x, hp⟩
    else
      _nextPrime fuel (x + 2) (by omega) (by omega)


/--
The following proves that, within a set of strict bounds, `_nextPrime` will always return something
-/
private lemma _nextPrime_never_none_within_bound (fuel x q : Nat) (h_gt_2 : x > 2) (h_odd : x % 2 = 1)
    (h_x_le_q : x ≤ q) (h_q_within_fuel : q < x + 2 * fuel) (h_q_prime : Nat.Prime q) :
    _nextPrime fuel x h_gt_2 h_odd ≠ none :=
  by
    have h_q_odd : q % 2 = 1 := by
      by_cases h2 : q = 2
      · omega  -- impossibility
      · exact (Nat.Prime.mod_two_eq_one_iff_ne_two h_q_prime).mpr h2
    induction fuel generalizing x q with
    | zero => omega  -- impossibility
    | succ fuel ih =>
      by_cases h_x_prime : Nat.Prime x
      · simp [_nextPrime, h_x_prime]
      · have hxq' : q ≥ x + 2 := by
          have h_q_ne_x : q ≠ x := by
            by_contra h
            rw [show q = x by omega] at h_q_prime
            exact h_x_prime h_q_prime
          omega  -- q ∉ [x (¬prime), x + 1 (even)] ⇒ q ∈ [x + 2, ...]
        simp [_nextPrime, h_x_prime]
        apply ih (x := x + 2) (q := q) <;> omega


/--
This elaborates on the above proof, specifying a set of starting conditions that are sufficient in
all search cases.
-/
private lemma _nextPrime_never_none (fuel x : Nat) (h_fuel : x = fuel) (h_gt_2 : x > 2) (h_odd : x % 2 = 1) :
    _nextPrime fuel x h_gt_2 h_odd ≠ none :=
  by
    obtain ⟨q, h_q_prime, h_x_lt_q, h_q_le_2x⟩ := Nat.exists_prime_lt_and_le_two_mul x (by omega)
    have h_q_within_fuel : q < x + 2 * fuel := by
      simpa [← h_fuel] using by omega
    exact _nextPrime_never_none_within_bound fuel x q h_gt_2 h_odd (by omega) h_q_within_fuel h_q_prime


/--
This is a dumb helper lemma to avoid needing to rephrasing it in other contexts.
-/
private lemma _nextPrime_always_some (fuel x : Nat) (h_fuel : x = fuel) (h_gt_2 : x > 2) (h_odd : x % 2 = 1) :
    (_nextPrime fuel x h_gt_2 h_odd).isSome = true :=
  by simpa [Option.isSome_iff_ne_none] using _nextPrime_never_none fuel x h_fuel h_gt_2 h_odd


/--
This is the public interface of the `nextPrime` family of functions. It takes care of all of the
minor optimizations found in the start cases, as well as providing the starting conditions for a
well-founded proof of recursive termination and of finding a result.
-/
public def nextPrime (x : Nat): Nat.Primes :=
  if h_le_2 : x ≤ 2 then
    prime_two
  else if h_3 : x = 3 then
    prime_three
  else
    let start := x + 1 - (x % 2)
    (
      _nextPrime start start (by omega) (by omega)
    ).get (_nextPrime_always_some start start (by omega) (by omega) (by omega))


private def _upToNthPrime (x : Nat) (ret : List Nat.Primes) (h_ne : ret ≠ []) : List Nat.Primes :=
  match x with
  | 0 => ret
  | x + 1 =>
    let last : Nat := ret.getLast h_ne
    let start : Nat := if last = 2 then 3 else last + 2
    _upToNthPrime x (ret ++ [nextPrime start]) (by exact List.concat_ne_nil (nextPrime start) ret)


/--
The simplest reasonable function that returns up to the nth prime number.
It leverages `nextPrime` for efficiency and proof of soundness.
-/
public def upToNthPrime (x : Nat) : List Nat.Primes :=
  if x = 0 then
    [prime_two]
  else
    _upToNthPrime x [prime_two] (by trivial)


private def _nthPrime (x : Nat) (ret : Nat.Primes) : Nat.Primes :=
  match x with
  | 0 => ret
  | x + 1 =>
    let start : Nat := if ↑ret = 2 then 3 else ↑ret + 2
    _nthPrime x (nextPrime start)


/--
The simplest reasonable function that returns the nth prime number.
It leverages `nextPrime` for efficiency and proof of soundness.
-/
public def nthPrime (x : Nat) : Nat.Primes :=
  _nthPrime x prime_two


/--
A helper lemma that proves the obvious fact that `nthPrime` does in fact return a prime
-/
public lemma nthPrime_is_prime {n : Nat} : Nat.Prime (nthPrime n) :=
  by exact (nthPrime n).property


/--
A helper lemma that proves the obvious fact that `upToNthPrime` does in fact return primes
-/
public lemma upToNthPrime_is_prime {n : Nat} : ∀ p ∈ upToNthPrime n, Nat.Prime p :=
  by
    intro p _
    exact p.property


public lemma nthPrime_zero_eq_two : nthPrime 0 = prime_two :=
  by rw [nthPrime, _nthPrime]


public lemma upToNthPrime_zero_eq_two : upToNthPrime 0 = [prime_two] :=
  by simp [upToNthPrime]


private lemma _upToNthPrime_never_empty {n : Nat} {l : List Nat.Primes} {h : l ≠ []} : _upToNthPrime n l h ≠ [] :=
  by induction n generalizing l h with
  | zero => trivial
  | succ n ih => simp [_upToNthPrime, ih]


public theorem upToNthPrime_never_empty {n : Nat} : upToNthPrime n ≠ [] :=
  by fun_cases upToNthPrime <;> simp [_upToNthPrime_never_empty]


private lemma _upToNthPrime_len_eq_n_succ (n : Nat) (l : List Nat.Primes) (h : l ≠ []) :
    (_upToNthPrime n l h).length = n + l.length :=
  by induction n generalizing l h with
  | zero => rw [_upToNthPrime, zero_add]
  | succ x ih =>
    unfold _upToNthPrime
    extract_lets
    expose_names
    have h_l_len : 1 + l.length = (l ++ [nextPrime start]).length := by simp [List.length_append, Nat.add_comm]
    rw [Nat.add_assoc, h_l_len, ih]


public theorem upToNthPrime_len_eq_n_succ {n : Nat} : (upToNthPrime n).length = n + 1 :=
  by fun_cases upToNthPrime <;> simp_all [_upToNthPrime_len_eq_n_succ]


private lemma _upToNthPrime_equiv_nthPrime {n : Nat} {p : Nat.Primes} {l : List Nat.Primes} {h_ne : l ≠ []}
    {h_lp : l.getLast h_ne = p} : _nthPrime n p = (_upToNthPrime n l (by trivial)).getLast _upToNthPrime_never_empty :=
  by induction n generalizing p l h_ne h_lp with
  | zero => simp [_nthPrime, _upToNthPrime, h_lp]
  | succ n ih =>
    unfold _nthPrime _upToNthPrime
    extract_lets
    expose_names
    rw [show start = start_1 by simp [start, start_1, last, h_lp]]
    apply ih
    simp


public theorem upToNthPrime_equiv_nthPrime {n : Nat} : nthPrime n = (upToNthPrime n).getLast upToNthPrime_never_empty :=
  by
    unfold upToNthPrime
    split
    · simp_all [nthPrime_zero_eq_two]
    · simpa [nthPrime] using _upToNthPrime_equiv_nthPrime (h_lp := by trivial)


private theorem _upToNthPrime_subset_next {n : Nat} {p : Nat.Primes} {l : List Nat.Primes}
    {h_ne : l ≠ []} {h_lp : l.getLast h_ne = p} :
    _upToNthPrime n l h_ne = (_upToNthPrime (n + 1) l h_ne).dropLast :=
  by induction n generalizing l p h_ne h_lp with
  | zero => simp [_upToNthPrime]
  | succ n ih =>
    conv_rhs => unfold _upToNthPrime
    extract_lets
    expose_names
    apply ih (p := nextPrime start)
    change (l ++ [nextPrime (if last = 2 then 3 else last + 2)]).getLast _ = nextPrime start
    by_cases h2 : last = 2 <;> simp [h2, start]


public theorem upToNthPrime_subset_next {n : Nat} : upToNthPrime n = (upToNthPrime (n + 1)).dropLast :=
  by induction n with
  | zero => simp [upToNthPrime, _upToNthPrime]
  | succ n ih =>
    simp [upToNthPrime]
    rw [_upToNthPrime_subset_next (p := prime_two) (h_lp := by simp)]


public theorem upToNthPrime_recurr {n : Nat} : upToNthPrime (n + 1) = upToNthPrime n ++ [nthPrime (n + 1)] :=
  by conv_rhs => rw [upToNthPrime_subset_next, upToNthPrime_equiv_nthPrime, List.dropLast_append_getLast]

section TODO


  public theorem nthPrime_is_nth_Prime {n : Nat} : Nat.nth Nat.Prime n = nthPrime n :=
    by sorry


  public theorem upToNthPrime_getLast_is_nth_Prime {n : Nat} : Nat.nth Nat.Prime n = (upToNthPrime n).getLast upToNthPrime_never_empty :=
    by simp [upToNthPrime_equiv_nthPrime, nthPrime_is_nth_Prime]


  public theorem nextPrime_of_nthPrime_is_nthPrime_succ {n : Nat} : nextPrime (nthPrime n + 1) = nthPrime (n + 1) :=
    by sorry


  public theorem nextPrime_of_nthPrime_is_n_succth_prime {n : Nat} : nextPrime (nthPrime n + 1) = Nat.nth Nat.Prime (n + 1) :=
    by simp [nextPrime_of_nthPrime_is_nthPrime_succ, nthPrime_is_nth_Prime]

end TODO
