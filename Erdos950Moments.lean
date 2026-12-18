import Erdos950Moments.Statement
import Erdos950Moments.Basic
import Erdos950Moments.ShortIntervals
import Erdos950Moments.Window
import Erdos950Moments.Block
import Erdos950Moments.Moments
import Erdos950Moments.Proof

/-!
# The de Bruijn–Erdős–Turán moments from the Saffari–Vaughan bound (Erdős #950)

`Erdos950Moments.statement`: the Saffari–Vaughan mean-square bound for primes in short intervals
(a theorem under the Riemann hypothesis, here an explicit hypothesis) implies `∑_{n<x} f n ~ x`
and `∑_{n<x} (f n)^2 ~ x` for `f n = ∑_{p<n} 1/(n-p)`. The conclusion is formal-conjectures'
`Erdos950.erdos_950.variants.debruijn_erdos_turan`. `Erdos950Moments.proof` is its proof.
-/
