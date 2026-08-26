theorem add_self_eq_two_mul (n : Nat) : n + n = 2 * n := by
  rw [Nat.two_mul]

#check add_self_eq_two_mul
#print axioms add_self_eq_two_mul
