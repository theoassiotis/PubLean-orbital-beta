# Corrections and differences from the paper

This document concerns *The boundary of the orbital beta process*,
[arXiv:1905.08684v2](https://arxiv.org/abs/1905.08684v2), dated 20 August 2020.
Page numbers are one-based PDF pages. The entries distinguish printed errors,
alternative proofs and limitations of the formalised scope.
[CORRESPONDENCE.md](CORRESPONDENCE.md) gives the principal theorem coverage.

| ID | Paper location | Kind and difference |
|---|---|---|
| C1 | Definition 1.12, p. 7, after (8) | Restore the real argument in the infinity characteristic function |
| C2 | Theorem 1.13, p. 8 | Gaussian variance γ₂/θ |
| C3 | §6.2.1, p. 24 | Reverse the Dunkl denominator to xᵢ−xⱼ |
| C4 | §6.1 and §7, pp. 21 and 34 | Signed powers for negative-spike cumulants |
| P1 | Proof of Proposition 2.4, pp. 11–12 | Construct consistent rows before normalizing their statistics |
| P2 | Finite-θ proof of the principal classification and mixture results | Two-coordinate Fourier convergence and specified-iid uniqueness |
| Q1 | Proof of Proposition 6.1, p. 22 | Apply the unnormalized Gamma bound at sufficiently large ranks |
| Q2 | §6.2.3, pp. 26–27, between (19) and (21) | Integrability qualification for complex mixed transforms |
| Q3 | Proof of Lemma 6.12, p. 32 | Local logarithmic sign in a proof outside the completed scope |
| S1 | §8, pp. 35–36, (28)–(29) | Native ensemble domains and the printed general-θ ranges |

## C1. Infinity characteristic function

The displayed infinity branch after (8) is `exp(i γ₁)`. The function of a real
argument x is `exp(i γ₁ x)`. This is normalized to one at x=0 and is the
characteristic function of the constant random variable γ₁.

`OrbitalBeta.Draft.characteristic` implements this formula. The deterministic
pure law satisfies it in `OrbitalBeta.pureInfinity_iidDiagonal`.
See [Definitions.lean](OrbitalBeta/Draft/Definitions.lean) and
[InfinityClassification.lean](OrbitalBeta/Boundary/InfinityClassification.lean).
The infinity branch of Theorem 1.13 uses the corrected formula.

## C2. Gaussian variance

The Gaussian summand in Theorem 1.13 is printed with variance γ₂/(2θ).
Equation (8) has Gaussian factor `exp(i γ₁ x − γ₂ x²/(2θ))`.
A real Gaussian of variance v contributes `exp(i γ₁ x − v x²/2)`, so this
requires **v=γ₂/θ**.

`OrbitalBeta.Draft.coordinateLaw` uses `gaussianReal` with variance γ₂/θ,
including the degenerate case γ₂=0. The signed centered Gamma summands are
unchanged. The actual scalar law has characteristic function (8), proved by
`OrbitalBeta.Foundations.charFun_finiteDiagonalLaw`.
See [Definitions.lean](OrbitalBeta/Draft/Definitions.lean) and
[DiagonalCharacteristic.lean](OrbitalBeta/Foundations/DiagonalCharacteristic.lean).
This corrects the distributional representation in Theorem 1.13 to agree
with its displayed characteristic function.

## C3. Dunkl denominator

The operator in §6.2.1 is printed with a plus sign and denominator xⱼ−xᵢ.
The formalisation uses

```text
Tᵢ = ∂ᵢ + θ ∑ⱼ≠ᵢ (1 − sᵢⱼ)/(xᵢ − xⱼ),    θ>0.
```

This convention agrees with the Dixon–Anderson transform. For two variables,
the printed orientation gives the multiplier `1−2θ` in the quadratic
calculation in x₁−x₂; it vanishes at θ=1/2 where the required eigen-equation
has a nonzero value. The denominator xᵢ−xⱼ gives `1+2θ`.

`OrbitalBeta.Foundations.swapDividedDifference` divides the polynomial
`p−sᵢⱼp` by `Xᵢ−Xⱼ`. The analytic quotient agrees away from collision
hyperplanes and has its regular extension through them.
See [DunklPolynomial.lean](OrbitalBeta/Foundations/DunklPolynomial.lean) and
[DunklDividedDifferenceIntegral.lean](OrbitalBeta/Foundations/DunklDividedDifferenceIntegral.lean).
This affects the auxiliary Dunkl/Bessel theory and the finite polynomial
moment argument. The four principal target types contain no Dunkl operator.

## C4. Negative-spike cumulants

The higher-cumulant and logarithmic-product expansions in §6.1 and §7 print
positive powers of both magnitude sequences. The negative family requires
`(−α⁻ᵢ)^p`. In particular odd cumulants change sign. For one negative spike of
size one, the centered Gamma contribution has third cumulant `−2/θ²`.

The implementation uses signed arguments in `gammaFactor` and subtracts the
negative centered series in `seriesValue`. The resulting characteristic and
Laplace laws have the signed negative contribution.
See [Definitions.lean](OrbitalBeta/Draft/Definitions.lean) and
[DiagonalCharacteristic.lean](OrbitalBeta/Foundations/DiagonalCharacteristic.lean).
The displayed characteristic function (8) and the principal conclusions
are retained; this corrects the proof expansion.

## P1. Consistent rows and O–V normalization

The proof of Proposition 2.4 has a sign issue in its illustrative negative
spikes and trace drift, and its normalization discussion can be read as
preserving derivative consistency. Row-dependent normalization does not in
general preserve that consistency.

The formal construction first builds raw derivative-consistent rows and
then proves their normalized statistics converge to the prescribed Ω point.
The negative spikes have negative sign and the trace drift is computed from
the actual rows. See
[InfinityExistence.lean](OrbitalBeta/Foundations/InfinityExistence.lean)
and [NormalizedPolynomialLimit.lean](OrbitalBeta/Foundations/NormalizedPolynomialLimit.lean).
This supplies the required realization without changing the O–V conditions
or the principal statements.

## P2. Finite-θ classification proof

The finite proof uses actual one-step Dixon–Anderson characteristic stability,
scalar O–V convergence and finite-prefix diagonal exchangeability.
Two-coordinate Fourier factorization and an infinite pairwise strong-law
argument give the full iid diagonal limit. Exponential row moments and
polynomial moment recovery prove uniqueness among coherent laws with the
specified full iid diagonal law. These inputs are proved before constructing
the pure family and its measurable mixtures.

The exact providers are `OrbitalBeta.orbitalPairFourierLimit` and
`OrbitalBeta.coherentIIDDiagonalUnique`, used in
[MainResults.lean](OrbitalBeta/Boundary/MainResults.lean).
See [PairFourierLimit.lean](OrbitalBeta/Boundary/PairFourierLimit.lean),
[IIDDiagonalUniqueness.lean](OrbitalBeta/Boundary/IIDDiagonalUniqueness.lean)
and [FiniteMixtureReduction.lean](OrbitalBeta/Boundary/FiniteMixtureReduction.lean).
This alternative proof supplies the main results without using the general
arbitrary-law Bessel inversion or full product-formula route. Those broader
auxiliary assertions retain their own coverage limits.

## Q1. Gamma estimates and early ranks

The proof of Proposition 6.1 derives an unnormalized Gamma transform bound
at sufficiently large N and displays it with a supremum over all N≥1.
An arbitrary early row may violate the moment domain of that Gamma law.
For example, a first row with entry A>θ/y can have an infinite unnormalized
Gamma exponential moment at positive argument y, even if all later rows are
zero and the row sequence has an O–V limit.

The formal proof uses the Gamma estimate in the eventual range. The actual
finite orbital laws have compact support, so the finitely many early ranks
are controlled separately. The final line of the printed argument also names
`F_{ω,∞}` where the preceding finite-θ argument has `F_{ω,θ}`.
See [WeightedTraceExponential.lean](OrbitalBeta/Foundations/WeightedTraceExponential.lean)
and [FiniteLaplaceLimit.lean](OrbitalBeta/Boundary/FiniteLaplaceLimit.lean).
The locally uniform scalar limit and the main classification conclusions
are retained.

## Q2. Complex mixed-transform integrability

Integrating (19) against an arbitrary consistent law requires integrability
at the complex arguments in question. A coherent mixture of constant arrays
with Cauchy-distributed common value already has a first diagonal without a
finite exponential moment at argument one.

Fixed-top orbital laws have compact support. Imaginary-axis transforms use
bounded tests. The checked mixed-transform bridge uses its explicit
integrability conditions in the complex case.
See [OrbitalBesselMixingBridge.lean](OrbitalBeta/Foundations/OrbitalBesselMixingBridge.lean)
and [ConstantOrbitalBessel.lean](OrbitalBeta/Foundations/ConstantOrbitalBessel.lean).
The principal mixture theorem integrates probabilities of measurable events,
so it needs no exponential-moment hypothesis.

## Q3. Local sign in the proof of Lemma 6.12

The local expansion of `log F_y(z)` at zero has linear term
`∑ᵢ zᵢ(1/yᵢ−1/y)`. The line before exponentiation prints a leading minus.
For one coordinate with y₁>y, the derivative is negative. The following
exponentiated line has the negative rate, consistent with the elementary
bound used in `simplexProductFactor_le_exp`.

The complete Lemma 6.12 is outside the completed Lean scope. This observation
has no effect on the principal proofs, which use P2.

## S1. Section 8 parameter domains

The native Hua–Pickrell law uses a complex parameter s with `Re(s)>−1/2`.
Matching (28)'s exponent gives `s_paper=s+1−θ`, hence the matched domain
`Re(s_paper)>1/2−θ`. The native inverse-Laguerre law uses η>−1.
Matching (29)'s exponent gives `τ_paper=η+2−2θ`, hence
`τ_paper>1−2θ`.

At rank one, the printed Hua–Pickrell tail is of order
`|x|^(−2 Re(s_paper)−2θ)` and the inverse-Laguerre tail is of order
`x^(−τ_paper−2θ)`. Integrability requires precisely the strict bounds above.
For θ=1/4 and `s_paper=τ_paper=0`, both printed parameter conditions allow a
nonnormalizable tail of order x^(−1/2).

The bundled theorems use the native parameter types and prove the exponent
identities `hpExponent_AN` and `ilExponent_AN`.
See [EnsembleDensities.lean](vendor/randomEntire/upstream/OV/EnsembleDensities.lean)
and [EnsembleApplicationAdapter.lean](vendor/randomEntire/OrbitalBetaRandomEntire/EnsembleApplicationAdapter.lean).
The domains coincide with the printed ones at θ=1. The full printed
ranges at general θ and the associated named circular or hard-edge
identifications are outside the claimed scope. This issue adds no
hypothesis to the three principal boundary theorems.
