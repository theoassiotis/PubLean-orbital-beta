# Mathematical references

The principal paper is Theodoros Assiotis and Joseph Najnudel,
*The boundary of the orbital beta process*,
[arXiv:1905.08684v2](https://arxiv.org/abs/1905.08684v2), 20 August 2020.

The mathematical library follows the θ=β/2 convention and uses weakly
decreasing interlacing rows. Source numbering in the correspondence and
corrections documents refers to this version.

| Reference or mathematical topic | Included source |
|---|---|
| Orbital beta boundary classification and mixtures | `OrbitalBeta/Draft/Definitions.lean`, `OrbitalBeta/Draft/Statements.lean`, `OrbitalBeta/Boundary/MainResults.lean` |
| Dixon–Anderson links and Laguerre intertwinings | `vendor/laguerrePilot` and `OrbitalBeta/Reuse` |
| Matrix Bougerol theory | `vendor/matrixBougerol`; the companion mathematical paper is [arXiv:1707.09915v2](https://arxiv.org/abs/1707.09915v2) |
| Cauchy ensemble moments | `vendor/cauchyMoments`; the companion mathematical paper is [arXiv:2009.04752v2](https://arxiv.org/abs/2009.04752v2) |
| O–V limits, ensemble consistency and entire-function applications | `vendor/randomEntire/upstream/OV` and `vendor/randomEntire/OrbitalBetaRandomEntire` |

Mathlib supplies the underlying probability, measure, topology, analysis and
algebra libraries. Exact external revisions and bundled-source identifiers
are recorded in [DEPENDENCIES.md](DEPENDENCIES.md) and
`verification/source.json`. Mathematical source comments retain citations
and formula conventions relevant to individual declarations.
