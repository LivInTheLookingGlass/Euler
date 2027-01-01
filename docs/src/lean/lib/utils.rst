Utils.lean
==========

View source code :source:`lean/Euler/Lib/Utils.lua`

.. lean:fun:: public def isPalindrome (b x : Nat) : Bool

   Returns true iff the digits of a number in base b are symmetric. Note that this inherits the oddities that
   `Mathlib`_ has around bases 0 and 1. See their API docs for more info.

.. literalinclude:: ../../../../lean/Euler/Lib/Utils.lean
   :language: Lean
   :linenos:
