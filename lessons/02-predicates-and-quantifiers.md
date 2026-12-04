# Lesson 2: Predicates and quantifiers

Lesson 1 worked entirely with propositions — statements that are already
true or false on their own, like `P` and `Q`. This lesson covers statements
that *contain a variable*, like "x > 3", and the words `∀` ("for all") and
`∃` ("there exists") that turn them back into propositions. By the end,
you'll be able to explain precisely why `A ⊆ B` is written with `→` instead
of `∧` — a question from early in this course that got parked until now.

## 2.1 Predicates

Recall from §1.2: a **proposition** is a statement that is true or false.
"x > 3" is not one of those, because its truth depends on what x is. Call x
a **free variable**: a placeholder with no value assigned yet, "free" to be
filled in.

A **predicate** is an expression built from a proposition-shaped pattern
with one or more free variables. Write `P(x)` for "x satisfies property P",
in the same way a function `f(x)` takes an input.

- `P(x)` := "x > 3". `P(5)` is the proposition "5 > 3" (true). `P(1)` is "1 >
  3" (false).
- A predicate becomes a proposition **the moment every free variable is
  replaced by an actual value**. Until then, it's neither true nor false —
  it's a question still waiting for its input.

A predicate can have more than one free variable: `R(x, y)` := "x < y" is a
predicate in two variables, usually called a **relation** (the subject of
Lesson 6). `R(2, 5)` is a true proposition; `R(2)` alone is still a
predicate, since y is still free.

## 2.2 Domain

Every variable ranges over some set of allowed values, called its
**domain**. "x > 3" means something different depending on whether x ranges
over ℕ, ℤ, or ℝ — though in this particular case the truth of any one
substitution doesn't change. The domain matters once you quantify (§2.3):
"every x satisfies P(x)" depends entirely on which values of x are being
checked.

Convention: the domain is often stated once, up front — "let x range over
ℕ" — and then left implicit for the rest of a proof. When a domain isn't
given, assume it from context (a proof about sets usually means x ranges
over some fixed universe of elements).

## 2.3 Quantifiers: turning a predicate into a proposition

Two words attach to a predicate and produce an actual proposition, one that
no longer has a free variable:

| Symbol | Read as | `∀x P(x)` / `∃x P(x)` is true when… |
|---|---|---|
| `∀x, P(x)` | "for all x, P(x)" / "for every x, P(x)" | P(x) is true for **every** x in the domain |
| `∃x, P(x)` | "there exists x such that P(x)" | P(x) is true for **at least one** x in the domain |

Compare with code, since this is the cleanest way to see what each one
claims:

```python
all(P(x) for x in domain)     # ∀x, P(x)
any(P(x) for x in domain)     # ∃x, P(x)
```

- `∀x, x > 3` over ℕ is **false** — `all(x > 3 for x in ℕ)` fails the
  moment x = 0.
- `∃x, x > 3` over ℕ is **true** — `any(x > 3 for x in ℕ)` succeeds at
  x = 4 (or many other values).

A detail worth noticing immediately, because it resurfaces constantly:
**`all([])` is `True`.** A `∀` statement over an **empty domain** is true
automatically, since there's nothing to fail the check. This is called a
**vacuous truth**. (You'll meet it again the moment you prove something
about the empty set.)

## 2.4 Free vs. bound variables

Compare:

| Expression | x is… | What it is |
|---|---|---|
| `x > 3` | **free** — you can plug in a value | a predicate |
| `∀x, x > 3` | **bound** — the `∀` consumes it | a proposition (here, false) |

A quantifier **binds** every occurrence of its variable within its reach, in
the same way a Python comprehension's loop variable only exists inside the
comprehension:

```python
[x for x in range(10)]     # x is bound; meaningless to refer to x after this line
```

Once a variable is bound, renaming it changes nothing: `∀x, x > 3` and
`∀y, y > 3` are the same proposition. A bound variable is a placeholder, not
a name that matters.

**Checking whether something is a proposition or still a predicate:** find
every occurrence of every variable, and check whether each one sits inside
the reach of a matching quantifier. If every occurrence is bound, you have a
proposition. If even one occurrence is free, you have a predicate.

- `∀x, (x > 3 ∧ y > 0)` — x is bound, but **y is still free**. This whole
  expression is a predicate in y, not a proposition. (It says "for every x,
  x > 3 and y > 0" — y hasn't been pinned down.)
- `∀x ∃y, x < y` — both x and y are bound. This is a proposition.

**Scope and parentheses.** A quantifier's reach extends as far as the
parentheses (or, with none, to the end of the enclosing expression) allow.
`∀x, P(x) → Q(x)` binds x across the whole `→`, by the same precedence idea
as §1.3 — the comma after `∀x` doesn't limit its reach, it just separates the
quantifier from its body.

## 2.5 Why `∀` pairs with `→`, and `∃` pairs with `∧`

This is the question that started this whole lesson: why is `A ⊆ B` defined
as `∀x, x ∈ A → x ∈ B`, and not `∀x, x ∈ A ∧ x ∈ B`?

Test the `∧` version on **A = {1}, B = {1, 2}**, where A ⊆ B is true. Check
it at x = 2:

> x ∈ A ∧ x ∈ B, at x = 2: `2 ∈ {1}` is **false**, so the conjunction is
> false.

Since `∀` requires the predicate to hold for **every** x in the domain, one
false case is enough to make `∀x, x ∈ A ∧ x ∈ B` false — even though A really
is a subset of B. The `∧` version secretly claims that **every object in the
domain is in both sets**, which is essentially never true.

The `→` version survives the same test:

> x ∈ A → x ∈ B, at x = 2: the antecedent `2 ∈ {1}` is false, so the whole
> implication is **true** regardless of the consequent (§1.2's truth table
> for →).

`→` is exactly the connective that lets elements **outside A** pass the
check automatically — a false antecedent makes the implication true no
matter what. That's precisely what "every element of A is in B" needs: say
nothing, automatically, about elements that aren't in A.

**The general pattern:**

| Quantifier | Pairs naturally with | Reading |
|---|---|---|
| `∀x, (A(x) → B(x))` | → | "every x satisfying A also satisfies B" — a universal claim, which must handle every x including ones that fail A, and → does that for free |
| `∃x, (A(x) ∧ B(x))` | ∧ | "some x satisfies both A and B" — a single witness needs to pass both checks, which is exactly what ∧ demands |

Mixing these up — `∀` with `∧`, or `∃` with `→` — is one of the most common
beginner errors in writing quantified statements. `∃x, (A(x) → B(x))` is a
real statement too, but it says something much weaker than you'd expect
(it's true as soon as there's a single x failing A(x), since that already
makes the implication true) — one more reason to default to the pairing
above unless you've checked otherwise.

**Restricted quantifier notation.** Because `∀x, x ∈ A → …` and
`∃x, x ∈ A ∧ …` come up constantly, they're abbreviated:

| Full form | Abbreviation |
|---|---|
| `∀x, (x ∈ A → P(x))` | `∀x ∈ A, P(x)` |
| `∃x, (x ∈ A ∧ P(x))` | `∃x ∈ A, P(x)` |

So `A ⊆ B` can be written either as `∀x, x ∈ A → x ∈ B` or, equivalently and
more compactly, `∀x ∈ A, x ∈ B`. Both mean the same thing.

## 2.6 Rules: how to prove a quantified statement, and how to use one

Same format as §1.4: each quantifier has an **intro** rule (how to prove it)
and a **use** rule (what you get once you have it).

| Quantifier | To **prove** it (intro) | Rule name | To **use** it (elim) | Rule name | Cites |
|---|---|---|---|---|---|
| `∀x, P(x)` | Let x be an **arbitrary** element of the domain (§2.7), with no assumption about which one. Prove P(x) for that x. | ∀-intro | Plug in **any specific value** a from the domain: from `∀x, P(x)`, conclude `P(a)`. | ∀-use | 1 line + 1 chosen value |
| `∃x, P(x)` | Produce **one specific value** a (a **witness**) and prove P(a). | ∃-intro | Give the witness a **fresh name** c (§2.7): from `∃x, P(x)`, you may say "let c be such that P(c)". | ∃-use | 1 line + 1 fresh name |

Two points that make these different from the §1.4 rules:

- **∀-intro and ∃-use both introduce a new name**, but under opposite
  constraints. ∀-intro's name must be **arbitrary** — it can't rely on
  anything specific. ∃-use's name must be **fresh** — it can't already be in
  use. §2.7 explains both restrictions and what breaks if you ignore them.
- **∀-use and ∃-intro both let you plug in a value you already know**,
  which is why they're the easier half of each pair, much like ∧-use was
  easier than ∨-use in §1.4.

## 2.7 "Arbitrary" and fresh names

**∀-intro: the variable must be arbitrary.** To prove `∀x, P(x)`, you write
"let x be arbitrary" and then prove P(x) using *only* facts that hold for
every x in the domain — nothing specific to one value. This is exactly what
you did with sets back in the very first conversation of this course: "Let
x ∈ A be arbitrary" was an application of this exact rule, with the
restricted-quantifier form.

**Why this matters:** if your proof of P(x) secretly used something true
only for, say, x = 5, then you haven't proven `∀x, P(x)` — you've proven
`P(5)`. The check: could this same argument be rerun with any other element
of the domain substituted for x, without changing a single line? If yes,
the proof is valid. If the argument silently depends on some specific
property of one particular x, it isn't.

**A stricter technical rule, usually implicit:** the arbitrary variable must
not appear in any assumption that's still open. If you've already assumed
something about a specific x (say, as part of an outer ∃-use), you cannot
turn around and use that same letter for a fresh ∀-intro — the two x's
would get tangled together. In practice this just means: pick names that
are not already in use.

**∃-use: the witness needs a fresh name.** If you know `∃x, P(x)` is true,
you're licensed to say "let c be such that P(c)" — but **c must be a brand
new name**, one that hasn't been used anywhere yet in the proof. If you
reused a name already carrying its own meaning, you'd be sneaking in a false
assumption that your (possibly different) existing object happens to be the
witness.

**A proof that breaks this rule, and why:**

> Claim (false as stated — this is a *non-example*): if `∃x, P(x)` and
> `∃x, Q(x)`, then `∃x, (P(x) ∧ Q(x))`.
>
> Attempted proof: by ∃-use on the first, let c be such that P(c). By ∃-use
> on the second, let **c** be such that Q(c). Then P(c) ∧ Q(c), so
> `∃x, (P(x) ∧ Q(x))`. ✗

The error is reusing the name `c` for the second witness. The first `∃`
only promises *some* element satisfies P; the second only promises *some*
(possibly different) element satisfies Q. Reusing the same letter smuggles
in the unjustified assumption that it's the *same* element both times. The
fix is to use two different fresh names, `c` and `d` — and once you do, the
last step (`P(c) ∧ Q(d)`, therefore `∃x, (P(x) ∧ Q(x))`) no longer goes
through, which is correct: the claim is genuinely false. (§2.11 proves the
statement that *does* hold here, and shows this one is its unsound converse.)

## 2.8 Negating quantifiers

Two equivalences, parallel to De Morgan's laws you may already know from
`¬(P ∧ Q) ⟺ ¬P ∨ ¬Q`:

| Statement | Negation |
|---|---|
| `¬∀x, P(x)` | `∃x, ¬P(x)` |
| `¬∃x, P(x)` | `∀x, ¬P(x)` |

Read the first one in words: "not every x satisfies P" means exactly "some x
fails to satisfy P". That matches intuition directly — if P doesn't hold
universally, there must be at least one counterexample, and conversely a
single counterexample is enough to refute a universal claim.

**This is why a counterexample disproves a `∀` statement.** To disprove
`A ⊆ B`, i.e. to prove `¬∀x, (x ∈ A → x ∈ B)`, §2.8's equivalence says this
is the same as proving `∃x, ¬(x ∈ A → x ∈ B)`. An implication's negation
is `¬(P → Q) ⟺ P ∧ ¬Q` (check this against the truth table in §1.2 — the
only row where `P → Q` is false is P true, Q false). So disproving `A ⊆ B`
reduces to: **find one specific x with x ∈ A and x ∉ B.** That one value is
all ∃-intro needs.

**One step here needs proof by contradiction** (Lesson 1, §1.4). The second
row works both ways with the other rules alone, and so does going from
`∃x, ¬P(x)` to `¬∀x, P(x)`: assume `∀x, P(x)`, and the witness gives a
contradiction. But going from `¬∀x, P(x)` to `∃x, ¬P(x)` is harder, because
nothing tells you which x fails. You assume `¬∃x, ¬P(x)`, use proof by
contradiction to show that every x satisfies P, and that contradicts
`¬∀x, P(x)`. The same is true of `¬(P → Q) ⟺ P ∧ ¬Q` above: getting P out of
`¬(P → Q)` needs proof by contradiction. These are the classical steps that
ordinary mathematics takes for granted.

**Negating through multiple quantifiers:** push the ¬ in from the outside,
one quantifier at a time, flipping each as you pass it:

```
¬∀x ∃y, P(x, y)
= ∃x, ¬∃y, P(x, y)      (flip the ∀)
= ∃x ∀y, ¬P(x, y)       (flip the ∃)
```

## 2.9 Order matters

`∀x ∃y` and `∃y ∀x` are **not** interchangeable. A standard example, with x,
y ranging over ℕ, using `P(x, y)` := "y > x":

| Statement | Reading | Truth value |
|---|---|---|
| `∀x ∃y, P(x, y)` | for every x, **some** y (possibly depending on x) is bigger | **True** — given any x, y = x + 1 works |
| `∃y ∀x, P(x, y)` | **some single** y is bigger than every x | **False** — no natural number is bigger than all natural numbers |

The difference: in `∀x ∃y`, the witness y is allowed to **depend on x** — a
new y can be picked for each x. In `∃y ∀x`, a **single** y has to work for
every x at once, chosen before x is even known. Swapping the order of two
quantifiers can turn a true statement into a false one, so never swap them
without checking.

(`∀x ∀y` and `∀y ∀x` **can** be swapped safely, and so can `∃x ∃y` and
`∃y ∃x` — the issue is specifically mixing `∀` with `∃`.)

## 2.10 Worked example 1

**Claim:** `[∀x, (P(x) → Q(x)) ∧ ∀x, (P(x) → R(x))] → ∀x, (P(x) → (Q(x) ∧ R(x)))`

This is Lesson 1's worked example 2 (§1.10), lifted from fixed propositions
P, Q, R to predicates with a quantifier wrapped around each one. The two new
steps are marked.

| # | Statement | Justification | Have | Owe |
|---|---|---|---|---|
| 1 | · ∀x, (P(x) → Q(x)) ∧ ∀x, (P(x) → R(x)) | Assumption (to prove the main →) | line 1 | ∀x, (P(x) → (Q(x) ∧ R(x))) |
| 2 | · ∀x, (P(x) → Q(x)) | ∧-use on line 1 | + line 2 | same |
| 3 | · ∀x, (P(x) → R(x)) | ∧-use on line 1 | + line 3 | same |
| 4 | · · **let a be arbitrary** | ∀-intro setup (to prove P(a) → (Q(a) ∧ R(a)), for *every* a) | + line 4 | P(a) → (Q(a) ∧ R(a)) |
| 5 | · · P(a) → Q(a) | **∀-use on line 2**, at a | + line 5 | same |
| 6 | · · P(a) → R(a) | **∀-use on line 3**, at a | + line 6 | same |
| 7 | · · · P(a) | Assumption (to prove Q(a) ∧ R(a)) | + line 7 | Q(a) ∧ R(a) |
| 8 | · · · Q(a) | Modus ponens, lines 5 and 7 | + line 8 | same |
| 9 | · · · R(a) | Modus ponens, lines 6 and 7 | + line 9 | same |
| 10 | · · · Q(a) ∧ R(a) | ∧-intro, lines 8 and 9 | + line 10 | goal of innermost scope reached |
| 11 | · · P(a) → (Q(a) ∧ R(a)) | →-intro, lines 7–10 (discharge assumption 7) | + line 11 | same |
| 12 | · ∀x, (P(x) → (Q(x) ∧ R(x))) | **∀-intro, lines 4–11** (a was arbitrary) | + line 12 | [original →] |
| 13 | [original claim] | →-intro, lines 1–12 (discharge assumption 1) | — | done |

Two things to check against §2.6–2.7:

- **Line 4 introduces `a`, an arbitrary name**, not previously used anywhere
  in the proof — satisfying the restriction from §2.7.
- **Line 12's justification cites the whole range 4–11**, exactly like
  →-intro cited a whole range in §1.6 — ∀-intro packages up an entire
  sub-proof (everything proved about the arbitrary a) into one universal
  statement.

**In set terms**, with P(x) := x ∈ A, Q(x) := x ∈ B, R(x) := x ∈ C, this is
exactly:

> If A ⊆ B and A ⊆ C, then A ⊆ B ∩ C.

(This was previewed, without quantifiers, back in Lesson 1 §1.12 — now you
have the actual rules that make it a complete proof rather than an
analogy.)

## 2.11 Worked example 2

**Claim:** `∃x, (P(x) ∧ Q(x)) → (∃x, P(x) ∧ ∃x, Q(x))`

| # | Statement | Justification | Have | Owe |
|---|---|---|---|---|
| 1 | · ∃x, (P(x) ∧ Q(x)) | Assumption (to prove the →) | line 1 | ∃x, P(x) ∧ ∃x, Q(x) |
| 2 | · let c be such that P(c) ∧ Q(c) | ∃-use on line 1 (c fresh) | + line 2 | same |
| 3 | · P(c) | ∧-use on line 2 | + line 3 | same |
| 4 | · Q(c) | ∧-use on line 2 | + line 4 | same |
| 5 | · ∃x, P(x) | ∃-intro, line 3 (witness c) | + line 5 | ∃x, Q(x) |
| 6 | · ∃x, Q(x) | ∃-intro, line 4 (witness c) | + line 6 | both halves reached |
| 7 | · ∃x, P(x) ∧ ∃x, Q(x) | ∧-intro, lines 5 and 6 | + line 7 | goal reached |
| 8 | [original claim] | →-intro, lines 1–7 (discharge assumption 1) | — | done |

### The converse is false — a counterexample

**Claim (false):** `(∃x, P(x) ∧ ∃x, Q(x)) → ∃x, (P(x) ∧ Q(x))`

To disprove a `∀`-free implication like this, by §2.8 it suffices to find
one case where the antecedent is true and the consequent is false — exactly
the disproof strategy from §1.8's fallacy table, one level up.

Let the domain be ℕ, `P(x)` := "x is even", `Q(x)` := "x is odd".

- `∃x, P(x)` is true (e.g. 2 is even). `∃x, Q(x)` is true (e.g. 3 is odd).
  So the antecedent `∃x, P(x) ∧ ∃x, Q(x)` is true.
- `∃x, (P(x) ∧ Q(x))` would require **one** number that's both even and odd.
  No such number exists, so the consequent is false.

Antecedent true, consequent false: the implication is false. The converse
fails because, same as §2.7's broken proof, "some x is even" and "some x is
odd" each supply their *own* witness, and nothing forces those two witnesses
to be the same number.

### Mistakes gallery

| Line | Wrong attempt | Problem | Fix |
|---|---|---|---|
| 2 | "let c be such that P(c)", then later "let c be such that Q(c)" | Reuses the name `c` for a second, unrelated witness (§2.7) | Use a fresh name each time: `c` for the first, `d` for the second |
| 4 (of §2.10) | Proving `P(5) → (Q(5) ∧ R(5))` and calling it `∀x, (P(x) → (Q(x) ∧ R(x)))` | The value 5 isn't arbitrary — the proof wasn't shown to work for every x (§2.7) | Introduce a genuinely unused name, and never use a property specific to one value |
| — | Writing `∀x, (x ∈ A ∧ x ∈ B)` for `A ⊆ B` | `∀` paired with ∧ instead of → — claims every object in the domain is in both sets (§2.5) | `∀x, (x ∈ A → x ∈ B)`, or `∀x ∈ A, x ∈ B` |
| — | Swapping `∀x ∃y` to `∃y ∀x` without checking | Order of mixed quantifiers isn't interchangeable (§2.9) | Re-derive from scratch for the swapped order; don't assume it transfers |

## 2.12 Connection to sets

With the rules from this lesson, the set operations from §1.12 become fully
precise, quantified statements rather than previews:

| Set statement | Fully quantified form |
|---|---|
| A ⊆ B | `∀x, (x ∈ A → x ∈ B)`, or `∀x ∈ A, x ∈ B` |
| x ∈ A ∩ B | `x ∈ A ∧ x ∈ B` (no quantifier yet — this is about one x) |
| x ∈ A ∪ B | `x ∈ A ∨ x ∈ B` |
| A and B overlap (A ∩ B ≠ ∅) | `∃x, (x ∈ A ∧ x ∈ B)` |
| A = ∅ | `∀x, x ∉ A`, i.e. `¬∃x, x ∈ A` |

**Set equality** (`A = B`, meaning `∀x, (x ∈ A ↔ x ∈ B)`) needs one more
piece — the definition of `∩`, `∪`, and `=` themselves as *objects*, not
just statements about membership — which is where Lesson 4 picks up. The
`A ⊆ B ↔ A ∩ B = A` proof from the very start of this course is revisited
there as a worked example, now provable end-to-end with the rules from
Lessons 1 and 2.

---

## Checklist additions

All 8 checks from Lesson 1 still apply. Add these for quantifiers:

9. Does every variable in the **Statement** column fall into one of two
   categories: bound by a quantifier in that same statement, or deliberately
   left free because the line is itself a predicate (rare, and should be
   noted)?
10. If the line introduces a name via **∀-intro**, is that name genuinely
    unused elsewhere, and does the justification avoid relying on any
    property specific to that one value?
11. If the line introduces a name via **∃-use**, is that name **fresh** —
    not already standing for something else in the proof?
12. If a `∀x, P(x) → Q(x)`-shaped claim is being made, is `→` the connective
    joining P and Q — not `∧` (§2.5)?

## Exercises

1. **Free or bound?** For each expression, state whether x and y (if
   present) are free or bound, and whether the whole expression is a
   proposition or a predicate:
   - `x + 1 = 5`
   - `∀x, x + 1 = 5`
   - `∃y, x < y`
   - `∀x ∃y, x < y`

2. **Translate to symbols**, choosing your own predicate names and stating
   the domain:
   - "Every prime greater than 2 is odd."
   - "There is an even prime number."
   - "No natural number is less than 0."

3. **Translate to English**, in a natural sentence (domain: ℕ):
   - `∀x, (Even(x) → ∃y, x = 2 * y)`
   - `¬∃x, (x < 0)`

4. **Negate** each statement from exercise 2, pushing the ¬ all the way in
   using §2.8, and state the result in English too.

5. **Does order matter?** For each pair, state whether swapping `∀` and `∃`
   changes the truth value (domain: ℕ), and justify with one sentence:
   - `∀x ∃y, y = x` vs. `∃y ∀x, y = x`
   - `∀x ∀y, x + y = y + x` vs. `∀y ∀x, x + y = y + x`

6. **Write a table proof**, in the format of §2.10–2.11, with a
   justification on every line, then check it against the checklist:
   > `∀x, (P(x) ∧ Q(x)) → (∀x, P(x) ∧ ∀x, Q(x))`

7. **Disprove with a counterexample.** State a domain and predicates P, Q
   that make this false, and explain which quantifier/connective pairing
   from §2.5 was violated:
   > `(∃x, P(x)) ∧ (∃x, Q(x)) → ∃x, (P(x) ↔ Q(x))`

8. **Fix the broken proof.** The following attempts to prove
   `∀x, (R(x) → ∃y, Q(x, y)) → ∀x, (R(x) → ∃y, Q(x, y))` — trivially true on
   its own, but watch the *middle* of the derivation, where an outer
   ∀-intro's name gets reused. Identify which rule from §2.6 is misapplied,
   and which §2.7 restriction it breaks:

   | # | Statement | (broken) Justification |
   |---|---|---|
   | 1 | · ∀x, (R(x) → ∃y, Q(x, y)) | Assumption |
   | 2 | · · let x be arbitrary | ∀-intro setup, to prove R(x) → ∃y, Q(x, y) |
   | 3 | · · R(x) → ∃y, Q(x, y) | ∀-use on line 1, at x |
   | 4 | · · · R(x) | Assumption, to prove ∃y, Q(x, y) |
   | 5 | · · · ∃y, Q(x, y) | Modus ponens, lines 3 and 4 |
   | 6 | · · · let x be such that Q(x, x) | ∃-use on line 5 |
   | 7 | · · · Q(x, x) | restated from line 6 |

9. **Connect to sets.** Using §2.12, write `A ∩ B ≠ ∅` as a fully quantified
   statement, and write its negation (§2.8) as a fully quantified statement.
   In words, what does the negation say about A and B?
