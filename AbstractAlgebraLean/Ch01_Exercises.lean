import Mathlib

/-!
# Judson, *Abstract Algebra* — Chapter 1, §1.4 Exercises, in Lean

Every exercise below is a **true** statement (I checked each one compiles
with a full proof before leaving it as `sorry` — see the chapter reference
sheet, `Ch01_Preliminaries.lean`, for the tools you'll need). Your job is to
replace each `sorry` with a real proof. Where the book gives a hint, it's
quoted in a comment above the exercise.

Run `lake build` (or just open this file in the editor) to see which
exercises still say "declaration uses `sorry`" — that's your progress bar.
-/

namespace Judson.Ch01.Exercises

/- ================================================================= -/
/-! ## Exercise 1

`A` = positive evens, `B` = primes, `C` = multiples of 5 (book's hints give
parts (a) and (b); parts (c)/(d) ask only for a description in words, so
there's nothing to formalize for those two). -/

def A1 : Set ℕ := {n | Even n}
def B1 : Set ℕ := {n | n.Prime}
def C1 : Set ℕ := {n | 5 ∣ n}

-- Hint: A ∩ B = {2}.
example : A1 ∩ B1 = {2} := by sorry

-- Hint: B ∩ C = {5}.
example : B1 ∩ C1 = {5} := by sorry

/- ================================================================= -/
/-! ## Exercise 2

`A = {a,b,c}`, `B = {1,2,3}`, `C = {x}`, `D = ∅`. -/

inductive Letter | a | b | c deriving DecidableEq
open Letter

def A2 : Finset Letter := {a, b, c}
def B2 : Finset ℕ := {1, 2, 3}
def C2 : Finset Unit := {()}
def D2 : Finset ℕ := ∅

-- Hint: A × B = {(a,1),(a,2),(a,3),(b,1),(b,2),(b,3),(c,1),(c,2),(c,3)}.
example : A2 ×ˢ B2 =
    {(a,1),(a,2),(a,3),(b,1),(b,2),(b,3),(c,1),(c,2),(c,3)} := by sorry

example : B2 ×ˢ A2 =
    {(1,a),(1,b),(1,c),(2,a),(2,b),(2,c),(3,a),(3,b),(3,c)} := by sorry

example : (A2 ×ˢ B2) ×ˢ C2 =
    {((a,1),()),((a,2),()),((a,3),()),((b,1),()),((b,2),()),((b,3),()),
     ((c,1),()),((c,2),()),((c,3),())} := by sorry

-- Hint: A × D = ∅.
example : A2 ×ˢ D2 = (∅ : Finset (Letter × ℕ)) := by sorry

/- ================================================================= -/
/-! ## Exercise 3

Find nonempty `A`, `B` with `A × B = B × A`. (Try `A = B`.) -/
example : ∃ A B : Finset ℕ, A.Nonempty ∧ B.Nonempty ∧ A ×ˢ B = B ×ˢ A := by sorry

/- ================================================================= -/
/-! ## Exercises 4–16  (set identities)

`A`, `B`, `C` range over subsets of `ℕ` (any type would do). -/

variable (A B C D : Set ℕ)

-- Exercise 4
example : A ∪ ∅ = A := by sorry
example : A ∩ ∅ = ∅ := by sorry

-- Exercise 5
example : A ∪ B = B ∪ A := by sorry
example : A ∩ B = B ∩ A := by sorry

-- Exercise 6
example : A ∪ (B ∩ C) = (A ∪ B) ∩ (A ∪ C) := by sorry

-- Exercise 7
example : A ∩ (B ∪ C) = (A ∩ B) ∪ (A ∩ C) := by sorry

-- Exercise 8
example : A ⊆ B ↔ A ∩ B = A := by sorry

-- Exercise 9
example : (A ∩ B)ᶜ = Aᶜ ∪ Bᶜ := by sorry

-- Exercise 10
-- Hint: rewrite both A \ B and B \ A using complements, then distribute.
example : A ∪ B = (A ∩ B) ∪ (A \ B) ∪ (B \ A) := by sorry

-- Exercise 11
example : (A ∪ B) ×ˢ D = (A ×ˢ D) ∪ (B ×ˢ D) := by sorry

-- Exercise 12
example : (A ∩ B) \ B = ∅ := by sorry

-- Exercise 13
example : (A ∪ B) \ B = A \ B := by sorry

-- Exercise 14
-- Hint: A \ (B ∪ C) = (A ∩ A) ∩ (Bᶜ ∩ Cᶜ) = (A \ B) ∩ (A \ C).
example : A \ (B ∪ C) = (A \ B) ∩ (A \ C) := by sorry

-- Exercise 15
example : A ∩ (B \ C) = (A ∩ B) \ (A ∩ C) := by sorry

-- Exercise 16
example : (A \ B) ∪ (B \ A) = (A ∪ B) \ (A ∩ B) := by sorry

/- ================================================================= -/
/-! ## Exercise 17

Which of the following relations `f : ℚ → ℚ`, given by a formula in `p` and
`q` where `x = p/q`, define a genuine mapping?

```
(a) f(p/q) = (p+1)/(p-2)        (c) f(p/q) = (p+q)/q²
(b) f(p/q) = 3p/3q              (d) f(p/q) = 3p²/(7q²) - p/q
```

Hint (book). (a) Not a map since `f(2/3)` is undefined; (b) this is a map;
(c) not a map, since `f(1/2) = 3/4` but `f(2/4) = 3/8`; (d) this is a map.

**Formalization note.** This exercise does not translate directly into
Lean: Lean's division is *total* (`a / 0 := 0` by convention, see §0.5), so
"undefined" formulas like (a) simply evaluate to `0` instead of failing,
and parts (b)/(d) are automatically well-defined once you work with Lean's
`ℚ` (already stored as a reduced numerator/denominator pair — see the
"well-definedness" discussion in `Ch01_Preliminaries.lean`, §1.2.2). The
genuinely interesting failure mode here — (c)'s dependence on the
*representative* `(p,q)` rather than the value `p/q` — is best practiced
with the `FracPair`/`fracRel` setup from that file. As an exercise, try
this instead: show that `fun (x : FracPair) => x.1.1 + x.1.2` (the
analogue of (c)'s numerator-plus-denominator) does **not** respect
`fracRel`, the way the worked `WellDefinedness` example in the reference
sheet does for `f(p/q) = p`. -/

/- ================================================================= -/
/-! ## Exercise 18

For each `f`, determine injective/surjective, and the range if not onto. -/

-- (a) f(x) = eˣ. Hint: injective, not onto; range = (0,∞).
example : Function.Injective (fun x : ℝ => Real.exp x) := by sorry
example : ¬ Function.Surjective (fun x : ℝ => Real.exp x) := by sorry
example : Set.range (fun x : ℝ => Real.exp x) = {y : ℝ | 0 < y} := by sorry

-- (b) f(n) = n² + 3.
example : ¬ Function.Injective (fun n : ℤ => n ^ 2 + 3) := by sorry
example : ¬ Function.Surjective (fun n : ℤ => n ^ 2 + 3) := by sorry

-- (c) f(x) = sin x. Hint: neither injective nor onto; range = [-1,1].
example : ¬ Function.Injective (fun x : ℝ => Real.sin x) := by sorry
example : ¬ Function.Surjective (fun x : ℝ => Real.sin x) := by sorry
example : Set.range (fun x : ℝ => Real.sin x) = Set.Icc (-1 : ℝ) 1 := by sorry

-- (d) f(n) = n².
example : ¬ Function.Injective (fun n : ℤ => n ^ 2) := by sorry
example : ¬ Function.Surjective (fun n : ℤ => n ^ 2) := by sorry

/- ================================================================= -/
/-! ## Exercise 20

(a) `f : ℕ → ℕ`, one-to-one but not onto. Hint: `f(n) = n+1`.
(b) `f : ℕ → ℕ`, onto but not one-to-one. -/

example : Function.Injective (fun n : ℕ => n + 1) ∧
    ¬ Function.Surjective (fun n : ℕ => n + 1) := by sorry

example : Function.Surjective (fun n : ℕ => n / 2) ∧
    ¬ Function.Injective (fun n : ℕ => n / 2) := by sorry

/- ================================================================= -/
/-! ## Exercise 21

Prove that `(x₁,y₁) ∼ (x₂,y₂)` iff `x₁² + y₁² = x₂² + y₂²` is an
equivalence relation on `ℝ × ℝ`. -/

example : Equivalence (fun p q : ℝ × ℝ => p.1 ^ 2 + p.2 ^ 2 = q.1 ^ 2 + q.2 ^ 2) where
  refl := by sorry
  symm := by sorry
  trans := by sorry

/- ================================================================= -/
/-! ## Exercise 22

Let `f : A → B`, `g : B → C`. -/
section Exercise22
variable {A B C : Type} (f : A → B) (g : B → C)

-- (a) f,g injective ⇒ g∘f injective.
example (hf : Function.Injective f) (hg : Function.Injective g) :
    Function.Injective (g ∘ f) := by sorry

-- (b) g∘f onto ⇒ g onto.
-- Hint: let c ∈ C; then c = (g∘f)(x) = g(f(x)) for some x ∈ A; since f(x) ∈ B, g is onto.
example (h : Function.Surjective (g ∘ f)) : Function.Surjective g := by sorry

-- (c) g∘f injective ⇒ f injective.
example (h : Function.Injective (g ∘ f)) : Function.Injective f := by sorry

-- (d) g∘f injective and f onto ⇒ g injective.
example (h1 : Function.Injective (g ∘ f)) (h2 : Function.Surjective f) :
    Function.Injective g := by sorry

-- (e) g∘f onto and g injective ⇒ f onto.
example (h1 : Function.Surjective (g ∘ f)) (h2 : Function.Injective g) :
    Function.Surjective f := by sorry
end Exercise22

/- ================================================================= -/
/-! ## Exercise 23

`f(x) = (x+1)/(x-1)`. What are the domain and range of `f`? What is `f⁻¹`?
Compute `f ∘ f⁻¹` and `f⁻¹ ∘ f`.
Hint: `f⁻¹(x) = (x+1)/(x-1)` — i.e. `f` is its own inverse! -/
example (x : ℝ) (hx : x ≠ 1) :
    let f : ℝ → ℝ := fun x => (x + 1) / (x - 1)
    f (f x) = x := by sorry

/- ================================================================= -/
/-! ## Exercise 24

Let `f : X → Y`, `A₁, A₂ ⊆ X`, `B₁, B₂ ⊆ Y`. -/
section Exercise24
variable {X Y : Type} (f : X → Y) (A1 A2 : Set X) (B1 B2 : Set Y)

-- (a)
example : f '' (A1 ∪ A2) = f '' A1 ∪ f '' A2 := by sorry

-- (b) — plus an example where equality fails.
example : f '' (A1 ∩ A2) ⊆ f '' A1 ∩ f '' A2 := by sorry

example : ∃ (X Y : Type) (f : X → Y) (A1 A2 : Set X),
    f '' (A1 ∩ A2) ≠ f '' A1 ∩ f '' A2 := by sorry

-- (c), using f ⁻¹' B := {x ∈ X | f x ∈ B}
example : f ⁻¹' (B1 ∪ B2) = f ⁻¹' B1 ∪ f ⁻¹' B2 := by sorry

-- (d)
example : f ⁻¹' (B1 ∩ B2) = f ⁻¹' B1 ∩ f ⁻¹' B2 := by sorry

-- (e)
example : f ⁻¹' (Set.univ \ B1) = Set.univ \ f ⁻¹' B1 := by sorry
end Exercise24

/- ================================================================= -/
/-! ## Exercise 25

Decide whether each relation is an equivalence relation; if so, describe
the partition. -/

-- (a) x ∼ y in ℝ if x ≥ y. Hint: fails to be symmetric.
example : ¬ (∀ x y : ℝ, x ≥ y → y ≥ x) := by sorry

-- (b) m ∼ n in ℤ if mn > 0. Hint: fails to be reflexive (at 0).
example : ¬ (0 : ℤ) * 0 > 0 := by sorry

-- (c) x ∼ y in ℝ if |x - y| ≤ 4. Hint: fails to be transitive.
example : ¬ (∀ x y z : ℝ, |x - y| ≤ 4 → |y - z| ≤ 4 → |x - z| ≤ 4) := by sorry

-- (d) m ∼ n in ℤ if m ≡ n (mod 6). This one *is* an equivalence relation.
example : Equivalence (fun m n : ℤ => m ≡ n [ZMOD 6]) where
  refl := by sorry
  symm := by sorry
  trans := by sorry

/- ================================================================= -/
/-! ## Exercise 26

`(a,b) ∼ (c,d)` iff `a² + b² ≤ c² + d²`. Show `∼` is reflexive and
transitive, but not symmetric. -/
section Exercise26
def r26 (p q : ℝ × ℝ) : Prop := p.1 ^ 2 + p.2 ^ 2 ≤ q.1 ^ 2 + q.2 ^ 2

example : ∀ p, r26 p p := by sorry
example : ∀ p q s, r26 p q → r26 q s → r26 p s := by sorry
example : ¬ ∀ p q, r26 p q → r26 q p := by sorry
end Exercise26

/- ================================================================= -/
/-! ## Exercise 27

An `m × n` matrix gives rise to a well-defined map `ℝⁿ → ℝᵐ`.

**Nothing to formalize here**: in Lean, "`A` gives rise to a map" and
"`A` gives rise to a *well-defined* map" are the same sentence — see
§0.5/§1.2.2 of the reference sheet. Any `A : Matrix (Fin m) (Fin n) ℝ`
already *is* the total function `fun v => A.mulVec v`; there is no extra
well-definedness proof obligation to discharge. -/

/- ================================================================= -/
/-! ## Exercise 28

Find the error in: *"The reflexive property is redundant in the axioms
for an equivalence relation. If x ∼ y, then y ∼ x by the symmetric
property. Using the transitive property, we can deduce that x ∼ x."*

Hint (book). Let `X = ℕ ∪ {√2}` and define `x ∼ y` if `x + y ∈ ℕ`.

We formalize the same idea with `X = ℕ ⊕ Unit` (`Unit` standing in for the
single "extra" point, playing the role of `√2`): declare two points related
exactly when **both** are (tagged as) natural numbers. This relation is
symmetric and transitive for a silly reason — whenever the "extra" point is
involved, the hypothesis of symmetry/transitivity is simply false, so the
implication holds vacuously — but it is not reflexive at the extra point. -/
def X28 := ℕ ⊕ Unit
def r28 (x y : X28) : Prop := ∃ a b : ℕ, x = Sum.inl a ∧ y = Sum.inl b

example : ∀ x y : X28, r28 x y → r28 y x := by sorry
example : ∀ x y z : X28, r28 x y → r28 y z → r28 x z := by sorry
example : ¬ ∀ x : X28, r28 x x := by sorry

/- ================================================================= -/
/-! ## Exercise 29  (Projective Real Line)

Define `(x₁,y₁) ∼ (x₂,y₂)` on `ℝ² \ {(0,0)}` if there is a nonzero `λ`
with `(x₁,y₁) = (λx₂, λy₂)`. Prove `∼` is an equivalence relation. (The
resulting set of equivalence classes is `P(ℝ)`, the projective line.) -/
def PR29 := {p : ℝ × ℝ // p ≠ (0, 0)}
def r29 (x y : PR29) : Prop := ∃ lam : ℝ, lam ≠ 0 ∧ x.1 = (lam * y.1.1, lam * y.1.2)

example (x : PR29) : r29 x x := by sorry
example {x y : PR29} (h : r29 x y) : r29 y x := by sorry
example {x y z : PR29} (hxy : r29 x y) (hyz : r29 y z) : r29 x z := by sorry

end Judson.Ch01.Exercises
