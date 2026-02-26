# Carmichael Totient Conjecture

A Lean 4 formalization scaffold for Carmichael's totient conjecture.

## The Conjecture

Carmichael's conjecture states that no value of Euler's totient function has a
unique preimage among positive integers.

In Lean, we formalize this as:

`∀ n : Nat, ¬ ∃! m : Nat, 0 < m ∧ Nat.totient m = n`.

The positivity side condition is essential because `Nat.totient 0 = 0` in
Mathlib, while the classical conjecture is about positive integers.

## Structure

| Module | Contents | Sorry count |
|--------|----------|-------------|
| `CarmichaelTotient.Defs` | Core predicates for unique and multiple preimages | 0 |
| `CarmichaelTotient.Basic` | Explicit non-uniqueness for `n = 1, 2` and helper lemmas | 0 |
| `CarmichaelTotient.SmallCases` | Combined theorem for `n ≤ 2` | 0 |
| `CarmichaelTotient.Conjecture` | Main open conjecture statement | 1 |

## Building

```sh
lake update && lake build
```
