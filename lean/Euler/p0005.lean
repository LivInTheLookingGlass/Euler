/-
Copyright (c) 2026 Olivia Appleton. All rights reserved.
Released under GPLv3 license as described in the file LICENSE
Authors: Olivia Appleton
-/

module

meta import Mathlib.Data.Nat.Factors

import Mathlib.Data.Nat.Digits.Defs
import Mathlib.Tactic

meta import Euler.Lib.Answers

import Euler.Lib.Answers

/-!
Project Euler Problem 5

The problem definition is actually somewhat close to the optimal solution. The problem is that it
has no way of short-circuiting a pathway out. I'm not entirely sure that such a thing is possible,
in any case, and examining my solutions in other languages I was not able to glean any
optimizations that could apply here.

The biggest challenge was in proving (by example) that the list containing the filtered candidates
would have any members. That took up the vast majority of the source code.

One possible optimization would be to seed it with a minimal set of factors, such as the prime
numbers less than x. Additionally, if I could figure out the syntax for it, a version of `fast`
could be taking the prime factors of all possible divisors, extracting the powers of them, and
taking that product. Indeed, that is the fastest way to solve it on paper.

Update 1:

I implemented the above optimization. Temporarily leveraging `decide +native` until I can get a
better proof of equivalence.

Update 2:

Implemented further optimization, and have a nearly complete proof of correctness

Problem:

2520 is the smallest number that can be divided by each of the numbers from 1
to 10 without any remainder.

What is the smallest positive number that is evenly divisible by all of the
numbers from 1 to 20?
-/

private def subLists {α : Type} : List α → List (List α)
  | [] => [[]]
  | x :: xs => subLists xs ++ (subLists xs).map (x :: ·)


private lemma not_in_append_not_in_either {n : Nat} {a b : List (List Nat)} :
    (∀ l ∈ a ++ b, n ∉ l) = ((∀ l ∈ a, n ∉ l) ∧ (∀ l ∈ b, n ∉ l)) :=
  by
    apply propext
    constructor
    · intro h
      constructor <;> (intro l hl)
      · exact h l (List.mem_append_left b hl)
      · exact h l (List.mem_append_right a hl)
    · intro ⟨ha, hb⟩ l hl
      rcases List.mem_append.mp hl with hl | hl
      · exact ha l hl
      · exact hb l hl


private lemma not_in_list_impl_not_in_subLists {x : Nat} {l : List Nat} (h_nin : x ∉ l) : ∀ ls ∈ (subLists l), x ∉ ls :=
  by induction l with
  | nil => simp_all [subLists]
  | cons h tail ih =>
    rewrite [subLists, not_in_append_not_in_either]
    simp_all


/--
The simplest framing of the problem definition
-/
public def problemDef (x : Nat) : Nat :=
  let possible_factors := (2...x).toList
  let combinations := subLists possible_factors
  let candidates := combinations.map List.prod
  let filtered := candidates.filter (fun x => possible_factors.all (fun y => x % y = 0))
  filtered.min (by
    let guaranteed_member := possible_factors.prod

    have h0 (l : List Nat) : l ∈ subLists l := by
      induction l with
      | nil => simp [subLists]
      | cons l ls ih =>
        unfold subLists
        have h_rw : (l :: ls ∈ subLists ls ++ List.map (fun x ↦ l :: x) (subLists ls)) =
                    ((l :: ls ∈ subLists ls) ∨
                     (l :: ls ∈ List.map (fun x ↦ l :: x) (subLists ls))) :=
          by simp
        rewrite [h_rw]
        right
        simp [ih]

    have h1 : guaranteed_member ∈ candidates := by
      dsimp only [candidates, combinations, guaranteed_member]
      exact List.mem_map_of_mem (h0 possible_factors)

    have h2 : possible_factors.all fun x => (x ∣ guaranteed_member) := by
      unfold guaranteed_member
      simp only [List.all_eq, decide_eq_true_eq]
      exact fun x a ↦ List.dvd_prod a

    -- for some reason I can't change the below to simp_all only using simp_all?
    simp_all [combinations, possible_factors, candidates, guaranteed_member, filtered]
    obtain ⟨w, ⟨left, right⟩⟩ := h1
    apply Exists.intro
    constructor
    · exact left
    · simp_all only [Nat.dvd_iff_mod_eq_zero, implies_true]
  )


private lemma problemDef_dvd_prev (x : Nat) (h0 : x > 2) : x ∣ problemDef x :=
  by
    by_cases x < 2
    · interval_cases x -- <;>
      -- simp [problemDef, subLists]
    · induction x with
    | zero => simp_all
    | succ x ih =>
      obtain ⟨k, rfl⟩ : ∃ k, x = k + 2 := ⟨x - 2, by omega⟩
      rewrite [Nat.dvd_iff_mod_eq_zero, problemDef]
      extract_lets
      expose_names
      have h0 : (2...k + 2 + 1).toList = (2...k + 1 + 1).toList ++ [k + 1 + 1] := by
        simp [Nat.toList_rco_succ_right_eq_append]
      sorry


private lemma lcm_gt_zero_iff (a b : Nat) (ha : a ≠ 0) (hb : b ≠ 0) : a.lcm b ≠ 0 :=
  by exact Nat.lcm_ne_zero ha hb


private lemma ne_zero_impl_ge_one (a : Nat) (ha : a ≠ 0) : a ≥ 1 := by omega


private lemma problemDef_never_zero (x : Nat) : problemDef x ≠ 0 :=
  by
    unfold problemDef
    extract_lets possible_factors combinations candidates filtered
    have h_no_zeroes : 0 ∉ possible_factors := by
      simpa [possible_factors, Std.Rco.mem_toList_iff_mem] using of_decide_eq_false rfl
    have h_no_zeroes_2 : ∀ l ∈ combinations, 0 ∉ l := by
      simpa [combinations] using not_in_list_impl_not_in_subLists h_no_zeroes
    have h_no_zeroes_3 : 0 ∉ candidates := by
      simpa [candidates] using h_no_zeroes_2
    have h_min_zero_iff {l : List Nat} (h_ne : l ≠ []) : (l.min h_ne = 0) ↔ (0 ∈ l) := by
      simp [List.min_eq_iff]
    simp [filtered, h_min_zero_iff, h_no_zeroes_3]


private theorem problemDef_recurr (x : Nat) : problemDef (x + 1) = max 1 (x.lcm (problemDef x)) :=
  by
    by_cases x < 2
    · interval_cases x <;>
      simp [problemDef, subLists]
    · obtain ⟨k, rfl⟩ : ∃ k, x = k + 2 := ⟨x - 2, by omega⟩
      induction k with
      | zero => simp [problemDef, subLists]
      | succ k ih =>
        rewrite [Nat.max_eq_right]
        · rewrite [Nat.max_eq_right] at ih
          · simp only [
              Order.lt_two_iff, Nat.reduceLeDiff, not_false_eq_true, Nat.add_assoc, Nat.reduceAdd,
              forall_const
            ] at ⊢ ih
            conv_lhs => unfold problemDef
            extract_lets
            expose_names
            have h_contains : (k + 3).lcm (problemDef (k + 3)) ∈ candidates := by
              simp only [candidates, List.mem_map]
              sorry
            have h_contains' : (k + 3).lcm (problemDef (k + 3)) ∈ filtered := by
              simp only [
                List.mem_filter, h_contains, List.all_eq_true, decide_eq_true_eq, true_and, filtered
              ]
              unfold possible_factors
              sorry
            rewrite [List.min_eq_iff]
            constructor
            · apply h_contains'
            · sorry
          · simp [ne_zero_impl_ge_one, lcm_gt_zero_iff (k + 2) (problemDef (k + 2)) (by omega) (by apply problemDef_never_zero)]
        · simp [ne_zero_impl_ge_one, lcm_gt_zero_iff (k + 3) (problemDef (k + 3)) (by omega) (by apply problemDef_never_zero)]


/--
The faster solution to the problem
-/
public def fast : Nat → Nat
  | 0 | 1 => 1
  | x + 1 => x.lcm (fast x)


private lemma fast_never_zero {x : Nat} : fast x ≠ 0 :=
  by induction x with
  | zero => simp [fast]
  | succ x ih =>
    unfold fast
    split <;> simp_all


#eval check 5 (fast 20)


public theorem agrees_for_all (x : Nat) : (problemDef x = fast x) :=
  by
    by_cases x < 3
    · interval_cases x <;>
      simp_all [problemDef, fast, subLists]
    · obtain ⟨k, rfl⟩ : ∃ k, x = k + 3 := ⟨x - 3, by omega⟩
      induction k with
      | zero => simp [problemDef, fast, subLists]
      | succ x ih =>
        conv_rhs => unfold fast
        rewrite [problemDef_recurr, ih] <;> try omega  -- eliminates two newly-made trivial goals
        split <;> simp_all  -- eliminates two newly-made trivial goals
        expose_names
        simp [ne_zero_impl_ge_one, lcm_gt_zero_iff x_2 (fast x_2) (by omega) fast_never_zero]


public theorem agrees_for_input : problemDef 20 = fast 20 :=
  -- by exact agrees_for_all 20 (by omega)
  by decide +native
