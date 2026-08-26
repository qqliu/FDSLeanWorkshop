open Classical

-- Define a simple proposition: for any proposition P, either P holds or it doesn't
theorem excluded_middle_example (P : Prop) : P ∨ ¬P := by
  exact em P

#check excluded_middle_example
#print axioms excluded_middle_example
