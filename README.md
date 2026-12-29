# Marcean Labs proofs

Machine-checked proofs published by Marcean Labs. Each folder holds the rule in English, the Lean 4 file, and the command that checks it.

## discount

A percentage discount never increases an order total, and a 0% discount leaves it unchanged.

    lean discount/discount.lean

Checked with Lean 4.37.1 (arm64-apple-darwin24.6.0).

`#print axioms` reports no axioms for `total_le_price`, and `propext` only for `total_zero_percent`.

Report: https://marcean.com/sample
