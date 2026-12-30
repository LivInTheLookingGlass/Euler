/-
Copyright (c) 2026 Olivia Appleton. All rights reserved.
Released under GPLv3 license as described in the file LICENSE
Authors: Olivia Appleton
-/

module

meta import Euler.Lib.Answers

import Euler.Lib.Answers

/-!
Project Euler Problem 17

I was interested to see if Lean could figure out that this was well-founded recursion

Problem:

If the numbers 1 to 5 are written out in words: one, two, three, four, five,
then there are 3 + 3 + 5 + 4 + 4 = 19 letters used in total.

If all the numbers from 1 to 1000 (one thousand) inclusive were written out in
words, how many letters would be used?

NOTE: Do not count spaces or hyphens. For example, 342 (three hundred and
forty-two) contains 23 letters and 115 (one hundred and fifteen) contains 20
letters. The use of "and" when writing out numbers is in compliance with
British usage.
-/


public def toWordString (n : Nat) : String :=
  if n ≥ 1000 then
    s!"{toWordString (n / 1000)} thousand"
  else if n ≥ 100 then
    if n % 100 = 0 then
      s!"{toWordString (n / 100)} hundred"
    else
      s!"{toWordString (n / 100)} hundred and {toWordString (n % 100)}"
  else if n ≥ 20 then
    let tens := match n / 10 with
      | 2 => "twenty"
      | 3 => "thirty"
      | 4 => "forty"
      | 5 => "fifty"
      | 6 => "sixty"
      | 7 => "seventy"
      | 8 => "eighty"
      | 9 => "ninety"
      | _ => panic! s!"This shouldn't be possible to reach (n={n})"
    if n % 10 = 0 then
      tens
    else
      s!"{tens}-{toWordString (n % 10)}"
  else if n > 12 then
    let pref := match n with
      | 13 => "thir"
      | 14 => "four"
      | 15 => "fif"
      | 16 => "six"
      | 17 => "seven"
      | 18 => "eigh"
      | 19 => "nine"
      | _ => panic! s!"This shouldn't be possible to reach (n={n})"
    s!"{pref}teen"
  else match n with
  | 0 => "zero"
  | 1 => "one"
  | 2 => "two"
  | 3 => "three"
  | 4 => "four"
  | 5 => "five"
  | 6 => "six"
  | 7 => "seven"
  | 8 => "eight"
  | 9 => "nine"
  | 10 => "ten"
  | 11 => "eleven"
  | 12 => "twelve"
  | _ => panic! s!"This shouldn't be possible to reach (n={n})"


private def stripWordString (s : String) : String :=
  (s.replace " " "").replace "-" ""


/--
The simplest framing of the problem definition
-/
public def problemDef (n : Nat) : Nat :=
  ((1...=n).toList.map (String.length ∘ stripWordString ∘ toWordString)).sum


/--
The faster solution to the problem
-/
public def fast := problemDef


#eval check 17 (fast 1000)


public theorem agrees_for_all (n : Nat) : problemDef n = fast n :=
  by rw [fast]


public theorem agrees_for_input : problemDef 1000 = fast 1000 :=
  by apply agrees_for_all
