# The de Bruijn–Erdős–Turán moments from the Saffari–Vaughan bound (Erdős #950) in Lean 4

[![Lean Action CI](https://github.com/tunaovul/erdos950-moments-lean/actions/workflows/lean_action_ci.yml/badge.svg)](https://github.com/tunaovul/erdos950-moments-lean/actions/workflows/lean_action_ci.yml)

Let

$$f(n) = \sum_{p < n} \frac{1}{n - p},$$

where $p$ runs over primes. De Bruijn, Erdős and Turán stated, without proof, that $f(n)$ and
$f(n)^2$ are both $1$ on average:

$$\sum_{n < x} f(n) \sim x \qquad\text{and}\qquad \sum_{n < x} f(n)^2 \sim x.$$

This repository contains a complete Lean 4 / Mathlib proof that both asymptotics follow from the
Saffari–Vaughan mean-square bound for primes in short intervals.

**What is assumed.** The theorem is conditional. The Saffari–Vaughan bound appears in the Lean
statement as an explicit hypothesis, `SaffariVaughan`. It is a theorem under the Riemann hypothesis
(RH), but that step is not formalized here. See
[What is assumed, and what is not](#what-is-assumed-and-what-is-not).

The same argument is written out in ordinary mathematical language, with explicit error terms, in
the companion note
[erdos950-second-moment-rh](https://github.com/tunaovul/erdos950-second-moment-rh).

The two asymptotics are formal-conjectures' `Erdos950.erdos_950.variants.debruijn_erdos_turan`,
a side statement to [Erdős problem #950](https://www.erdosproblems.com/950). The three questions
of the problem itself ($`\liminf f = 1`$, $`\limsup f = \infty`$, $`f(n) = o(\log\log n)`$) are open, and
this repository does not address them.

## The theorem

```lean
open Erdos950 Filter
open scoped Asymptotics Chebyshev

def SaffariVaughan : Prop :=
  ∃ C : ℝ, ∀ X H : ℝ, 1 ≤ H → H ≤ X →
    ∫ x in (0 : ℝ)..X, (ψ (x + H) - ψ x - H) ^ 2 ≤ C * H * X * (1 + Real.log (X / H)) ^ 2

def statement : Prop :=
  SaffariVaughan →
    (fun x : ℕ ↦ ∑ n ∈ Finset.range x, f n) ~[atTop] (fun x : ℕ ↦ (x : ℝ)) ∧
    (fun x : ℕ ↦ ∑ n ∈ Finset.range x, (f n) ^ 2) ~[atTop] (fun x : ℕ ↦ (x : ℝ))

theorem Erdos950Moments.proof : Erdos950Moments.statement
```

`f` is `Erdos950.f` from
[google-deepmind/formal-conjectures](https://github.com/google-deepmind/formal-conjectures/blob/54914c8e4fcb429392af49d784274db329ae9feb/FormalConjectures/ErdosProblems/950.lean),
imported and not restated:

```lean
noncomputable def f (n : ℕ) : ℝ :=
  ∑ p ∈ (Finset.range n).filter Prime, (1 : ℝ) / (n - p : ℝ)
```

The conclusion is the statement of `erdos_950.variants.debruijn_erdos_turan` from the same file,
copied verbatim. `Check.lean` verifies that the two agree by `Iff.rfl`. The file is the same on
formal-conjectures' `main` (checked 2026-12-18).

Points to note:

- `ψ` is Mathlib's Chebyshev function `Chebyshev.psi`, so `ψ (x + H) - ψ x` is the sum of the von
  Mangoldt function over $(x, x + H]$. The integral is Mathlib's interval integral.
- The constant `C` is the same for all real `X` and `H` with $1 \le H \le X$.
- `~[atTop]` is Mathlib's `Asymptotics.IsEquivalent`: the difference is $o(x)$. The variable `x` is
  a natural number, and `Finset.range x` consists of the natural numbers below `x`.
- `f 0 = f 1 = f 2 = 0` and `f 3 = 1`. In `n - p` the subtraction is of real numbers.
- The first asymptotic also follows from the prime number theorem, with no hypothesis (Part 1 of
  the note). It is part of the statement because formal-conjectures states the two together. The
  Lean proof does not use the prime number theorem and takes both from the mean-square bound.

## What is assumed, and what is not

The hypothesis is Lemma 7 of Saffari and Vaughan (1977), in the form quoted by O. Gorodetsky
([arXiv:2111.00853](https://arxiv.org/abs/2111.00853)): assuming RH,

$$\frac1X \int_0^X \Bigl(\sum_{x < n \le x + H} \Lambda(n) - H\Bigr)^2 dx \ll H \Bigl(1 + \log\frac XH\Bigr)^2 \qquad (1 \le H \le X).$$

The Lean version is this bound multiplied by $X$. We took the statement from Gorodetsky's paper and
have not checked it against the 1977 original.

RH itself now has a Lean proof, announced by Levent Alpöge in November 2026, and
formal-conjectures marks RH as solved (#8111). We have not derived the Saffari–Vaughan bound from
RH in Lean. Until someone does, what is formally proved here is the implication, not the two
asymptotics themselves, and it does not settle the formal-conjectures statement.

Some input of this kind is needed. Terence Tao remarked on the
[erdosproblems.com forum](https://www.erdosproblems.com/forum/thread/950) that the second
asymptotic seems to require the prime number theorem in almost all short intervals, and
[williamcao9854-cell/erdos950-short-interval-barrier](https://github.com/williamcao9854-cell/erdos950-short-interval-barrier)
proves a converse in Lean: given the prime number theorem and a sieve upper bound, the second
asymptotic implies such a theorem at every scale $x^\theta$, $0 < \theta < 1$.

## What is new here

As far as we know, this is the first Lean proof that the mean-square bound implies the two
asymptotics. On 2026-12-18 we searched formal-conjectures (including issue
[#9191](https://github.com/google-deepmind/formal-conjectures/issues/9191) and pull request
[#9374](https://github.com/google-deepmind/formal-conjectures/pull/9374)), Left to Solve, and
GitHub code and repositories, and found none.

The mathematics is a standard use of a known mean-square bound, along the route Tao's remark
points to.

## The proof

Fix $\varepsilon > 0$ and a dyadic block $N < n \le 2N$. Let $P_n(k)$ be the number of primes in
$[n - k, n - 1]$ and $\Theta_n(k)$ the sum of $\log p$ over them.

1. `ShortIntervals.lean`. For integer $k$ the function $\psi(x + k) - \psi(x) - k$ is constant on
   each $(m, m + 1)$, so the Saffari–Vaughan integral is a sum over integers. This bounds the mean
   square over the block of $\sum_{i < k} \Lambda(n - 1 - i) - k$.
2. `Window.lean`. Removing the prime powers, with Mathlib's bound for $\psi - \theta$, gives
   $\sum_{N < n \le 2N} (\Theta_n(k) - k)^2 \ll k N \log^2 N$ for $1 \le k \le N$ (`sum_Th_sq_le`).
3. `Block.lean`. Summation by parts writes $f(n) - 1$ as a sum over $k$ of
   $(P_n(k) - k/\log N)/(k(k + 1))$, up to $O(1/\log N)$ (`pointwise`). Windows with $k \ge K$ are
   controlled by step 2 and Cauchy–Schwarz, and contribute $O(N/K)$ to the sum of squares. Windows
   with $k < K$ need only $P_n(k) \le k$ and Chebyshev's bound $\pi(2N) \ll N/\log N$. Taking $K$
   large in terms of $\varepsilon$ gives $\sum_{N < n \le 2N} (f(n) - 1)^2 \le \varepsilon N$ for
   large $N$ (`block`).
4. `Moments.lean`. Adding up the blocks gives $\sum_{n < x} (f(n) - 1)^2 = o(x)$. Cauchy–Schwarz
   then gives the first asymptotic, and $f^2 = (f - 1)^2 + 2(f - 1) + 1$ gives the second.

The note keeps track of the error term and gets
$\sum_{n < x} (f(n) - 1)^2 \ll x (\log\log x)^2/\log x$ under RH. The Lean theorem states only the
asymptotics.

## Building and checking

Requires [elan](https://github.com/leanprover/elan). The project pins Lean v4.33.1 and depends on
formal-conjectures at commit `54914c8e`, which brings in Mathlib.

```bash
lake exe cache get
lake build
lake env lean Check.lean
```

`Check.lean` compares the conclusion with the formal-conjectures statement and prints the axioms of
the proof:

```
'check' depends on axioms: [propext, Classical.choice, Quot.sound]
```

CI runs the same steps and fails unless the list of axioms is exactly these three.

A port to Lean v4.35.0 and Mathlib alone, in the layout of the
[Palomar registry](https://palomar-registry.org/), is in
[erdos950-moments-palomar](https://github.com/tunaovul/erdos950-moments-palomar).

Layout: `Erdos950Moments/Statement.lean` (the hypothesis and the statement), `Basic.lean`,
`ShortIntervals.lean`, `Window.lean`, `Block.lean`, `Moments.lean` (the steps above, about 980
lines) and `Proof.lean` (the theorem).

## How it was made

The Lean proof was written by Claude (Anthropic) from a one-page plan of the argument in the note;
I chose the target and approved the statement, which was locked before any proving.

## Credits

- N. G. de Bruijn, P. Erdős and P. Turán, for the two asymptotics, as reported by Erdős (1977).
- B. Saffari and R. C. Vaughan, for the mean-square bound, and A. Selberg, for an earlier bound of
  this kind under RH (1943).
- Ofir Gorodetsky, whose paper quotes the bound in the form used here, and whose
  [MathOverflow answer](https://mathoverflow.net/a/508499) was the first attempt at a proof of the
  second asymptotic.
- Terence Tao, whose forum remark of 25 August 2025 identified the input that is needed.
- The author of formal-conjectures issue #9191 (williamcao9854-cell), who located the gap in the
  earlier argument and suggested an RH-conditional variant, and the reviewer of pull request #9374
  (bocowgill), who asked for the deduction.
- [google-deepmind/formal-conjectures](https://github.com/google-deepmind/formal-conjectures), for
  the definition and the statement, and Mathlib, for everything else.

The [note](https://github.com/tunaovul/erdos950-second-moment-rh) has the details.

## References

- P. Erdős, *Problems and results on combinatorial number theory. III*, Number Theory Day (Proc.
  Conf., Rockefeller Univ., New York, 1976), Lecture Notes in Math. 626 (1977), 43–72.
- B. Saffari and R. C. Vaughan, On the fractional parts of $x/n$ and related sequences. II, Ann.
  Inst. Fourier 27 (1977), 1–30.
- O. Gorodetsky, *The variance of integers without small prime factors in short intervals*,
  [arXiv:2111.00853](https://arxiv.org/abs/2111.00853), Math. Z. 308 (2024), Paper No. 59.
- A. Selberg, *On the normal density of primes in small intervals, and the difference between
  consecutive primes*, Arch. Math. Naturvid. 47 (1943), 87–105.
- [Erdős problem #950](https://www.erdosproblems.com/950)

## License

Apache-2.0 (`LICENSE`). `Erdos950.f` and the conclusion of the statement come from
formal-conjectures (Apache-2.0, copyright The Formal Conjectures Authors).
