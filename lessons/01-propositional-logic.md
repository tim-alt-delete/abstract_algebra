# Lesson 1: What a proof is, and the rules of logic

> **Try it interactively:** the [Proof Playground](https://tim-alt-delete.github.io/math-playgrounds/proof-playground.html)
> checks proofs written in this lesson's table format line by line. It also
> shows the main connective of any statement, finds counterexample rows for
> invalid arguments, and loads the worked examples, exercises, and drills
> below. Open the file in a browser.

## 1.1 What counts as a proof

A **proof** is a list of statements. **Each line must be one of these:**

1. **An assumption** you're allowed to make at that point (rules below say when)
2. **A definition, an axiom, or a theorem already proved**
3. **Something that follows from earlier lines by an inference rule**

Nothing else is allowed. "It's obvious", "it looks true in examples", and "I
checked a truth table in my head" are not on the list. In practice,
mathematicians skip small steps when writing, but every step they skip could
be filled in using these three kinds of lines.

**One more rule: each line uses exactly one rule.** If you catch yourself
describing a line with "and then" ("I take P → Q out of the ∧, *and then*
apply modus ponens"), that's two lines, not one. Split it. This keeps every
line checkable on its own, without having to reconstruct a chain of
reasoning in your head.

The inference rules are chosen to be **sound**: if the earlier lines are
true, the new line is guaranteed to be true. That is why a proof convinces
you. Truth carries forward from one line to the next, and no step can lose
it.

## 1.2 Propositions, and the vocabulary of a proof

A **proposition** is a statement that is either true or false.

- "7 is prime": a proposition (true)
- "2 + 2 = 5": a proposition (false)
- "x > 3": **not yet** a proposition, because its truth depends on x. x is a
  **free variable**: a placeholder with no value assigned yet. An
  expression like this, built from a proposition-shaped pattern but with a
  free variable in it, is called a **predicate**. Turning predicates into
  propositions, with "for all x" or "there exists x", is the subject of
  [Lesson 2](./02-predicates-and-quantifiers.md).

For now we use letters P, Q, R for propositions and combine them with
**connectives**:

| Symbol | Read as | True when… |
|---|---|---|
| P ∧ Q | P and Q | both are true |
| P ∨ Q | P or Q | at least one is true (inclusive "or") |
| ¬P | not P | P is false |
| P → Q | if P then Q | P is false, or Q is true (only false when P is T and Q is F) |
| P ↔ Q | P iff Q | P and Q have the same truth value |

A short glossary, since getting these words right makes everything else
easier to say precisely:

| Term | Meaning |
|---|---|
| **Antecedent** | The left side of an →. In P → Q, the antecedent is P. |
| **Consequent** | The right side of an →. In P → Q, the consequent is Q. |
| **Hypothesis** / **assumption** | Something you're *given* or you *assume*, not something you prove. In a proof of P → Q, P becomes a hypothesis the moment you assume it. |
| **Claim** / **goal** / **theorem** | The statement you are trying to prove. Never call this a "hypothesis" — a hypothesis is something you start *from*, a claim is something you're working *toward*. |
| **Main connective** | The connective applied last when the whole statement is built up, i.e. the one with the loosest grouping (see §1.3). It determines which rule from §1.4 starts the proof. |

## 1.3 Precedence: how to read a statement with no parentheses

Connectives have a precedence order, like arithmetic. In `2 + 3 × 4`,
multiplication goes first, so it means `2 + (3 × 4)`. Logic works the same
way. From tightest to loosest:

| Precedence | Connective |
|---|---|
| 1 (tightest) | ¬ |
| 2 | ∧ |
| 3 | ∨ |
| 4 | → |
| 5 (loosest) | ↔ |

Since ∧ binds tighter than →, `P → Q ∧ R` means **P → (Q ∧ R)**, not
`(P → Q) ∧ R`. These are different statements — check it yourself with
P = F, Q = F, R = F:

| Reading | Value |
|---|---|
| P → (Q ∧ R) | F → F = **T** (a false antecedent makes the whole implication true) |
| (P → Q) ∧ R | (F → F) ∧ F = T ∧ F = **F** |

One is true and the other false under the same assignment, so the two
readings are not equivalent. The parentheses matter.

One more convention: → groups to the **right**. `P → Q → R` means
`P → (Q → R)`.

**Advice:** while you're learning, write parentheses even when precedence
makes them optional. Nobody marks you down for extra parentheses, and they
prevent exactly this kind of confusion.

**Finding the main connective.** Fully parenthesize the statement first,
then look for the outermost pair. Example:

> (P → Q) ∧ (P → R) → P → (Q ∧ R)

Step by step: ∧ binds tighter than →, so `(P → Q) ∧ (P → R)` is one block.
→ groups right, so `P → (Q ∧ R)` is another block. Fully parenthesized:
**[(P → Q) ∧ (P → R)] → [P → (Q ∧ R)]**. The outermost connective is the
middle →, so that's the main connective — the proof of this statement
starts by assuming the left block (§1.4).

## 1.4 The rules: how to prove each connective and how to use it

This table answers "what is and isn't allowed." Each connective has two
rules, and each rule has a **name** you cite in a justification:

- **Introduce (builds the connective):** what you must do to prove a
  statement of this form
- **Use / eliminate (takes the connective apart):** what you may conclude
  once you have it

**To prove each connective (intro rules)** — what you must do to build a
statement of this form:

| Connective | To **prove** it | Rule name | Cites |
|---|---|---|---|
| **P ∧ Q** | Prove P. Prove Q. | ∧-intro | 2 lines |
| **P → Q** | **Assume P**, then derive Q. | →-intro | the whole sub-proof (a range) |
| **P ∨ Q** | Prove P. **Or** prove Q. | ∨-intro | 1 line |
| **¬P** | **Assume P**, then derive ⊥ (a contradiction). | ¬-intro | a sub-proof ending in ⊥ |
| **P ↔ Q** | Prove P → Q. Prove Q → P. | ↔-intro | 2 lines (the two →'s) |
| **⊥ (contradiction)** | Derive some R and ¬R. That's ¬-use in the next table. | — | — |

**To use each connective (elim rules)** — what you may conclude once you
already have it:

| Connective | To **use** it | Rule name | Cites |
|---|---|---|---|
| **P ∧ Q** | Conclude P. Or conclude Q. | ∧-use (∧-elim) | 1 line |
| **P → Q** | From P → Q **and** P, conclude Q. | **Modus ponens** (→-use) | 2 lines |
| **P ∨ Q** | **Cases:** if P lets you derive R, and Q lets you derive R, then from P ∨ Q conclude R. | ∨-use (cases) | the disjunction plus 2 sub-proofs |
| **¬P** | From P and ¬P, conclude ⊥. | ¬-use | 2 lines |
| **P ↔ Q** | From P ↔ Q and P, conclude Q (and the other way). | ↔-use | 2 lines |
| **⊥ (contradiction)** | From ⊥, conclude anything. | ex falso | 1 line (the ⊥) |

**Writing a contradiction.** A contradiction gets its own line in a proof,
written **⊥** (read "bottom"): a statement that is always false. ¬-use is how
you get a ⊥ line, and three rules consume one: ¬-intro (a box that ends in ⊥
proves the negation of its assumption), ex falso (from ⊥, anything follows),
and proof by contradiction (below).

Memorize the pattern, not just the table: **every connective has exactly one
intro rule (builds it) and one use rule (takes it apart)**, and they are
opposites. (Proof by contradiction, below, is the one rule outside this
pattern.) ∧-intro takes two separate lines and glues them together;
∧-use takes a glued line and splits it apart. →-intro takes an entire
sub-proof and packages it into a single implication line; modus ponens
unpacks an implication using one more fact. If you're not sure which one you
need, ask: *am I building this connective, or do I already have it and want
to use it?*

**A quick test for any line you're unsure about:** is the connective **new**
on this line — did it not appear in any earlier line you're citing? Then
it's an **intro** rule. Or did you start from an earlier line that already
had the connective, and the result has it removed or reduced? Then it's a
**use** rule. For example, in a line justified "→-intro, lines 1–6", the →
is new — it didn't exist on line 1 by itself. In a line justified "∨-use,
line 1, …", the ∨ from line 1 is gone from the conclusion — it's been used
up, not built.

A few more points to notice:

- **The proof of a statement follows the shape of the statement.** To prove
  an "→", you assume. To prove an "∧", you split into two parts. Look at the
  main connective of your goal (§1.3), and the table tells you how to start.
  Worked example 2 (§1.10) follows this pattern throughout: the main → gets
  "assume", its ∧ consequent gets split into two halves.
- **Using ∨ is harder than using ∧.** From P ∨ Q you don't know *which* one
  holds, so you must handle both cases.
- **¬P is "P leads to a contradiction".** That's why proving a "not" starts
  with assuming the positive statement.
- **Modus ponens needs two separate lines, not one.** From P → Q alone you
  cannot conclude Q — you also need P on its own line. "P → Q is true" tells
  you nothing about whether P itself is true.

### One more rule: proof by contradiction

The rules in the two tables can't prove everything that is true in every
row. The simplest example: from ¬¬P they can't get back to P. Try it: assume
¬P, and ¬-use with ¬¬P gives ⊥ at once. But ¬-intro then gives ¬¬P, which is
what you started with. ¬-intro only ever *adds* a ¬, and no rule in the
tables turns ¬¬P back into P. So there is one more rule:

| Goal | To **prove** it | Rule name | Cites |
|---|---|---|---|
| **any statement P** | **Assume ¬P**, then derive ⊥. | proof by contradiction | the whole sub-proof (a range) |

| # | Statement | Justification |
|---|---|---|
| 1 | ¬¬P | Given |
| 2 | · ¬P | Assumption (for contradiction) |
| 3 | · ⊥ | ¬-use, lines 2 and 1 |
| 4 | P | Proof by contradiction, lines 2–3 (discharge assumption 2) |

Compare it with ¬-intro. Both close a box that ends in ⊥:

- **¬-intro:** the box assumes P, and you conclude **¬P**. A ¬ is added.
- **Proof by contradiction:** the box assumes **¬P**, and you conclude P. A ¬
  is removed.

**When to use it.** Try the other rules first. Reach for proof by
contradiction when you owe a single letter, or an ∨ where you can't get
either side on its own and there is no ∨ to split into cases. Assume the
negation of what you owe. Now you owe ⊥, and the negated goal is one more
fact to work forward from. Worked example 3c (§1.11) needs it three times.

**It isn't circular reasoning.** §1.6 warns against assuming the conclusion.
Here you assume its *negation*, and show that it leads to ⊥.

**Why it's a separate rule.** It isn't tied to any connective, so it doesn't
fit the intro/use pattern. Logic with every rule except this one is called
**intuitionistic**. Adding it gives **classical** logic, which is the logic
ordinary mathematics uses. You may meet it in other forms: **double negation
elimination** (¬¬P ⊢ P, the example above) or the **law of the excluded
middle** (⊢ P ∨ ¬P). Any one of the three lets you prove the other two. A few
statements need it, such as one direction of De Morgan's law,
¬(P ∧ Q) → ¬P ∨ ¬Q, and (¬Q → ¬P) → (P → Q). The proof playground's
Reference tab marks which standard argument forms need it. In Lean, the
`by_contra` tactic is this rule.

## 1.5 Goals vs. available facts

At every point in a proof, you are juggling two different lists. Mixing them
up is one of the easiest mistakes to make, so track them explicitly:

- **Available / "have"** — everything you're allowed to use right now:
  assumptions still in scope, plus anything already derived from them.
- **Goal / "owe"** — the statement you still need to produce.

You **use** things on the have-list (the elim rules) and you **prove**
things on the owe-list (the intro rules). Never do the reverse — if
something is already on the have-list, you don't need to (and can't) prove
it again.

Each time you assume something to start an intro rule, it moves onto the
have-list, and the goal shrinks. For the statement in §1.3's example:

| Step | New item on "have" | New "goal" |
|---|---|---|
| start | — | [(P → Q) ∧ (P → R)] → [P → (Q ∧ R)] |
| assume the antecedent | (P → Q) ∧ (P → R) | P → (Q ∧ R) |
| assume *that* antecedent | P | Q ∧ R |

The goal keeps shrinking as you peel off antecedents. Once the goal is small
enough to get from the have-list directly (here, Q ∧ R from P → Q, P → R,
and P), you start closing the assumptions back up in reverse order (§1.6).

**Two ways to make progress:**
- **Working backward:** look at the goal's main connective, and let §1.4's
  "intro" column tell you what to assume or split into.
- **Working forward:** look at what's on the have-list, and let §1.4's
  "use"/"elim" column tell you what you can extract from it.

Most proofs are a mix of both: work backward until assuming gets you stuck,
then work forward from the have-list until you can reach the shrunk goal.

## 1.6 Assumptions have a scope

This rule causes the most mistakes, so it gets its own section.

When you write "Assume P" to prove P → Q, **P is only available until you
reach Q**. Once the sub-proof is done, the assumption is **discharged**:
what you have now is "P → Q", not "P". You can't use P again afterward.

That's why written proofs use indentation or phrases like "Suppose… Then…
Hence P → Q." The indentation marks where the assumption is in effect. In
the tables in this lesson, **each line gets one `·` for every box it is
inside**. The assumption that opens a box is inside that box, so it gets the
new `·` too. A line inside two boxes gets `· ·`. The line that closes a box
(for example with →-intro) has one fewer `·` than the lines inside it. A line
with no `·` is outside every box, and the last line of a finished proof
always has none.

```
1. Assume P.                       ┐ P available here
2.   ...                           │
3.   Q                             ┘
4. Therefore P → Q.                  P is NO LONGER available
```

Assuming something you're not allowed to assume (often the conclusion
itself) is the classic error called **circular reasoning**.

**A box produces a result.** Everything inside a box is conditional on its
assumption: "suppose P, then ... Q" never says P is true, only that *if* P
were, Q would be. Closing the box records that conditionality as a single
new line outside it, and which line depends on the rule:

| Box | Closed by | New line (outside the box) |
|---|---|---|
| assume P, last line Q | →-intro | P → Q |
| assume P, last line ⊥ | ¬-intro | ¬P |
| assume ¬P, last line ⊥ | proof by contradiction | P |
| two boxes (assume A, assume B), same last line C | ∨-use | C (given A ∨ B) |

Only that new line survives. The lines inside the box can't be used on their
own afterward, and the assumption P itself is never established: it lives on
only as the left side of P → Q (or inside ¬P). Think of the box as a small
sub-proof with the assumption as its input and the last line as its output.

**If you have nested assumptions, close them innermost first, like closing
parentheses.** If you assumed P and then, inside that, assumed P as well
(say, X then Y), you must discharge Y before you discharge X. You cannot
close the outer one while the inner one is still open.

**Discharging a line does not remove it from the proof.** It only means you
can't *use* it as a bare fact afterward. The lines are still there, and
**any rule that closes an assumption must cite the entire sub-proof it
packages up**, as a range from the assumption to the conclusion — including
any further nested assumptions inside it. This applies to every rule in
§1.4 whose "Cites" column says "a range" or "a sub-proof": →-intro, ¬-intro,
proof by contradiction, and ∨-use (which closes **two** sub-proofs at once, so
it cites two ranges, plus the disjunction line that licensed the cases in the
first place).

For example, if assumption 1 contains a nested
assumption 2 that gets discharged at line 7, and the outer goal is reached
at line 8, then closing assumption 1 cites **lines 1–8**, not "1, 3–8" —
line 2 is part of the block being packaged, even though it was already
discharged at line 8.

## 1.7 Writing a justification

A justification has a fixed shape:

> **rule name**, **line number(s) it uses**

Not a restatement of why the rule is sound, not a vague verb, and not just
numbers with no rule. Below are justifications that look plausible but are
not acceptable, with the reason each one fails.

| Written justification | Problem |
|---|---|
| "Must be true" / "obviously true" | Names no rule. This is an argument about truth values, which is the *reason* a rule is sound, not a citation of the rule itself. A reader can't check it mechanically. |
| "Derive Q" | "Derive" isn't a rule name — every line in a proof is derived somehow. Say *how*: which rule, which lines. |
| "Modus ponens, line 3" (citing only the implication) | Modus ponens needs **two** lines: the implication **and** its antecedent on a line by itself. One line is never enough. |
| "Modus ponens, lines 2 and 5" (citing the line itself) | A justification can only cite **earlier** lines. Citing the line being justified is circular. |
| "∧-use, line 4" when line 4 says P → Q | Wrong connective for the rule. ∧-use only applies to a line whose main connective is ∧. |
| "Modus ponens, lines 2–7" to close an assumption and produce an →-statement | Wrong rule for what's being produced. Modus ponens never outputs a new →; it only strips one away. Building an → is always →-intro, and it cites the **whole range**, not two lines. |
| "Modus ponens, lines 2, 7" (skips the nested lines) when closing a sub-proof that ran from 2 to 7 | The range must be contiguous. Discharging an inner assumption partway through doesn't remove those lines from the block being packaged — see §1.6. |
| "¬-intro, lines 2–5" to conclude P from a box that assumed ¬P | ¬-intro adds a ¬: from that box it gives ¬¬P, not P. To remove the ¬ and conclude P, the rule is **proof by contradiction** (§1.4). |
| "P and Q" in the Statement column | Use the symbol ∧, not the word "and" (similarly ∨ for "or", ¬ for "not"). Keeps every line unambiguous and matches how the goal itself is written. |

**A justification you can trust looks like one of these:**

> ∧-use, line 1
> Modus ponens, lines 2 and 3
> →-intro, lines 2–7 (discharge assumption 2)

## 1.8 Common moves that are not allowed

| Fallacy | Form | Why it's invalid |
|---|---|---|
| **Affirming the consequent** | P → Q, Q ⊢ P | "If it rained, the ground is wet. The ground is wet. So it rained." A sprinkler could have done it. |
| **Denying the antecedent** | P → Q, ¬P ⊢ ¬Q | "If it rained, the ground is wet. It didn't rain. So the ground is dry." The sprinkler again. |
| **Converse** | P → Q ⊢ Q → P | Same mistake in another form. |
| **Splitting an "or"** | P ∨ Q ⊢ P | You don't know *which* one holds. |
| **Circular reasoning** | assume the goal | The conclusion appears among the assumptions. |

(⊢ is read as "therefore" or "lets you conclude".)

How to check: **find one assignment of T/F where every premise is true and
the conclusion is false.** If you can, the argument is invalid. For
affirming the consequent, take P = F and Q = T.

## 1.9 Worked example 1

**Claim:** (P → Q) ∧ (Q → R) → (P → R)

The main connective is → (the middle one), so by the table: **assume the
left side and derive the right side.**

| # | Statement | Justification |
|---|---|---|
| 1 | · (P → Q) ∧ (Q → R) | Assumption (to prove the outer →) |
| 2 | · P → Q | ∧-use on 1 |
| 3 | · Q → R | ∧-use on 1 |
| 4 | · · P | Assumption (to prove P → R) |
| 5 | · · Q | Modus ponens, 2 and 4 |
| 6 | · · R | Modus ponens, 3 and 5 |
| 7 | · P → R | →-intro, lines 4–6 (discharge assumption 4) |
| 8 | (P → Q) ∧ (Q → R) → (P → R) | →-intro, lines 1–7 (discharge assumption 1) |

Note on the table's columns: the **Statement** column always holds the bare
proposition, never the word "assume" — that information lives in the
**Justification** column instead (see lines 1 and 4, both assumptions).
Keeping the statement column pure makes it easy to scan down and read off
what has actually been established at each line. "Assume"/"suppose" is the
right word to use once you translate the table into English prose (below).

**The same proof in English:**

> Suppose P → Q and Q → R. To show P → R, suppose P. By the first
> assumption, Q. By the second, R. Hence P → R. ∎

The table and the paragraph are the same proof. The paragraph just leaves
out the justification column. **For now, always write the table.** It will
make you good at the paragraphs later.

## 1.10 Worked example 2

**Claim:** [(P → Q) ∧ (P → R)] → [P → (Q ∧ R)]

The main connective is the middle →, found in §1.3. Assume the left side and
derive the right side.

| # | Statement | Justification | Have (after this line) | Owe |
|---|---|---|---|---|
| 1 | · (P → Q) ∧ (P → R) | Assumption (to prove the main →) | line 1 | P → (Q ∧ R) |
| 2 | · · P | Assumption (to prove P → (Q ∧ R)) | lines 1, 2 | Q ∧ R |
| 3 | · · P → Q | ∧-use on line 1 | + line 3 | Q ∧ R |
| 4 | · · P → R | ∧-use on line 1 | + line 4 | Q ∧ R |
| 5 | · · Q | Modus ponens, lines 2 and 3 | + line 5 | Q ∧ R (half done) |
| 6 | · · R | Modus ponens, lines 2 and 4 | + line 6 | Q ∧ R (both halves) |
| 7 | · · Q ∧ R | ∧-intro, lines 5 and 6 | + line 7 | goal of inner scope reached |
| 8 | · P → (Q ∧ R) | →-intro, lines 2–7 (discharge assumption 2) | lines 1, 8 | [(P → Q) ∧ (P → R)] → [P → (Q ∧ R)] |
| 9 | [(P → Q) ∧ (P → R)] → [P → (Q ∧ R)] | →-intro, lines 1–8 (discharge assumption 1) | — | done |

Line 9 matches the original claim exactly and no assumptions remain open, so
the proof is complete. ∎

**The same proof in English:**

> Suppose P → Q and P → R. To show P → (Q ∧ R), suppose P. Then Q by the
> first assumption and R by the second, so Q ∧ R. ∎

### Mistakes gallery

Each row shows a plausible wrong first attempt at one of the lines above,
next to the fix and why.

| Line | Wrong attempt | Problem | Fix |
|---|---|---|---|
| 1 | Statement: "Assume (P → Q) ∧ (P → R)" | "Assume" put in the Statement column instead of the Justification column (§1.7) | Statement: `(P → Q) ∧ (P → R)`. Justification: `Assumption (to prove the main →)` |
| 2 | Justification: "we must prove (P → Q) ∧ (P → R)" | Confuses the have-list with the owe-list (§1.5) — line 1 is already available, not something still to prove | The goal after line 1 is `P → (Q ∧ R)`; assuming P is how you start proving *that* |
| 3 | "P → Q (statement 1)" used directly with modus ponens | Modus ponens applied straight to a piece of an ∧, without first splitting the ∧ onto its own line — two rules in one step (§1.1, §1.7) | First take `P → Q` out of line 1 with ∧-use (line 3), *then* apply modus ponens separately (line 5) |
| 5 | Justification: "Follows from statement 3" | Modus ponens needs **two** lines (the implication and its antecedent), and only one was cited (§1.7) | `Modus ponens, lines 2 and 3` |
| 8 | Justification: "Modus ponens, lines 2 and 7" | Modus ponens never produces a new →, and it only ever cites two lines, not a whole sub-proof (§1.4, §1.7) | `→-intro, lines 2–7 (discharge assumption 2)` |
| 9 | Justification: "→-intro, lines 1, 3–8" | Range isn't contiguous — discharging assumption 2 at line 8 doesn't remove line 2 from the block being packaged (§1.6) | `→-intro, lines 1–8 (discharge assumption 1)` |

## 1.11 Worked example 3

**Claim:** (P ∨ Q) → (Q ∨ P)

The main connective is the middle →. Assume the left side, derive the right
side. This one introduces **∨-use (cases)** — the first rule so far that
closes **two** sub-proofs instead of one.

| # | Statement | Justification |
|---|---|---|
| 1 | · P ∨ Q | Assumption (to prove the main →) |
| 2 | · · P | Assumption (case 1 of cases on line 1) |
| 3 | · · Q ∨ P | ∨-intro, line 2 |
| 4 | · · Q | Assumption (case 2 of cases on line 1) |
| 5 | · · Q ∨ P | ∨-intro, line 4 |
| 6 | · Q ∨ P | ∨-use (cases), line 1, lines 2–3, lines 4–5 |
| 7 | (P ∨ Q) → (Q ∨ P) | →-intro, lines 1–6 (discharge assumption 1) |

**The case boxes are siblings, not nested.** Case 2 does not have access to
the assumption from case 1 — each case starts completely fresh, with only
whatever was available before line 1's cases began:

```
1  P ∨ Q              Assumption
   ┌ 2  P              ← case 1 box (opens and closes)
   └ 3  Q ∨ P
   ┌ 4  Q              ← case 2 box (P is NOT available here)
   └ 5  Q ∨ P
6  Q ∨ P              ∨-use, combining both boxes with line 1
7  (P ∨ Q) → (Q ∨ P)  →-intro, closing line 1
```

Line 6's justification needs **three** things, matching the "Cites" column
for ∨-use in §1.4: the disjunction itself (line 1), and *both* full case
sub-proofs as ranges (2–3 and 4–5) — not just their final lines. Line 1 is
what licenses treating "P" and "Q" as the only two possibilities; the full
ranges are what's actually been proven in each case, not just their last
lines in isolation (§1.6's point about discharged lines still being part of
the block that gets cited).

**The same proof in English:**

> Suppose P ∨ Q. If P, then Q ∨ P. If Q, then Q ∨ P. Either way, Q ∨ P. ∎

**In set terms:** read P as "x ∈ A" and Q as "x ∈ B", and put "for every x"
in front (previewed here, made precise in
[Lesson 2](./02-predicates-and-quantifiers.md)). The claim becomes:

> A ∪ B ⊆ B ∪ A.

### Mistakes gallery

| Line | Wrong attempt | Problem | Fix |
|---|---|---|---|
| 2 | Justification: "∨-use, line 1" to get just `P` on its own | This is **splitting an "or"**, the fallacy from §1.8 — from P ∨ Q you cannot conclude P on its own, only that *one of the two* holds | `P` can only be **assumed** as one of two cases, never concluded from the ∨ by itself |
| 4 | Statement placed inside case 1's `·` scope | Nests case 2 inside case 1, making it silently assume P as well (§1.6's "close innermost first") | Close case 1 (reach line 3) before opening case 2 — the two boxes are siblings |
| 6 | Justification: "∨-use, lines 3 and 5" | Cites only the two conclusions, leaving out the disjunction (line 1) and the two case sub-proofs as ranges (the §1.4 "Cites" column for ∨-use) | `∨-use (cases), line 1, lines 2–3, lines 4–5` |
| 7 | Justification: "→-use, lines 1–6" | →-use (modus ponens) never produces a new →, and never cites a range — this line **builds** a new → from a whole sub-proof, which is always →-intro (the quick test in §1.4) | `→-intro, lines 1–6 (discharge assumption 1)` |

### Worked example 3b: three boxes deep

**Claim:** (P → (Q → R)) → ((P → Q) → (P → R))

Nested assumptions are the easiest place to lose track. The trick is to work
from the outside in, writing down what each box **owes** before opening the
next one (§1.5). Each assumption comes from the main connective of the
*current* goal:

| Current goal | Main connective | So assume | Which then owes |
|---|---|---|---|
| (P → (Q → R)) → ((P → Q) → (P → R)) | → | P → (Q → R) | (P → Q) → (P → R) |
| (P → Q) → (P → R) | → | P → Q | P → R |
| P → R | → | P | R |

Now the proof is mostly filling in the middle of the innermost box:

| # | Statement | Justification | Owe |
|---|---|---|---|
| 1 | · P → (Q → R) | Assumption (to prove the main →) | (P → Q) → (P → R) |
| 2 | · · P → Q | Assumption (to prove (P → Q) → (P → R)) | P → R |
| 3 | · · · P | Assumption (to prove P → R) | R |
| 4 | · · · Q → R | Modus ponens, lines 1 and 3 | R |
| 5 | · · · Q | Modus ponens, lines 2 and 3 | R |
| 6 | · · · R | Modus ponens, lines 4 and 5 | box 3–6 done |
| 7 | · · P → R | →-intro, lines 3–6 (discharge assumption 3) | box 2–7 done |
| 8 | · (P → Q) → (P → R) | →-intro, lines 2–7 (discharge assumption 2) | box 1–8 done |
| 9 | (P → (Q → R)) → ((P → Q) → (P → R)) | →-intro, lines 1–8 (discharge assumption 1) | done |

Read the `·` counts to see the boxes closing innermost first: line 6 is three
deep, line 7 two, line 8 one, line 9 none. Each closing rule cites the whole
box it packages, so line 8 cites 2–7, including the nested box 3–6 (§1.6).
Line 3 is cited twice (lines 4 and 5): a fact on the have-list can be used as
often as you like.

Exercise 2 has the same three-deep shape, with a ¬ as the innermost goal.

**The same proof in English:**

> Suppose P → (Q → R). To show (P → Q) → (P → R), suppose P → Q. To show
> P → R, suppose P. Then Q → R by the first assumption and Q by the second,
> so R. ∎

### Worked example 3c: proof by contradiction

**Claim:** ¬(P ∧ Q) → ¬P ∨ ¬Q

This is one direction of De Morgan's law. Start the usual way: the main
connective is →, so assume ¬(P ∧ Q), and now you owe ¬P ∨ ¬Q. ∨-intro would
need ¬P or ¬Q on a line by itself, but ¬(P ∧ Q) only says that P and Q aren't
both true, not which one fails. There's no ∨ to split into cases either. So
use proof by contradiction (§1.4): assume ¬(¬P ∨ ¬Q) and work toward ⊥.

| # | Statement | Justification | Owe |
|---|---|---|---|
| 1 | · ¬(P ∧ Q) | Assumption (to prove the main →) | ¬P ∨ ¬Q |
| 2 | · · ¬(¬P ∨ ¬Q) | Assumption (for contradiction, to prove ¬P ∨ ¬Q) | ⊥ |
| 3 | · · · ¬P | Assumption (for contradiction, to prove P) | ⊥ |
| 4 | · · · ¬P ∨ ¬Q | ∨-intro, line 3 | ⊥ |
| 5 | · · · ⊥ | ¬-use, lines 4 and 2 | box 3–5 done |
| 6 | · · P | Proof by contradiction, lines 3–5 (discharge assumption 3) | ⊥ |
| 7 | · · · ¬Q | Assumption (for contradiction, to prove Q) | ⊥ |
| 8 | · · · ¬P ∨ ¬Q | ∨-intro, line 7 | ⊥ |
| 9 | · · · ⊥ | ¬-use, lines 8 and 2 | box 7–9 done |
| 10 | · · Q | Proof by contradiction, lines 7–9 (discharge assumption 7) | ⊥ |
| 11 | · · P ∧ Q | ∧-intro, lines 6 and 10 | ⊥ |
| 12 | · · ⊥ | ¬-use, lines 11 and 1 | box 2–12 done |
| 13 | · ¬P ∨ ¬Q | Proof by contradiction, lines 2–12 (discharge assumption 2) | box 1–13 done |
| 14 | ¬(P ∧ Q) → ¬P ∨ ¬Q | →-intro, lines 1–13 (discharge assumption 1) | done |

Once line 2 is assumed, ¬P and ¬Q each lead straight to ⊥: either one gives
¬P ∨ ¬Q by ∨-intro, which contradicts line 2. That is how lines 3–6 get P,
and lines 7–10 get Q. Then P ∧ Q contradicts line 1. Boxes 3–5 and 7–9 are
siblings: line 6 closes the first before line 7 opens the second.

Without proof by contradiction this claim has no proof at all. The converse,
¬P ∨ ¬Q → ¬(P ∧ Q), needs only the other rules. Try it as practice: it is
∨-use inside ¬-intro.

**The same proof in English:**

> Suppose ¬(P ∧ Q), and suppose for contradiction that ¬P ∨ ¬Q is false. If
> P were false, ¬P ∨ ¬Q would be true, which is impossible, so P. In the same
> way, Q. So P ∧ Q, contradicting the first assumption. Hence ¬P ∨ ¬Q. ∎

**In set terms** (§1.12): read P as "x ∈ A" and Q as "x ∈ B", and put "for
every x" in front. The claim becomes (A ∩ B)ᶜ ⊆ Aᶜ ∪ Bᶜ.

## 1.12 How this connects to sets

Here's why we start with logic. Each set operation is a logical connective
applied to membership:

| Set | means | Logic |
|---|---|---|
| x ∈ A ∩ B | | x ∈ A **∧** x ∈ B |
| x ∈ A ∪ B | | x ∈ A **∨** x ∈ B |
| x ∈ Aᶜ | | **¬**(x ∈ A) |
| A ⊆ B | | **for all x**, x ∈ A **→** x ∈ B |

"For all x" is a **quantifier** — a word that turns a statement with a free
variable (§1.2) into an actual proposition. This lesson only previews it;
[Lesson 2](./02-predicates-and-quantifiers.md) covers quantifiers properly,
including exactly why `∀` pairs with `→` here instead of `∧`.

Once you know these rules well, most set theory proofs come down to
"unpack the definitions, then apply the rules." Worked example 2 (§1.10) is
exactly the logic behind a set fact: read P, Q, R as "x ∈ A", "x ∈ B",
"x ∈ C" and put "for every x" in front, and the claim becomes

> If A ⊆ B and A ⊆ C, then A ⊆ B ∩ C.

(Lesson 2 §2.10 proves this version in full, quantifiers and all.)

---

## Proof checklist

Before you consider a line (or a whole proof) finished, check it against
these — each one targets a mistake from §1.7's table:

1. Does the **Statement** column contain only a proposition — no "assume",
   no "suppose"?
2. Is every connective written as a **symbol** (∧ ∨ ¬ → ↔), not a word?
3. Does the **Justification** name an actual **rule**, not "derive", "must
   be true", or similar?
4. Does the justification cite **only earlier lines** — never the line
   itself, never a later one?
5. If the rule is modus ponens or ∧-use or ∨-use, does it cite the number of
   lines that rule actually needs (two for modus ponens; see §1.4's "Cites"
   column)?
6. If the rule is →-intro, ¬-intro or proof by contradiction, does it cite
   the **entire** sub-proof as a contiguous range, including any nested
   assumptions inside it (§1.6)?
7. Are assumptions closed **innermost first**?
8. Does the final line match the **original claim** exactly, with no
   assumptions left open?

## Exercises

For 1–3, write a **numbered table** like §1.9–1.11, with a justification on
every line, then run it through the checklist above. Then write a
one-sentence English version.

1. P ∧ Q → Q ∧ P
2. (P → Q) → (¬Q → ¬P)  *(hint: to prove ¬P, assume P and derive a
   contradiction)*
3. P ∧ (Q ∨ R) → (P ∧ Q) ∨ (P ∧ R)  *(hint: you'll need to use an ∨, so
   expect cases)*

4. **Spot the error.** Name the fallacy and give a T/F counterexample:

   > "If n is divisible by 4, then n is even. 6 is even. So 6 is divisible
   > by 4."

5. **Valid or not?** Is (P → Q) → (Q → P) always true? Prove it or give a
   counterexample.

6. **Connect to sets.** Using §1.12, which exercise above is the logic
   underneath the set identity A ∩ (B ∪ C) = (A ∩ B) ∪ (A ∩ C)?

### Targeted drills

7. **Find the main connective.** For each statement, fully parenthesize it
   and name the main connective (§1.3):
   - `P ∧ Q → R ∨ S`
   - `¬P ∨ Q → R`
   - `P → Q → R ∧ S`

8. **Fix the justifications.** Below is a proof of
   `(P ∧ Q) → R, P ⊢ Q → R` with every justification deliberately wrong. The
   statements are all correct — rewrite only the Justification column,
   using §1.7's format and the checklist above.

   | # | Statement | (broken) Justification |
   |---|---|---|
   | 1 | (P ∧ Q) → R | given |
   | 2 | P | given |
   | 3 | · Q | obviously true |
   | 4 | · P ∧ Q | combine 2 and 3 |
   | 5 | · R | follows from statement 4 |
   | 6 | Q → R | modus ponens, lines 3 and 5 |

9. **Fill in the blanks.** Supply the missing Justification column for a
   proof of `P → (Q → R), P ∧ Q ⊢ R`:

   | # | Statement | Justification |
   |---|---|---|
   | 1 | P → (Q → R) | given |
   | 2 | P ∧ Q | given |
   | 3 | P | ? |
   | 4 | Q | ? |
   | 5 | Q → R | ? |
   | 6 | R | ? |

10. **Proof by contradiction.** Prove `(¬Q → ¬P) → (P → Q)`, the converse of
    Exercise 2. *(hint: Q is a single letter, so no intro rule builds it.
    Assume ¬Q and derive ⊥, §1.4)*
