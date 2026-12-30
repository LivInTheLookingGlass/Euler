Answers.lean
============

View source code :source:`lean/Euler/Lib/Answers.lua`

.. lean:inductive:: Answer

   This type holds a ``String`` or ``Int``, the two types that comprise Project Euler answers

.. lean:fun:: private def Answer.repr : Answer → String

.. lean:class:: ToAnswer (α : Type) where toAnswer : α → Answer

   .. lean:instance:: public instance : ToAnswer Int where ...
   .. lean:instance:: public instance : ToAnswer Nat where ...
   .. lean:instance:: public instance : ToAnswer String where ...

.. lean:fun:: private def lookup (wanted_id : Nat) : IO Answer

   Looks up the answer to a given problem in the TSV file of canonical answers. May generate an error if the answer is
   not found, or a ``panic!`` if the found answer is malformed.

.. lean:fun:: public def check {α : Type} [ToAnswer α] [ToString α] (id : Nat) (actual : α) : IO Unit

   This function, when run in ``#eval``, will verify your output against the canonical answer. May generate an error or
   ``panic!`` via :lean:fun:`lookup`, or an error if the provided answer is incorrect.

.. literalinclude:: ../../../../lean/Euler/Lib/Answers.lean
   :language: Lean
   :linenos:
