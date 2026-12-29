/-!
# Specimen: a percentage discount on an order total

Rule: a percentage discount never increases the order total,
and a 0% discount leaves it unchanged.

Written for marcean.com as a specimen. The client is fictitious;
the proof below is real and was checked with Lean 4.
-/

/-- Order total in whole pence after a percentage discount, rounded down. -/
def totalAfterDiscount (price percent : Nat) : Nat :=
  price - price * percent / 100

/-- A discount never increases the total. -/
theorem total_le_price (price percent : Nat) :
    totalAfterDiscount price percent ≤ price :=
  Nat.sub_le _ _

/-- A 0% discount leaves the total unchanged. -/
theorem total_zero_percent (price : Nat) :
    totalAfterDiscount price 0 = price := by
  simp [totalAfterDiscount]

#print axioms total_le_price
#print axioms total_zero_percent
