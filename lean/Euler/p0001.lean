/-
Copyright (c) 2026 Olivia Appleton. All rights reserved.
Released under GPLv3 license as described in the file LICENSE
Authors: Olivia Appleton
-/

module

-- import Lean.Meta.Tactic.LibrarySearch

import Mathlib.Tactic

meta import Euler.Lib.Answers

import Euler.Lib.Answers

/-!
Project Euler Problem 1

A lot of this is me trying to establish the pattern to use for future Lean
implementations. It helps that this problem is somewhat trivial.

Problem:

If we list all the natural numbers below 10 that are multiples of 3 or 5, we
get 3, 5, 6 and 9. The sum of these multiples is 23.

Find the sum of all the multiples of 3 or 5 below 1000.
-/

/--
The simplest framing of the problem definition
-/
public def problemDef (x : Nat) : Int :=
  if x = 0 then
    0
  else if x % 3 = 0 ∨ x % 5 = 0 then
    x + problemDef (x - 1)
  else
    problemDef (x - 1)


private lemma problemDef_recurrence (x : Nat) :
  problemDef (x + 1) = problemDef x + if (x + 1) % 3 = 0 ∨ (x + 1) % 5 = 0 then x + 1 else 0 :=
  by
    rw [problemDef]
    -- grind only [#ff50]
    -- replaced with explicit proof via aesop? + apply?
    simp only [Nat.add_eq_zero_iff, one_ne_zero, and_false, ↓reduceIte, Nat.cast_add, Nat.cast_one,
      add_tsub_cancel_right, Nat.cast_ite, CharP.cast_eq_zero]
    split
    · exact Eq.symm (Int.add_comm (problemDef x) (↑x + 1))
    · simp_all only [not_or, add_zero]


private def summation (up_to : Nat) (factor : Nat) : Nat :=
  let n := up_to / factor
  (n + 1) * n * factor / 2


/--
The faster solution to the problem
-/
public def fast (x : Nat) : Int :=
  summation x 3 + summation x 5 - summation x 15


private lemma add_div_two {A B : Nat} (hA : 2 ∣ A) : A / 2 + B / 2 = (A + B) / 2 :=
  by omega


private lemma summation_recurrence (x : Nat) (f : Nat) (hf : f > 1) :
    summation (x + 1) f = (if (x + 1) % f = 0 then x + 1 else 0) + summation x f :=
  by
    unfold summation
    by_cases h1_f : (x + 1) % f = 0
    · have ha : (x + 1) / f = x / f + 1 := by exact Nat.succ_div_of_mod_eq_zero h1_f
      simp_all only [gt_iff_lt, ↓reduceIte]
      -- to start with, get the rhs onto the same denominator
      have h1 : x + 1 = (x / f + 1) * f := by
        refine (Nat.eq_div_iff_mul_eq_left (by omega) (by omega)).mp (id (Eq.symm ha))
      rw [h1]
      -- make it slightly easier to read
      generalize hq : x / f = q
      have h2 : (q + 1) * 2 * f / 2 = (q + 1) * f :=
        by simp [Nat.mul_comm, ←Nat.mul_assoc]
      have hA : 2 ∣ (q + 1) * 2 * f := by refine ⟨(q + 1) * f, by ring⟩
      -- combine terms and simplify
      conv_rhs =>
        rw [
          ←h2, add_div_two hA, Nat.mul_comm, Nat.add_comm, Nat.mul_comm, ←Nat.mul_add, Nat.mul_comm
        ]
      -- remove the denominator
      congr
      rw [←Nat.mul_add, Nat.mul_comm]
    -- reminder, this is the case where (x + 1) % f ≠ 0
    · have ha : (x + 1) / f = x / f := by
        exact Nat.succ_div_of_mod_ne_zero h1_f
      simp_all


private lemma fast_recurrence (x : Nat) :
  fast (x + 1) = fast x + if (x + 1) % 3 = 0 ∨ (x + 1) % 5 = 0 then x + 1 else 0 :=
    by
      unfold fast
      rw [
        summation_recurrence x  3 (by decide),
        summation_recurrence x  5 (by decide),
        summation_recurrence x 15 (by decide)
      ]
      by_cases h_mod_3 : (x + 1) % 3 = 0
      · by_cases h_mod_5 : (x + 1) % 5 = 0
        · have h_mod_15 : (x + 1) % 15 = 0 := by omega
          simp
          omega
        · have h_mod_15 : (x + 1) % 15 ≠ 0 := by omega
          simp
          omega
      · have h_mod_15 : (x + 1) % 15 ≠ 0 := by omega
        by_cases h_mod_5 : (x + 1) % 5 = 0
        · simp
          omega
        · simp_all


#eval check 1 (fast 999)


private theorem agrees_for_all : ∀ x, problemDef x = fast x := by
  intro x
  induction x with
  | zero =>
      simp [problemDef, fast, summation]
  | succ x ih =>
      simp [problemDef_recurrence, fast_recurrence, ih]


public theorem agrees_for_input : problemDef 999 = fast 999 := by
  apply agrees_for_all
