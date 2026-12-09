# Foundations lessons

A from-scratch course in reading and writing sound mathematical proofs,
building toward the set theory used in `AbstractAlgebraLean/Ch01_Exercises.lean`.

Format: paper proofs first (plain English + numbered justification tables),
Lean versions added later once the logic is solid. One lesson at a time —
do the exercises at the end of a lesson before moving to the next.

**Playground:** the [Proof Playground](https://tim-alt-delete.github.io/math-playgrounds/proof-playground.html)
is an interactive checker for Lesson 1's proof tables. It runs in the browser. The
playgrounds live in their own repository, [math-playgrounds](https://github.com/tim-alt-delete/math-playgrounds).

## Roadmap

1. [Propositional logic](./01-propositional-logic.md) — what a proof is, and
   the rules for `∧ ∨ ¬ → ↔` *(done)*
2. [Predicates and quantifiers](./02-predicates-and-quantifiers.md) — `∀`/`∃`,
   free vs. bound variables, negation *(current)*
3. Proof techniques — direct proof, contrapositive, contradiction, cases,
   counterexamples *(not yet written)*
4. Sets — membership, `⊆`, `=`, `∩`, `∪`, complement, set difference, `∅`
   *(not yet written)*
5. More sets — power sets, Cartesian products, indexed families
   *(not yet written)*
6. Relations — equivalence relations and partitions *(not yet written)*
7. Functions — injective, surjective, bijective, composition, inverses,
   images and preimages *(not yet written)*
8. Induction *(not yet written)*

After this, return to Judson Ch. 1–2 (`AbstractAlgebraLean/Ch01_Exercises.lean`)
with Lean.

## Topics to revisit in later lessons

Questions that came up early, parked here until the right lesson covers them:

- **Why does `A ⊆ B` use `→` and not `∧`?** Answered in
  [Lesson 2](./02-predicates-and-quantifiers.md), §2.5.
- **Free vs. bound variables, and why `∀x, x ∈ A → x ∈ B` is itself a
  predicate** — just one with sets (`A`, `B`) as its inputs instead of
  elements. Covered in [Lesson 2](./02-predicates-and-quantifiers.md), §2.4.
- **The `A ⊆ B ↔ A ∩ B = A` proof** (double inclusion, `ext`) — still parked;
  use as a worked example once Lesson 4 introduces `⊆`, `∩`, and set
  equality.

