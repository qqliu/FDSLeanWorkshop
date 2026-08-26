/-
Presenter-only workshop demo.

Run from this directory with:

  lake env lean RunLeanDemo.lean
-/

def twice (n : Nat) : Nat := n + n

#eval twice 21

theorem twice_twenty_one : twice 21 = 42 := by
  rfl

#check twice_twenty_one
#print axioms twice_twenty_one
