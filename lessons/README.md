# Foundations lessons

A from-scratch course in reading and writing sound mathematical proofs,
building toward the set theory used in `AbstractAlgebraLean/Ch01_Exercises.lean`.

Format: paper proofs first (plain English + numbered justification tables),
Lean versions added later once the logic is solid. One lesson at a time —
do the exercises at the end of a lesson before moving to the next.

## Roadmap

1. [Propositional logic](./01-propositional-logic.md) — what a proof is, and
   the rules for `∧ ∨ ¬ → ↔` *(current)*
2. Quantifiers — `∀`/`∃`, free vs. bound variables, negation
3. Proof techniques — direct proof, contrapositive, contradiction, cases,
   counterexamples
4. Sets — membership, `⊆`, `=`, `∩`, `∪`, complement, set difference, `∅`
5. More sets — power sets, Cartesian products, indexed families
6. Relations — equivalence relations and partitions
7. Functions — injective, surjective, bijective, composition, inverses,
   images and preimages
8. Induction

After this, return to Judson Ch. 1–2 (`AbstractAlgebraLean/Ch01_Exercises.lean`)
with Lean.

## Topics to revisit in later lessons

Questions that came up early, parked here until the right lesson covers them:

- **Why does `A ⊆ B` use `→` and not `∧`?** `∀x, x ∈ A ∧ x ∈ B` would claim
  *every* object is in both sets, which is almost never true — compare
  Python's `all(x in B for x in A)` (implication) with a filter/comprehension
  (`∧`). Revisit in Lesson 2 (quantifiers) and Lesson 4 (sets).
- **Free vs. bound variables, and why `∀x, x ∈ A → x ∈ B` is itself a
  predicate** — just one with sets (`A`, `B`) as its inputs instead of
  elements. Covered in Lesson 2.
- **The `A ⊆ B ↔ A ∩ B = A` proof** (double inclusion, `ext`) — use as a
  worked example once Lesson 4 introduces `⊆`, `∩`, and set equality.

