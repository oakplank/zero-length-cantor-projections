# Zero-length projections of independent Cantor sets

[Read the paper (PDF)](cantor-projections.pdf) · [Read on GitHub](PAPER.md) · [Full counterexample in Lean](ProductDimension.lean#L204) · [Typesetting source](cantor-projections.typ)

Jacob Branch · Research preprint · Version 1.0.1 · 1 December 2026

## The question and the example

Hochman asked whether every oblique orthogonal projection of a product of two closed invariant sets has positive length when the integer bases are multiplicatively independent and the product has Hausdorff dimension greater than one. [Problem 4.10 in the 2018 ICM survey, p. 19](https://math.huji.ac.il/~mhochman/preprints/icm-4.pdf#page=19)

For bases 3 and 4, take the real numbers whose fractional digits are all 0 or 1 in their respective base. Their Cartesian product has Hausdorff dimension $\log_3 2 + 1/2 > 1$. For a dense $G_\delta$ set of positive slopes, the orthogonal projection of the **entire product** has zero length. This gives a negative answer to the question. For every positive slope the projection still has Hausdorff dimension one by the theorem of Peres and Shmerkin. [Paper, §3](PAPER.md#3-consequences-for-projections-and-slices) · [Peres and Shmerkin, Theorem 2](https://arxiv.org/abs/0705.2628)

## Check the proof

Install [elan](https://github.com/leanprover/elan) and Python 3. Run these commands from a terminal. On Windows, use `py -3 check.py` for the last line.

```sh
git clone https://github.com/oakplank/zero-length-cantor-projections.git
cd zero-length-cantor-projections
python3 check.py
```

The checker uses Lean 4.33.1 and the mathlib revision pinned in [lakefile.toml](lakefile.toml). On the first run it fetches the dependencies and the compiled mathlib modules used by the proof. It compiles the three proof files in a fresh directory, prints their axiom reports, and exits successfully only when the named theorems pass. The final line reads `Checked the counterexample from source in a fresh directory.`

| Formal statement | What Lean checks |
| --- | --- |
| [Zero length at a dense set of scales](MissingInterval.lean) | The scales giving a zero-length Cantor sum form a dense countable intersection of open sets, including for the normalized sets that retain the two outer thirds and the two outer quarters. |
| [Invariance and projection](HochmanAudit.lean) | The two multipliers are independent, both digit sets map onto themselves, and the ordinary length of the full orthogonal image vanishes exactly when the digit sum has zero length. |
| [Dimension and counterexample](ProductDimension.lean#L204) | The product has Hausdorff dimension at least $9/8>1$. Some line with slope strictly between 1 and 2 has a zero-length projection. The statement explicitly excludes the two coordinate axes. |

The interval case of Theorem 1 has a separate [written proof and comparison with Newhouse's Gap Lemma](PAPER.md#the-interval-case-including-equality).

## Authorship and citation

Jacob Branch directed the research. OpenAI Codex developed the argument, formalization, and checks. [Citation metadata](CITATION.cff)

The paper and the Lean proof were first published in `oakplank/mathematics`. The original verified snapshot preserves the publication history. [Original archive](https://github.com/oakplank/mathematics/tree/84337d1172c36b29871d6b1c502477368260ca10/fractal-geometry/hochman-4-10)
