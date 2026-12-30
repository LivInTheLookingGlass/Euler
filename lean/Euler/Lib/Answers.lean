/-
Copyright (c) 2026 Olivia Appleton. All rights reserved.
Released under GPLv3 license as described in the file LICENSE
Authors: Olivia Appleton
-/

module

/-!
This module contains the function `check`, which compares the fast solution of a problem to the
canoncial answer. EVERY file should contain a line saying:
`#eval check <id> (fast <args>)`

There are lots of place that might generate a `panic!` or error. That's kinda on purpose. In this
file I value minimalism over error-handling, since I control the inputs.
-/


/--
A small wrapper around the two types of answers found in Project Euler
-/
public inductive Answer where
  | text   : String → Answer
  | number : Int    → Answer
  deriving BEq


private def Answer.repr : Answer → String
  | .text s   => s
  | .number n => toString n

/--
Boilerplate that indicates something can be converted to Answer
-/
public class ToAnswer (α : Type) where
  /--
  Boilerplate that does the conversion
  -/
  toAnswer : α → Answer


public instance : ToAnswer Int where
  toAnswer := Answer.number


public instance : ToAnswer Nat where
  toAnswer := fun x => Answer.number ↑x


public instance : ToAnswer String where
  toAnswer := Answer.text


private def lookup (wanted_id : Nat) : IO Answer := do
  let contents ← IO.FS.readFile "../_data/answers.tsv"
  let wanted_id_str := wanted_id.repr
  for row in contents.splitOn "\n" do
    match row.splitOn "\t" with
    | [id, type, _, answer] =>
      if wanted_id_str = id then
        if type = "str" then
          return .text answer
        else
          return .number answer.toInt!
    | _ => pure ()  -- no-op
  throw <| IO.userError s!"Answer not found for id {wanted_id}"

/--
This function, when run in #eval, will verify your output against the canonical answer
-/
public def check {α : Type} [ToAnswer α] [ToString α] (id : Nat) (actual : α) : IO Unit := do
  let expected ← lookup id
  if expected != ToAnswer.toAnswer actual then
    throw <| IO.userError s!"Expected {expected.repr}, got {actual}"
