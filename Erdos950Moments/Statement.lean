import FormalConjectures.ErdosProblems.«950»

/-!
# The Saffari–Vaughan bound implies the de Bruijn–Erdős–Turán moments (Erdős #950): the statement

Let `f n = ∑_{p < n} 1/(n - p)`, where `p` runs over primes. If the Saffari–Vaughan mean-square
bound for primes in short intervals holds, then `∑_{n<x} f n ~ x` and `∑_{n<x} (f n)^2 ~ x`.

Conclusion: the statement of formal-conjectures' `Erdos950.erdos_950.variants.debruijn_erdos_turan`,
copied verbatim from google-deepmind/formal-conjectures, file
`FormalConjectures/ErdosProblems/950.lean` at commit
`54914c8e4fcb429392af49d784274db329ae9feb`, the commit this project depends on; the file is the
same on `main` (checked 2026-12-18). `Erdos950.f` is imported from that file, not restated.
`Check.lean` checks that the conclusion is the upstream statement.

Hypothesis (`SaffariVaughan`): B. Saffari and R. C. Vaughan, *On the fractional parts of x/n and
related sequences. II*, Ann. Inst. Fourier 27 (1977), Lemma 7, in the form quoted by
O. Gorodetsky (arXiv:2111.00853, Math. Z. 308 (2024)):
`(1/X) ∫_0^X (∑_{x<n≤x+H} Λ(n) - H)^2 dx ≪ H (1 + log(X/H))^2` for `1 ≤ H ≤ X`, assuming the
Riemann hypothesis. Here it is multiplied by `X`, and `∑_{x<n≤x+H} Λ(n) = ψ(x+H) - ψ(x)` with
Mathlib's `Chebyshev.psi`. It is a theorem under the Riemann hypothesis, but that deduction is not
formalized here, so it is an explicit hypothesis.

Edge cases: `ψ x = 0` for `x < 1`; `f 0 = f 1 = f 2 = 0` and `f 3 = 1`. The hypothesis quantifies
over real `X, H` with `1 ≤ H ≤ X`, with one constant `C` for all of them; the integral is
Mathlib's interval integral. The first asymptotic holds unconditionally, by the prime number
theorem, but it is part of the upstream conjunction.
-/

namespace Erdos950Moments

open _root_.Erdos950 Filter
open scoped Asymptotics Chebyshev

/-- The Saffari–Vaughan mean-square bound for primes in short intervals (a theorem under RH). -/
def SaffariVaughan : Prop :=
  ∃ C : ℝ, ∀ X H : ℝ, 1 ≤ H → H ≤ X →
    ∫ x in (0 : ℝ)..X, (ψ (x + H) - ψ x - H) ^ 2 ≤ C * H * X * (1 + Real.log (X / H)) ^ 2

/-- The Saffari–Vaughan bound implies `∑_{n<x} f n ~ x` and `∑_{n<x} (f n)^2 ~ x`. -/
def statement : Prop :=
  SaffariVaughan →
    (fun x : ℕ ↦ ∑ n ∈ Finset.range x, f n) ~[atTop] (fun x : ℕ ↦ (x : ℝ)) ∧
    (fun x : ℕ ↦ ∑ n ∈ Finset.range x, (f n) ^ 2) ~[atTop] (fun x : ℕ ↦ (x : ℝ))

end Erdos950Moments
