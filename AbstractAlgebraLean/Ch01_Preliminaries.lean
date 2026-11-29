import Mathlib

/-!
# Judson, *Abstract Algebra* — Chapter 1: Preliminaries, in Lean

This file is a **reference sheet**, not a tutorial. It walks through Chapter 1
of Judson's *Abstract Algebra* (book pages 1–17: "A Short Note on Proofs" and
"Sets and Equivalence Relations") and restates every definition, example and
theorem as Lean code, checked by the compiler.

Pair this file with the PDF. Section headers below ("## 1.2.1 ...") match the
book's numbering, and each theorem/example is tagged with its book number
(e.g. `Proposition 1.2.2`) so you can find it in both places.

For each book result you will usually see **two** things:
1. A hand-written Lean proof that follows the book's argument step by step
   (so you can watch it being built in the editor's goal window).
2. A one-line `example` that just invokes the matching Mathlib lemma,
   so you learn the name of the tool the library already gives you.

If you are brand new to Lean, read `§0` and `§0.5` first.
-/

namespace Judson.Ch01

/- ================================================================= -/
/-! ## §0  A five-minute Lean primer

Skip this if you already know Lean. Otherwise, keep it open as a cheat sheet.

**Declarations**
* `def foo := ...`            — define a value or a function.
* `theorem foo : P := proof`  — prove a true statement `P` (`lemma` is a
  synonym for `theorem`; by convention `theorem` is for the "big" results).
* `example : P := proof`      — like `theorem`, but anonymous. Used here for
  every book result, since we don't need to refer back to the name.
* `#check e`                  — print the type of expression `e` (no proof
  needed; just shows you what Lean thinks `e` *is*).
* `#eval e`                   — actually run/compute `e` and print the value.

**Functions**
* `fun x => e` or `fun x ↦ e` — an anonymous function (a "lambda"), the
  Lean spelling of `x ↦ e` from the book.
* `f x`                       — apply `f` to `x` (no parentheses needed).

**Logic.** A `Prop` is a mathematical statement. The connectives you'll see:
* `∀ x, P x`     "for all x, P x"            (`\forall`)
* `∃ x, P x`     "there exists x such that"  (`\exists`)
* `∃! x, P x`    "there exists a unique x"   (`\exists!`)
* `P ∧ Q`, `P ∨ Q`, `¬P`, `P → Q`, `P ↔ Q`    and, or, not, implies, iff.

**Proofs.** Writing `:= by tac1; tac2; ...` enters *tactic mode*: instead of
writing the proof term directly, you manipulate a "goal" step by step. Watch
the goal window in your editor as each tactic runs. Common tactics used in
this file:

| tactic          | effect |
|-----------------|--------|
| `intro x`       | introduce a hypothesis / the `x` in a `∀ x, ...` goal |
| `exact e`       | finish the goal with the exact term/proof `e` |
| `apply f`       | reduce the goal using `f`, leaving `f`'s hypotheses as new goals |
| `constructor`   | split a goal like `P ∧ Q` or `∃ ...` into pieces |
| `obtain ⟨a,h⟩ := e` | destructure a hypothesis `e : ∃ x, P x` (or `P ∧ Q`, etc.) |
| `use a`         | supply the witness `a` for a goal `∃ x, P x` |
| `ext x`         | reduce `A = B` (sets, functions) to "`x ∈ A ↔ x ∈ B`" for a fresh `x` |
| `rfl`           | close a goal that is true by definition |
| `rw [h]`        | rewrite the goal using equation/iff `h` |
| `simp`          | simplify the goal using the library's simp-lemmas |
| `by_contra h`   | start a proof by contradiction; `h` is the negated goal |
| `contrapose!`   | turn "prove `p → q`" into "prove `¬q → ¬p`" |
| `omega`         | decide linear arithmetic goals over `ℤ`/`ℕ` automatically |
| `ring`/`linarith`| close equalities / linear inequalities over ordered fields |
| `decide`        | settle a decidable proposition by computation |

Open this project in VS Code with the "lean4" extension installed; the
*Lean Infoview* panel shows you the live goal state as you move your cursor
through a proof, which is the best way to learn what each tactic does.
-/

/- ================================================================= -/
/-! ## §0.5  Judson ↔ Lean: notation that does **not** match

These are the differences that most often cause confusion for a reader
moving between the book and Lean/Mathlib.

| Judson writes | means | Lean/Mathlib writes | means |
|---|---|---|---|
| `ℕ = {1, 2, 3, …}` | starts at 1 | `ℕ = {0, 1, 2, …}` | starts at **0** |
| `A ⊂ B` | `A` is a subset of `B` (possibly equal) | `A ⊆ B` | subset (possibly equal) |
| | | `A ⊂ B` | **proper** subset (Lean's `⊂` is Judson's "proper subset") |
| `A′` (complement) | `{x ∈ U : x ∉ A}` | `Aᶜ` | same idea, but `U` is the ambient *type*, not a chosen set |
| `f⁻¹(B)` (preimage of a set) | `{x ∈ A : f(x) ∈ B}` | `f ⁻¹' B` | same thing; `f⁻¹` alone means the *inverse function* |
| "`f` is well-defined" | has to be checked by hand for relations built from representatives | n/a | a Lean `def` is automatically well-defined: it is a total, single-valued function by construction. Well-definedness becomes a real proof obligation only when you build a function *out of* a quotient (`Quotient.lift`), see §1.2.3. |
| `π = (1 2 3; 2 1 3)` (permutation of `{1,2,3}`) | 1-indexed | `Equiv.Perm (Fin 3)` with elements `0,1,2` | 0-indexed |
| division by 0 is undefined | | `x / 0 = 0` and `n - m = 0` if `m > n` on `ℕ` | Lean's arithmetic operations are total; look out for this when translating a book formula literally |

Keep this table open the first time through; most "that proof shouldn't
type-check" surprises trace back to one of these rows.
-/

/- ================================================================= -/
/-! ## §1.1  A Short Note on Proofs

Statements are expressions of type `Prop`. Not every expression is a
statement — compare: -/

#check (3 + 56 - 13 + 8 / 2 : ℤ)         -- an expression (a number), not a `Prop`
#check (∀ x : ℝ, 2 * x = 6 ↔ x = 4 : Prop) -- a statement: could be true or false

/-- The statement "2x = 6 exactly when x = 4" is **false**, exactly as the
book argues: evaluate the right-hand side at `x = 4` (it's true, since
`4 = 4`), but then the left-hand side `2 * 4 = 6` is false (`8 ≠ 6`). So the
`↔` fails at `x = 4`. -/
example : ¬ (∀ x : ℝ, 2 * x = 6 ↔ x = 4) := by
  intro h
  have h8 : (2:ℝ) * 4 = 6 := (h 4).mpr rfl
  norm_num at h8

/-- A cleaner, fully worked disproof of a false universal statement
(the book's "convincing argument" idea): every even prime is `2`, but not
every prime is even — one counterexample suffices. -/
example : ¬ (∀ p : ℕ, p.Prime → Even p) := by
  intro h
  have h3 : Even 3 := h 3 (by norm_num)
  norm_num at h3

/-- **Quantifier order matters.** `∀ x, ∃ y, ...` and `∃ y, ∀ x, ...` are
very different statements. Example: every natural number has a successor
greater than it, but there is no single number greater than every number. -/
example : ∀ x : ℕ, ∃ y : ℕ, y > x := fun x => ⟨x + 1, by omega⟩

example : ¬ ∃ y : ℕ, ∀ x : ℕ, y > x := by
  intro ⟨y, hy⟩
  have := hy y
  omega

/-- **Existence and uniqueness** (`∃!`): first show existence, then show
that any two witnesses agree. Example: every real number has a unique
additive inverse. -/
example (x : ℝ) : ∃! y : ℝ, x + y = 0 := by
  refine ⟨-x, by ring, ?_⟩
  intro y hy
  linarith

/-- **Contrapositive**: "if p then q" is the same statement as
"if ¬q then ¬p". Example: if `n^2` is even, then `n` is even — proved by
proving the contrapositive, "if `n` is odd, then `n^2` is odd". -/
example (n : ℕ) (h : Even (n ^ 2)) : Even n := by
  contrapose! h
  obtain ⟨k, hk⟩ := h
  refine ⟨2 * k ^ 2 + 2 * k, ?_⟩
  subst hk
  ring

/-- **Proof by contradiction**: assume the goal is false and derive `False`.
Example: there is no largest natural number. -/
example : ¬ ∃ n : ℕ, ∀ m : ℕ, m ≤ n := by
  rintro ⟨n, hn⟩
  have := hn (n + 1)
  omega

/-- A second, classic example of a contradiction proof: `√2` is irrational
(we just cite Mathlib's proof of this fact, since reproducing Euclid's
argument by hand would be a lengthy detour). -/
example : Irrational (Real.sqrt 2) := Nat.prime_two.irrational_sqrt

/-! The book's vocabulary for proved statements, as Lean keywords:

| Book word     | How it's written here |
|----------------|------------------------|
| proposition    | `example`/`theorem` of moderate importance |
| theorem        | `theorem`, a result of major importance |
| lemma          | `theorem`/`lemma` used to support a later result |
| corollary      | `theorem`/`lemma` proved quickly from an earlier one |
-/

/- ================================================================= -/
/-! ## §1.2.1  Set Theory

A `Set α` is a predicate on `α`: membership `x ∈ A` just means the predicate
holds at `x`. Unlike the book, a Lean set always lives *inside* an ambient
type `α` (there is no "set of everything"). The book's number systems
become *types*:
`ℕ ⊆ ℤ ⊆ ℚ ⊆ ℝ ⊆ ℂ` are related by automatic coercions (`↑`), and Judson's
ℕ starts at 1 while Lean's starts at 0 (see §0.5).
-/

#check (ℕ) -- ℕ = {0,1,2,...}
#check (ℤ) -- ℤ = {...,-1,0,1,...}
#check (ℚ)
#check (ℝ)
#check (ℂ)

-- Set-builder notation, exactly as in the book:
example : Set ℕ := {n | Even n ∧ n > 0}
-- Listing elements, exactly as in the book:
example : Set ℕ := {2, 4, 6}

/-- **Subsets.** `{4,5,8} ⊆ {2,...,9}`, checked by brute-force decision
procedure on finite sets (`Finset`, Mathlib's computable sets). -/
example : ({4, 5, 8} : Finset ℕ) ⊆ {2, 3, 4, 5, 6, 7, 8, 9} := by decide

example : ¬ (({4, 7, 9} : Finset ℕ) ⊆ {2, 4, 5, 8, 9}) := by decide

/-- `ℕ ⊆ ℤ ⊆ ℚ ⊆ ℝ ⊆ ℂ`: every natural number is (via coercion) an integer,
every integer a rational, and so on. Concretely, the composite of all the
coercions agrees with the single coercion straight into `ℂ`. -/
example (n : ℕ) : ((((n : ℤ) : ℚ) : ℝ) : ℂ) = (n : ℂ) := by norm_cast

/-- A much more direct way to say "every natural is an integer": -/
example (n : ℕ) : ∃ m : ℤ, (n : ℤ) = m := ⟨n, rfl⟩

/-- Two sets are equal exactly when each is a subset of the other
(Judson's definition of `A = B`). This is `Set.Subset.antisymm`, and the
reverse direction (`Set.ext`, together with `Set.Subset.antisymm_iff`) is
the standard way to *prove* a set equality: introduce an arbitrary element
and show membership is equivalent on both sides. -/
example (A B : Set ℕ) (h1 : A ⊆ B) (h2 : B ⊆ A) : A = B := Set.Subset.antisymm h1 h2

example (A B : Set ℕ) : A = B ↔ A ⊆ B ∧ B ⊆ A := Set.Subset.antisymm_iff

/-- The empty set is a subset of every set. -/
example (A : Set ℕ) : (∅ : Set ℕ) ⊆ A := Set.empty_subset A

/-! **Operations on sets.** -/

example (A B : Set ℕ) : Set ℕ := A ∪ B    -- union
example (A B : Set ℕ) : Set ℕ := A ∩ B    -- intersection
example (A : Set ℕ) : Set ℕ := Aᶜ         -- complement (in the ambient type)
example (A B : Set ℕ) : Set ℕ := A \ B    -- difference

/-- `A ∪ B = {x : x ∈ A or x ∈ B}` and `A ∩ B = {x : x ∈ A and x ∈ B}`,
worked for concrete finite sets. -/
example : (({1, 3, 5} : Finset ℕ) ∪ {1, 2, 3, 9}) = {1, 2, 3, 5, 9} := by decide
example : (({1, 3, 5} : Finset ℕ) ∩ {1, 2, 3, 9}) = {1, 3} := by decide

/-- Indexed unions/intersections, `⋃ i, A i` and `⋂ i, A i`
(the book's `⋃_{i=1}^n A_i`). -/
example (A : Fin 3 → Set ℕ) : Set ℕ := ⋃ i, A i
example (A : Fin 3 → Set ℕ) : Set ℕ := ⋂ i, A i

/-- **Disjoint sets.** `A` and `B` are disjoint exactly when `A ∩ B = ∅`.
Example: the evens and the odds are disjoint. -/
example : Disjoint {n : ℕ | Even n} {n : ℕ | Odd n} := by
  rw [Set.disjoint_iff]
  rintro n ⟨he, ho⟩
  simp only [Set.mem_ofPred_eq] at he ho
  rw [Nat.even_iff] at he
  rw [Nat.odd_iff] at ho
  omega

example (A B : Set ℕ) : Disjoint A B ↔ A ∩ B = ∅ := Set.disjoint_iff_inter_eq_empty

/-! **Example 1.2.1.** With `U = ℝ`, `A = (0,3]` and `B = [2,4)`:
`A ∩ B = [2,3]`, `A ∪ B = (0,4)`, `A \ B = (0,2)`, `A′ = (-∞,0] ∪ (3,∞)`. -/
section Example_1_2_1
open Set
example : (Set.Ioc (0:ℝ) 3) ∩ (Set.Ico 2 4) = Set.Icc 2 3 := by
  ext x
  simp only [mem_inter_iff, mem_Ioc, mem_Ico, mem_Icc]
  constructor
  · rintro ⟨⟨_, h2⟩, ⟨h3, _⟩⟩; exact ⟨h3, h2⟩
  · rintro ⟨h1, h2⟩; exact ⟨⟨by linarith, h2⟩, ⟨h1, by linarith⟩⟩

example : (Set.Ioc (0:ℝ) 3) ∪ (Set.Ico 2 4) = Set.Ioo 0 4 := by
  ext x
  simp only [mem_union, mem_Ioc, mem_Ico, mem_Ioo]
  constructor
  · rintro (⟨h1, h2⟩ | ⟨h3, h4⟩)
    · exact ⟨h1, by linarith⟩
    · exact ⟨by linarith, h4⟩
  · rintro ⟨h1, h2⟩
    by_cases h : x ≤ 3
    · exact Or.inl ⟨h1, h⟩
    · exact Or.inr ⟨by linarith [not_le.mp h], h2⟩
end Example_1_2_1

/-! **Proposition 1.2.2** (six set identities). Each part is proved by hand
(following the book's element-chasing style, or a direct identity when
that's shorter), then cited from Mathlib. -/
section Proposition_1_2_2
variable (A B C : Set ℕ)

-- (1) A ∪ A = A, A ∩ A = A, A \ A = ∅.
example : A ∪ A = A := by ext x; simp
example : A ∩ A = A := by ext x; simp
example : A \ A = ∅ := by ext x; simp

example : A ∪ A = A := Set.union_self A
example : A ∩ A = A := Set.inter_self A
example : A \ A = ∅ := Set.sdiff_self

-- (2) A ∪ ∅ = A, A ∩ ∅ = ∅.
example : A ∪ ∅ = A := by ext x; simp
example : A ∩ ∅ = ∅ := by ext x; simp

example : A ∪ ∅ = A := Set.union_empty A
example : A ∩ ∅ = ∅ := Set.inter_empty A

-- (3) Associativity.
example : A ∪ (B ∪ C) = (A ∪ B) ∪ C := by ext x; simp [or_assoc]
example : A ∩ (B ∩ C) = (A ∩ B) ∩ C := by ext x; simp [and_assoc]

example : A ∪ B ∪ C = A ∪ (B ∪ C) := Set.union_assoc A B C
example : A ∩ B ∩ C = A ∩ (B ∩ C) := Set.inter_assoc A B C

-- (4) Commutativity.
example : A ∪ B = B ∪ A := by ext x; simp [or_comm]
example : A ∩ B = B ∩ A := by ext x; simp [and_comm]

example : A ∪ B = B ∪ A := Set.union_comm A B
example : A ∩ B = B ∩ A := Set.inter_comm A B

-- (5) A ∪ (B ∩ C) = (A ∪ B) ∩ (A ∪ C).
example : A ∪ (B ∩ C) = (A ∪ B) ∩ (A ∪ C) := by
  ext x
  simp only [Set.mem_union, Set.mem_inter_iff]
  tauto

example : A ∪ B ∩ C = (A ∪ B) ∩ (A ∪ C) := Set.union_inter_distrib_left A B C

-- (6) A ∩ (B ∪ C) = (A ∩ B) ∪ (A ∩ C).
example : A ∩ (B ∪ C) = (A ∩ B) ∪ (A ∩ C) := by
  ext x
  simp only [Set.mem_inter_iff, Set.mem_union]
  tauto

example : A ∩ (B ∪ C) = A ∩ B ∪ A ∩ C := Set.inter_union_distrib_left A B C
end Proposition_1_2_2

/-! **Theorem 1.2.3 (De Morgan's Laws).**
`(A ∪ B)′ = A′ ∩ B′` and `(A ∩ B)′ = A′ ∪ B′`.
Hand proof of part (1), following the book's "show both inclusions" style,
then both parts cited from Mathlib. -/
section DeMorgan
variable (A B : Set ℕ)

example : (A ∪ B)ᶜ = Aᶜ ∩ Bᶜ := by
  apply Set.Subset.antisymm
  · intro x hx
    simp only [Set.mem_compl_iff, Set.mem_union] at hx
    push Not at hx
    exact ⟨hx.1, hx.2⟩
  · intro x hx
    simp only [Set.mem_inter_iff, Set.mem_compl_iff] at hx
    simp only [Set.mem_compl_iff, Set.mem_union]
    push Not
    exact hx

example : (A ∪ B)ᶜ = Aᶜ ∩ Bᶜ := Set.compl_union A B
example : (A ∩ B)ᶜ = Aᶜ ∪ Bᶜ := Set.compl_inter A B
end DeMorgan

/-- **Example 1.2.4.** `(A \ B) ∩ (B \ A) = ∅`. -/
example (A B : Set ℕ) : (A \ B) ∩ (B \ A) = ∅ := by
  ext x
  simp only [Set.mem_inter_iff, Set.mem_sdiff, Set.mem_empty_iff_false, iff_false]
  rintro ⟨⟨hA, _⟩, ⟨_, hA'⟩⟩
  exact hA' hA

/- ================================================================= -/
/-! ## §1.2.2  Cartesian Products and Mappings -/

/-- **Cartesian product of sets**, `A ×ˢ B = {(a,b) : a ∈ A and b ∈ B}`
(the pair type `α × β` is the product of the ambient *types*; `A ×ˢ B` is
the product of two particular *sets*). -/
example (A : Set ℕ) (B : Set ℤ) : Set (ℕ × ℤ) := A ×ˢ B

/-- **Example 1.2.5.** `A = {x,y}`, `B = {1,2,3}`: `A ×ˢ B` has six pairs,
and `A ×ˢ ∅ = ∅`. -/
example :
    (({0, 1} : Finset ℕ) ×ˢ ({1, 2, 3} : Finset ℕ)) =
      {(0,1), (0,2), (0,3), (1,1), (1,2), (1,3)} := by decide

example (A : Finset ℕ) : A ×ˢ (∅ : Finset ℕ) = ∅ := by simp

/-- The `n`-fold product `A₁ × ⋯ × Aₙ`: in Lean this is most naturally a
function out of `Fin n` (an "`n`-tuple" is a function from the index set
`{0,...,n-1}` to the values), matching the book's `(a₁,…,aₙ)`. `ℝ³` is
`Fin 3 → ℝ` (or, equivalently, `Matrix (Fin 3) Unit ℝ`/`EuclideanSpace`, but
`Fin 3 → ℝ` is the bare set-theoretic version Judson describes). -/
example : Type := Fin 3 → ℝ

/-! **Relations and mappings.** The book defines a *relation* from `A` to
`B` as any subset of `A × B`, and a *mapping* (function) as a relation in
which every `a ∈ A` is paired with exactly one `b ∈ B`. We can express the
book's relation-as-a-set-of-pairs directly: -/

/-- "This set of pairs is a function" — exactly Judson's definition, stated
for a relation `R ⊆ A × B` given as a set of pairs. -/
def IsFunctionalRelation {A B : Type} (R : Set (A × B)) : Prop :=
  ∀ a : A, ∃! b : B, (a, b) ∈ R

/-! **Example 1.2.6.** `f = {(1,a),(2,b),(3,c)}` is a function;
`g = {(1,a),(1,b),(2,b),(3,c)}` is not, since `1` is sent to two values. -/
section Example_1_2_6
inductive Dom3 | one | two | three deriving DecidableEq
inductive Cod3 | a | b | c deriving DecidableEq
open Dom3 Cod3

def f126 : Set (Dom3 × Cod3) := {(one, a), (two, b), (three, c)}
def g126 : Set (Dom3 × Cod3) := {(one, a), (one, b), (two, b), (three, c)}

example : IsFunctionalRelation f126 := by
  intro x
  cases x <;> simp [f126]

example : ¬ IsFunctionalRelation g126 := by
  intro h
  obtain ⟨b0, _, huniq⟩ := h one
  have h1 : (one, Cod3.a) ∈ g126 := by simp [g126]
  have h2 : (one, Cod3.b) ∈ g126 := by simp [g126]
  have ea : Cod3.a = b0 := huniq Cod3.a h1
  have eb : Cod3.b = b0 := huniq Cod3.b h2
  exact absurd (ea.trans eb.symm) (by decide)
end Example_1_2_6

/-! In ordinary Lean code you essentially never build a function this way.
Instead you give `f : A → B` directly as a `def`/`fun`, which is
*automatically* single-valued at every point — that part of "is this a
function?" is free. The interesting content of Judson's definition becomes
relevant again only for quotients (see §1.2.3): building a function
*out of* a quotient by picking a representative is where
"well-definedness" has to be checked by hand. -/

/-! **Well-definedness.** The relation `f(p/q) = p` is not well-defined on
fractions, since `1/2 = 2/4` as fractions but the two "numerators" disagree.
We model "fractions before reducing" as pairs `(p, q)` with `q ≠ 0`, related
by `Example 1.2.21`'s relation `(p,q) ∼ (r,s) ↔ ps = qr`, and show that
"take the first coordinate" does not respect this relation. -/
section WellDefinedness
def FracPair := {pq : ℤ × ℤ // pq.2 ≠ 0}
def fracRel (x y : FracPair) : Prop := x.1.1 * y.1.2 = x.1.2 * y.1.1

example : fracRel ⟨(1, 2), by norm_num⟩ ⟨(2, 4), by norm_num⟩ := by
  show (1:ℤ) * 4 = 2 * 2; norm_num

/-- So `(1,2) ∼ (2,4)`, but "take the numerator" sends them to `1` and `2`:
the map does **not** descend to a well-defined map on equivalence classes. -/
example : ¬ ∀ x y : FracPair, fracRel x y → x.1.1 = y.1.1 := by
  intro h
  have := h ⟨(1,2), by norm_num⟩ ⟨(2,4), by norm_num⟩ (by show (1:ℤ)*4 = 2*2; norm_num)
  simp at this
end WellDefinedness

/-- **Image/range of a function.** `f(A) = {f(a) : a ∈ A}` is `f '' A`;
the range of the whole function is `Set.range f`. -/
example (f : ℕ → ℤ) (A : Set ℕ) : Set ℤ := f '' A
example (f : ℕ → ℤ) : Set ℤ := Set.range f

/-! **Injective / surjective / bijective.** -/
#check @Function.Injective   -- a1 ≠ a2 → f a1 ≠ f a2 (equivalently: f a1 = f a2 → a1 = a2)
#check @Function.Surjective  -- ∀ b, ∃ a, f a = b
#check @Function.Bijective   -- Injective ∧ Surjective

/-! **Example 1.2.8.** `f : ℤ → ℚ`, `f(n) = n/1`, is injective but not
surjective. `g : ℚ → ℤ`, "take the numerator of the fraction in lowest
terms", is surjective but not injective — and note that this `g` is
*exactly* Lean's `Rat.num`, since Lean's `ℚ` is already stored in lowest
terms with a positive denominator (the well-definedness issue above is
built into the type itself). -/
section Example_1_2_8
example : Function.Injective (fun n : ℤ => (n : ℚ)) := by
  intro a b h
  simp only at h
  exact_mod_cast h

example : ¬ Function.Surjective (fun n : ℤ => (n : ℚ)) := by
  intro h
  obtain ⟨n, hn⟩ := h (1/2)
  simp only at hn
  have hden : (n : ℚ).den = 1 := by simp
  rw [hn] at hden
  norm_num at hden

example : Function.Surjective (fun q : ℚ => q.num) := by
  intro n
  exact ⟨(n : ℚ), by simp⟩

example : ¬ Function.Injective (fun q : ℚ => q.num) := by
  intro h
  have h12 : ((1:ℚ)/2).num = ((1:ℚ)/3).num := by norm_num
  have := h h12
  norm_num at this
end Example_1_2_8

/-- **Composition.** `(g ∘ f)(x) = g(f(x))`. -/
example (f : ℕ → ℤ) (g : ℤ → ℚ) : ℕ → ℚ := g ∘ f

/-- **Example 1.2.11.** `f(x) = x²`, `g(x) = 2x+5`: `f∘g ≠ g∘f` in general. -/
example : ((fun x : ℝ => x ^ 2) ∘ (fun x => 2 * x + 5)) ≠
          ((fun x : ℝ => 2 * x + 5) ∘ (fun x => x ^ 2)) := by
  intro h
  have := congrFun h 0
  simp only [Function.comp_apply] at this
  norm_num at this

/-- **Example 1.2.12.** `f(x) = x³` and `g(x) = x^(1/3)` are inverse to
each other (so here, unusually, `f ∘ g = g ∘ f`). -/
example (x : ℝ) : (x ^ (3:ℕ)) ^ ((1:ℝ)/3) = x ∨ x < 0 := by
  by_cases hx : 0 ≤ x
  · left
    rw [← Real.rpow_natCast x 3, ← Real.rpow_mul hx]
    norm_num
  · right; linarith [not_le.mp hx]

/-- **Example 1.2.13 / 1.2.18.** A 2×2 matrix `A` gives a linear map
`Tₐ(x,y) = (ax+by, cx+dy)`, i.e. matrix–vector multiplication. We model
`ℝ²` concretely as `ℝ × ℝ` (as in the book) rather than `Fin 2 → ℝ`, since
that matches `TA (x, y) = (ax + by, cx + dy)` literally. -/
def linMap (a b c d : ℝ) : ℝ × ℝ → ℝ × ℝ :=
  fun p => (a * p.1 + b * p.2, c * p.1 + d * p.2)

/-- With `A = [[3,1],[5,2]]`, the inverse map is given by `A⁻¹ = [[2,-1],[-5,3]]`,
and composing the two linear maps gives the identity. -/
example : (linMap 2 (-1) (-5) 3) ∘ (linMap 3 1 5 2) = id := by
  funext p
  simp only [linMap, Function.comp_apply, id]
  ext <;> ring

/-- `T_B` given by `B = [[3,0],[0,0]]` has **no** inverse: it collapses the
plane onto the `x`-axis, so it is neither injective nor surjective. -/
example : ¬ Function.Injective (linMap 3 0 0 0) := by
  intro h
  have := h (a₁ := (0,0)) (a₂ := (0,1)) (by simp [linMap])
  simp at this

example : ¬ Function.Surjective (linMap 3 0 0 0) := by
  intro h
  obtain ⟨p, hp⟩ := h (0, 1)
  simp only [linMap, Prod.mk.injEq] at hp
  exact absurd hp.2 (by norm_num)

/-! **Permutations** (Examples 1.2.14, 1.2.19). A permutation of a finite
set is `Equiv.Perm`; Lean indexes `{1,2,3}` as `Fin 3 = {0,1,2}` (§0.5). The
book's `π = (1 2 3; 2 1 3)` (swapping `1` and `2`, fixing `3`) becomes: -/
section Permutations
def pi1219 : Equiv.Perm (Fin 3) := Equiv.swap 0 1

example : pi1219 0 = 1 := by decide
example : pi1219 1 = 0 := by decide
example : pi1219 2 = 2 := by decide

/-- Its inverse (Example 1.2.19) is itself, since swaps are self-inverse: -/
example : pi1219.symm = pi1219 := by decide
end Permutations

/-! **Theorem 1.2.15.** Composition is associative, and preserves
injective/surjective/bijective. -/
section Theorem_1_2_15
variable {A B C D : Type} (f : A → B) (g : B → C) (h : C → D)

example : h ∘ (g ∘ f) = (h ∘ g) ∘ f := rfl  -- true by definition in Lean!

example (hf : Function.Injective f) (hg : Function.Injective g) :
    Function.Injective (g ∘ f) := by
  intro a1 a2 heq
  exact hf (hg heq)

example (hf : Function.Injective f) (hg : Function.Injective g) :
    Function.Injective (g ∘ f) := hg.comp hf

example (hf : Function.Surjective f) (hg : Function.Surjective g) :
    Function.Surjective (g ∘ f) := by
  intro c
  obtain ⟨b, hb⟩ := hg c
  obtain ⟨a, ha⟩ := hf b
  exact ⟨a, by simp [Function.comp_apply, ha, hb]⟩

example (hf : Function.Surjective f) (hg : Function.Surjective g) :
    Function.Surjective (g ∘ f) := hg.comp hf

example (hf : Function.Bijective f) (hg : Function.Bijective g) :
    Function.Bijective (g ∘ f) := hg.comp hf
end Theorem_1_2_15

/-- **Identity, inverse functions.** `idS` sends every `s` to itself; a map
`g` is *the* inverse of `f` if `g ∘ f = id` and `f ∘ g = id`. A simple
example: negation is its own inverse on `ℤ`. -/
def IsInverse {A B : Type} (f : A → B) (g : B → A) : Prop :=
  g ∘ f = id ∧ f ∘ g = id

example : IsInverse (fun x : ℤ => -x) (fun x : ℤ => -x) := by
  constructor <;> funext x <;> simp

/-! The book glosses over domains here: `x ↦ x^(1/3)` is genuinely the
inverse of `x ↦ x³` on all of `ℝ` (using the real cube root, which is
defined for negative numbers too), but Lean's `Real.rpow` with a fractional
exponent is only well-behaved for `0 ≤ x`. This is a real (if minor) gap
between the book's informal treatment and a literal formalization — a good
first example of how being precise in Lean surfaces hidden assumptions! The
honest Lean statement: -/
example (x : ℝ) (hx : 0 ≤ x) : (x ^ (3:ℕ)) ^ ((1:ℝ)/3) = x := by
  rw [← Real.rpow_natCast x 3, ← Real.rpow_mul hx]
  norm_num

/-- **Example 1.2.17.** `log` and `exp` are mutually inverse (on the domain
where both are defined: all of `ℝ` for `exp`, and `(0,∞)` for `log`). -/
example (x : ℝ) (hx : 0 < x) : Real.exp (Real.log x) = x := Real.exp_log hx
example (x : ℝ) : Real.log (Real.exp x) = x := Real.log_exp x

/-- **Theorem 1.2.20.** A map is invertible iff it is bijective.
Hand proof following the book (forward: build `g` from the two equations;
backward: construct `g` from injectivity + surjectivity, using choice to
pick a preimage for each `b`), then the Mathlib citation. -/
example {A B : Type} (f : A → B) :
    (∃ g : B → A, g ∘ f = id ∧ f ∘ g = id) ↔ Function.Bijective f := by
  constructor
  · rintro ⟨g, hgf, hfg⟩
    refine ⟨fun a1 a2 h => ?_, fun b => ⟨g b, congrFun hfg b⟩⟩
    have e1 : g (f a1) = a1 := congrFun hgf a1
    have e2 : g (f a2) = a2 := congrFun hgf a2
    rw [← e1, ← e2, h]
  · intro hf
    exact ⟨Function.surjInv hf.2,
      funext fun a => Function.leftInverse_surjInv hf a,
      funext fun b => Function.rightInverse_surjInv hf.2 b⟩

example {A B : Type} (f : A → B) :
    Function.Bijective f ↔ ∃ g, Function.LeftInverse g f ∧ Function.RightInverse g f :=
  Function.bijective_iff_has_inverse

/- ================================================================= -/
/-! ## §1.2.3  Equivalence Relations and Partitions

A relation `∼` on a type `α` is *equivalence* if it is reflexive,
symmetric and transitive. Mathlib bundles these three properties in the
structure `Equivalence`, and an equivalence relation *together with* the
underlying type is a `Setoid` (the type that makes `≈` and quotients work).
-/

#print Equivalence
#print Setoid

/-! **Example 1.2.21 (fractions).** `p/q ∼ r/s ↔ ps = qr`, on pairs of
integers with nonzero second coordinate (the `FracPair` type from §1.2.2).
Transitivity needs the "cancel a nonzero factor" step the book uses. -/
section Example_1_2_21
instance fracSetoid : Setoid FracPair where
  r := fracRel
  iseqv := by
    refine ⟨fun x => ?_, fun {x y} h => ?_, fun {x y z} hxy hyz => ?_⟩
    · show x.1.1 * x.1.2 = x.1.2 * x.1.1
      ring
    · show y.1.1 * x.1.2 = y.1.2 * x.1.1
      have h' : x.1.1 * y.1.2 = x.1.2 * y.1.1 := h
      linear_combination -h'
    · obtain ⟨⟨p, q⟩, hq⟩ := x
      obtain ⟨⟨r, s⟩, hs⟩ := y
      obtain ⟨⟨t, u⟩, hu⟩ := z
      have hxy' : p * s = q * r := hxy
      have hyz' : r * u = s * t := hyz
      show p * u = q * t
      have hs' : s ≠ 0 := hs
      have key : (p * u) * s = (q * t) * s := by linear_combination u * hxy' + q * hyz'
      exact mul_right_cancel₀ hs' key
end Example_1_2_21

/-- **A general pattern**, underlying Examples 1.2.22 and 1.2.23: for *any*
function `k : α → β`, "`x ∼ y` iff `k x = k y`" is automatically an
equivalence relation. Mathlib calls this `Setoid.ker k`. -/
example {α β : Type} (k : α → β) : Setoid α := Setoid.ker k

/-- **Example 1.2.22.** Two differentiable functions are equivalent if they
have the same derivative; this is `Setoid.ker deriv`. -/
noncomputable example : Setoid (ℝ → ℝ) := Setoid.ker deriv

/-- **Example 1.2.23.** `(x₁,y₁) ∼ (x₂,y₂)` iff `x₁²+y₁² = x₂²+y₂²`
("same distance from the origin"); this is `Setoid.ker` of the
squared-distance function. -/
noncomputable example : Setoid (ℝ × ℝ) :=
  Setoid.ker (fun p : ℝ × ℝ => p.1 ^ 2 + p.2 ^ 2)

/-! **Example 1.2.24 (similar matrices).** `A ∼ B` iff `B = P A P⁻¹` for
some invertible `P`. We define this by hand for `n × n` matrices over a
field, prove it is an equivalence relation following the book's argument,
and check the book's own numerical example. -/
section Example_1_2_24
open Matrix

variable {n : Type} [Fintype n] [DecidableEq n] {K : Type} [Field K]

def MatSimilar (A B : Matrix n n K) : Prop :=
  ∃ P : Matrix n n K, IsUnit P.det ∧ P * A * P⁻¹ = B

example (A : Matrix n n K) : MatSimilar A A := by
  refine ⟨1, ?_, ?_⟩ <;> simp

example {A B : Matrix n n K} (h : MatSimilar A B) : MatSimilar B A := by
  obtain ⟨P, hP, hPAB⟩ := h
  refine ⟨P⁻¹, Matrix.isUnit_nonsing_inv_det_iff.mpr hP, ?_⟩
  rw [Matrix.nonsing_inv_nonsing_inv P hP, ← hPAB]
  rw [Matrix.mul_assoc, Matrix.mul_assoc, Matrix.nonsing_inv_mul _ hP, Matrix.mul_one,
    ← Matrix.mul_assoc, Matrix.nonsing_inv_mul _ hP, Matrix.one_mul]

example {A B C : Matrix n n K} (hAB : MatSimilar A B) (hBC : MatSimilar B C) :
    MatSimilar A C := by
  obtain ⟨P, hP, hPAB⟩ := hAB
  obtain ⟨Q, hQ, hQBC⟩ := hBC
  refine ⟨Q * P, ?_, ?_⟩
  · rw [Matrix.det_mul]; exact hQ.mul hP
  · rw [Matrix.mul_inv_rev, ← hQBC, ← hPAB]
    simp only [Matrix.mul_assoc]

/-- The book's numerical example: `A = [[1,2],[-1,1]]`, `B = [[-18,33],[-11,20]]`,
`P = [[2,5],[1,3]]`. Since `det P = 1`, `P` is invertible, and one checks
`P * A = B * P` (equivalent to `P * A * P⁻¹ = B` once `P` is known
invertible, and avoids computing `P⁻¹` by hand). -/
example :
    let A : Matrix (Fin 2) (Fin 2) ℤ := !![1, 2; -1, 1]
    let B : Matrix (Fin 2) (Fin 2) ℤ := !![-18, 33; -11, 20]
    let P : Matrix (Fin 2) (Fin 2) ℤ := !![2, 5; 1, 3]
    P.det = 1 ∧ P * A = B * P := by decide
end Example_1_2_24

/-- **Equivalence classes and partitions.** `[x] = {y : y ∼ x}`, a
*partition* is a collection of nonempty, pairwise-disjoint sets whose union
is everything. -/
def EqClass {α : Type} (s : Setoid α) (x : α) : Set α := {y | s.r y x}

def IsPartition {α : Type} (P : Set (Set α)) : Prop :=
  (∀ X ∈ P, X.Nonempty) ∧
  (∀ X ∈ P, ∀ Y ∈ P, X ≠ Y → X ∩ Y = ∅) ∧
  (⋃ X ∈ P, X) = Set.univ

-- Mathlib's version, used from here on:
#check @Setoid.IsPartition  -- ∅ ∉ c ∧ ∀ a, ∃! b ∈ c, a ∈ b  (equivalent formulation)

/-! **Theorem 1.2.25**, direction 1: the equivalence classes of `∼` form a
partition. Hand proof of the two nontrivial facts (classes cover `α`, and
distinct classes are disjoint), then the Mathlib citation. -/
section Theorem_1_2_25
variable {α : Type} (s : Setoid α)

example (x : α) : x ∈ EqClass s x := s.refl' x

example (x y : α) (h : EqClass s x ∩ EqClass s y ≠ ∅) : EqClass s x = EqClass s y := by
  obtain ⟨z, hzx, hzy⟩ := Set.nonempty_iff_ne_empty.mpr h
  have hxy : s.r x y := s.trans' (s.symm' hzx) hzy
  ext w
  constructor
  · intro hw; exact s.trans' hw hxy
  · intro hw; exact s.trans' hw (s.symm' hxy)

example : Setoid.IsPartition s.classes := Setoid.isPartition_classes s

/-- **Theorem 1.2.25**, direction 2 (converse): a partition gives rise to
an equivalence relation whose classes are the original pieces. This is
`Setoid.mkClasses`. -/
example (c : Set (Set α)) (h : ∀ a, ∃! b ∈ c, a ∈ b) : Setoid α := Setoid.mkClasses c h
end Theorem_1_2_25

/-- **Corollary 1.2.26.** Two equivalence classes are either disjoint or
equal — immediate from the proof above (it's the contrapositive). -/
example {α : Type} (s : Setoid α) (x y : α) :
    EqClass s x = EqClass s y ∨ EqClass s x ∩ EqClass s y = ∅ := by
  by_cases h : EqClass s x ∩ EqClass s y = ∅
  · exact Or.inr h
  · left
    obtain ⟨z, hzx, hzy⟩ := Set.nonempty_iff_ne_empty.mpr h
    have hxy : s.r x y := s.trans' (s.symm' hzx) hzy
    ext w
    exact ⟨fun hw => s.trans' hw hxy, fun hw => s.trans' hw (s.symm' hxy)⟩

/-! **Quotients.** Once you have a `Setoid`, Lean's `Quotient` type *is*
"the set of equivalence classes" — this is the native way equivalence
classes are used throughout later chapters (e.g. ℤ/nℤ, cosets, quotient
groups). `Quotient.mk s x` is the class of `x`. -/
example {α : Type} (s : Setoid α) (x : α) : Quotient s := Quotient.mk s x

/-! **Example 1.2.30 (congruence mod n).** `r ≡ s (mod n)` iff `n ∣ (r-s)`.
Proved an equivalence relation by hand, matching the book's argument
exactly, then linked to Mathlib's `Int.ModEq`. -/
section CongruenceModN
def congMod (n : ℤ) (r s : ℤ) : Prop := n ∣ (r - s)

example (n : ℤ) : Equivalence (congMod n) where
  refl := fun r => by simp [congMod]
  symm := fun {r s} h => by
    obtain ⟨k, hk⟩ := h
    exact ⟨-k, by linarith⟩
  trans := fun {r s t} h1 h2 => by
    obtain ⟨k, hk⟩ := h1
    obtain ⟨l, hl⟩ := h2
    exact ⟨k + l, by linarith⟩

-- The book's worked check: 41 ≡ 17 (mod 8), since 41 − 17 = 24 = 8 · 3.
example : congMod 8 41 17 := ⟨3, by norm_num⟩

-- Mathlib's version of the same relation:
example : (41:ℤ) ≡ 17 [ZMOD 8] := by decide

-- The classes of ≡ (mod 3) partition ℤ into [0], [1], [2] — preview of `ZMod 3`:
example : Nonempty (ZMod 3) := ⟨0⟩
example : (2 : ZMod 3) + 2 = 1 := by decide  -- [2] + [2] = [1], arithmetic on classes
end CongruenceModN

/- ================================================================= -/
/-! ## §1.3  Reading Questions (with short answers)

1. *What do relations and mappings have in common?* Both are subsets of a
   Cartesian product `A × B`. (In Lean, a relation is `R : A → B → Prop`,
   literally a predicate on pairs — the same data as a subset of `A × B`.)

2. *What makes relations and mappings different?* A mapping additionally
   requires that every `a ∈ A` appears with **exactly one** `b` (existence
   and uniqueness) — `IsFunctionalRelation` above states this precisely.

3. *The three defining properties of an equivalence relation.* Reflexive:
   `∀ x, x ∼ x`. Symmetric: `∀ x y, x ∼ y → y ∼ x`. Transitive:
   `∀ x y z, x ∼ y → y ∼ z → x ∼ z`. (`Equivalence` bundles exactly these.)

4. *What is the big deal about equivalence relations?* They are exactly
   the same data as a partition (Theorem 1.2.25): every equivalence
   relation chops the set into disjoint, exhaustive pieces, and every such
   partition comes from some equivalence relation. In Lean this
   correspondence is realised by `Setoid` ↔ `Setoid.classes` ↔
   `Setoid.mkClasses`.

5. *A general technique for proving two sets are equal.* Show `A ⊆ B` and
   `B ⊆ A` (`Set.Subset.antisymm`), or equivalently pick an arbitrary
   element and show membership in `A` is equivalent to membership in `B`
   (the `ext` tactic automates exactly this step).
-/

/- ================================================================= -/
/-! ## Appendix: quick lookup table

| Concept (Judson)                         | Lean / Mathlib name |
|---|---|
| set                                       | `Set α` |
| `x ∈ A`, `{x : P x}`                      | `x ∈ A`, `{x \| P x}` |
| `A ⊂ B` (subset)                          | `A ⊆ B` |
| `A = B`                                   | `Set.ext`, `Set.Subset.antisymm` |
| `∅`                                       | `∅` (`Set.empty_subset`) |
| `A ∪ B`, `A ∩ B`, `A′`, `A \ B`           | `A ∪ B`, `A ∩ B`, `Aᶜ`, `A \ B` |
| disjoint                                  | `Disjoint`, `Set.disjoint_iff` |
| De Morgan's laws                          | `Set.compl_union`, `Set.compl_inter` |
| `A × B`, `A₁ × ⋯ × Aₙ`                     | `A ×ˢ B` (sets); `α × β`, `Fin n → α` (types) |
| relation `R ⊆ A × B`                      | `R : A → B → Prop` (curried) or `Set (A × B)` |
| mapping/function                          | `f : A → B` (always total & single-valued) |
| image `f(A)`, range                        | `f '' A`, `Set.range f` |
| preimage `f⁻¹(B)`                          | `f ⁻¹' B` |
| one-to-one / onto / bijective             | `Function.Injective`/`Surjective`/`Bijective` |
| composition `g ∘ f`                       | `g ∘ f` |
| identity map                              | `id` |
| inverse function                          | `Function.LeftInverse`/`RightInverse`, `Equiv` (`≃`) |
| permutation                               | `Equiv.Perm α` |
| equivalence relation                      | `Equivalence r` |
| `∼` together with its type                | `Setoid α` |
| equivalence class `[x]`                   | `Setoid.classes`, or `{y \| s.r y x}` |
| partition                                 | `Setoid.IsPartition` |
| equivalence classes ↔ partitions          | `Setoid.isPartition_classes`, `Setoid.mkClasses` |
| set of equivalence classes                | `Quotient s`, `Quotient.mk s x` |
| congruence mod n                          | `Int.ModEq`, notation `a ≡ b [ZMOD n]`, `ZMod n` |
| similar matrices                          | `IsConj` (group-theoretic version), §1.2.3 `Similar` here |
-/

end Judson.Ch01
