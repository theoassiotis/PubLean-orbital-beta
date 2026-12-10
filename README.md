# The boundary of the orbital beta process

A Lean formalisation of Theorems 1.13, 1.16 and 3.6 of
[The boundary of the orbital beta process, arXiv:1905.08684v2](https://arxiv.org/abs/1905.08684v2),
by Theodoros Assiotis and Joseph Najnudel, dated 20 August 2020.

For every finite positive θ and for θ=∞, the formalisation classifies the
extremal coherent laws on interlacing arrays by the boundary parameter space Ω.
It gives the iid diagonal characteristic function, the Gaussian and centered
Gamma series representation at finite θ, and the deterministic row-polynomial
formula at infinity. Every coherent law has a unique boundary mixture, and its
almost-sure Olshanski–Vershik limit recovers the prescribed mixing distribution.
The parameter convention is θ=β/2.

## Main declarations

- `OrbitalBeta.theorem113` proves the extremal classification and diagonal laws.
- `OrbitalBeta.theorem116` proves the measurable, unique mixture representation.
- `OrbitalBeta.theorem36` supplies a measurable version of the boundary limit
  and identifies its probability distribution.
- `OrbitalBeta.mainResults` combines these assertions with common link, pure-law
  and mixture witnesses.

The statements are unconditional on the displayed parameter range. Their
specifications and meaning-carrying definitions are in
`OrbitalBeta/Draft/Statements.lean` and `OrbitalBeta/Draft/Definitions.lean`.
[CORRESPONDENCE.md](CORRESPONDENCE.md) maps the paper to exact declarations and
identifies the coverage limits. [CORRECTIONS.md](CORRECTIONS.md) records the
characteristic-function, variance and operator conventions and the differences
in the proof route.

## Build

Install [Lean using elan](https://github.com/leanprover/elan).
`lean-toolchain` selects Lean 4.35.0. The public dependencies are pinned by
`lake-manifest.json`.

```sh
lake exe cache get
lake build
```

If the Mathlib cache is unavailable, `lake --no-cache build` compiles the
pinned sources. Required companion source is included under `vendor/`.
The build uses the bundled local companions and pinned public dependencies.
See [DEPENDENCIES.md](DEPENDENCIES.md).

## Verify

The source and inventory check requires Python 3.11 or later.
The Comparator additionally requires Linux and Bubblewrap with working user
namespaces.

```sh
python3 verification/check.py
bash scripts/verify.sh
bash scripts/verify-comparator.sh --independent
```

The four Comparator challenges cover the three main results and their common
witness package. Their intentional proof placeholders are confined to the
challenge module, outside the default library build. The corresponding
solutions use the proved results.
[VERIFICATION.md](VERIFICATION.md) describes the commands and the axiom policy.
[VERIFICATION_REPORT.md](VERIFICATION_REPORT.md) records the scope of the
available verification evidence and the source-preservation checks.

## Licence

This project is licensed under the [Apache License 2.0](LICENSE).
Included third-party source retains its applicable licences and notices.
See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

[Citation](CITATION.cff) · [Mathematical references](REFERENCES.md)
