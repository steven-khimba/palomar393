# Erdős problem 393 in Lean

**Steven Kearney, with OpenAI Codex · 12 December 2026**

[Erdős problem 393](https://www.erdosproblems.com/393)

Let $f(n)$ be the minimum width of a set of at least two distinct positive integers with product $n!$. Width means largest minus smallest. The [Formal Conjectures target](https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/ErdosProblems/393.lean) asks whether $f(n)$ tends to infinity.

The theorem `Erdos393.erdos_393` proves that it does. The corollary
`Erdos393.finite_width_one` gives a negative answer to the question of
infinitely many factorials of width one. [Challenge.lean](Challenge.lean)
states both results independently. [Solution.lean](Solution.lean) proves them
using only propositional extensionality, classical choice and quotient
soundness.

The [accompanying paper](https://github.com/steven-khimba/open-math-agents/releases/download/erdos393-v1.0.0/Erdos393.pdf)
also gives, for every $ε>0$, the quantitative bound
$n-f(n)=O_ε(n^{1/2+ε})$, so $f(n)/n$ tends to one. That argument is separate
from the formal proof. It bounds the product of the radicals of all factors
by splitting the primes at the mean block size in a balanced multinomial
coefficient. Pairing adjacent factors then gives a lower bound on their
number. Counting powers of two converts this into a lower bound on the width.

## The endpoint proof

Write the extreme factors as $a$ and $a+m$. Divide $a+m=a_t$ by the gcd of $a$ and $m$. Both endpoints divide $n!$ and the gap is at most $n$ for a minimiser. Thus every prime in the reduced triple is at most $n$. Applying abc with exponent two and using the primorial bound gives $a+m≤Cm16^n$. If $m≤B$, then $n!≤(BC16^n)^{B+1}$. This contradicts factorial growth for each fixed positive $B$.

## Verification

Run `lake build Challenge Solution` with the pinned Lean toolchain. Palomar's
mechanical workflow performs the authoritative rebuild, Comparator check,
source audit and permitted-axiom check.

The two target types were checked separately by definitional equality against
Formal Conjectures commit `9097e2f90e66d2f6244209cb1c07f7120d17ec53`.
The reference asks whether the width-one set is infinite. The submitted
corollary proves that this same set is finite.

## Credits and scope

Florian Luca (2002) proved a more general polynomial implication from abc. [Daniel Veljjanoski](https://palomar-registry.org/entry.html?id=PALOMAR-2026-11-02-000011) formalised the conditional result for this problem. This project uses a direct argument on the endpoints and imports [OpenAI’s Lean proof of abc](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ABC/Main.lean). See the [discussion](https://www.erdosproblems.com/forum/thread/393) for related arguments by Terence Tao and David Turturean, including a stronger proposed logarithmic error bound. No priority or platform acceptance is claimed. [Credits and licences](NOTICE).
