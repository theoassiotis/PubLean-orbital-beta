# Dependencies

The toolchain is Lean 4.35.0. Mathlib is fixed at
`56a005855ea17e0b0958f73ec801ae140b0a1679`; every public transitive package
retains its exact lockfile revision. The complete list is in
[verification/source.json](verification/source.json).

The root Lake configuration remains TOML and retains the existing library
names, namespaces and default target. Companion requirements resolve to local
paths under `vendor/`.

| Local package | Included source and purpose |
| --- | --- |
| `laguerrePilot` | Interlacing regions, Dirichlet weights, weighted-root polynomials and symmetric polynomial intertwinings in `LaguerrePilot`, `LaguerreGeneral` and `LaguerreEvolution` |
| `matrixBougerol` | Ordered-chamber and matrix probability results in `MatrixBougerol` |
| `cauchyMoments` | Transitive matrix-law, moment and integrability inputs in `CauchyMoments` |
| `randomEntire` | Additional compatible `OV` sources and `OrbitalBetaRandomEntire` interfaces for entire-function and ensemble applications |

The first three packages are bundled Lake dependencies. The last is an
additional project with its own configuration, using the root library by a
relative path. Its compatible sources use the same Lean and Mathlib revisions.
Build it from the package root with

```sh
(cd vendor/randomEntire && lake build)
```

All companion mathematical source is included. Each local package carries
a source-content identifier in `SOURCE.json`. The source inventory records
each file's executable-token digest. Public Lean/Mathlib dependencies may
require network access during initial setup. Bundled code requires no external
companion checkout or prebuilt companion artifact.
