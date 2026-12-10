# Verification report

The mathematical source snapshot is identified by
[verification/source.json](verification/source.json).
The source paper is arXiv:1905.08684v2, with the mathematical differences
listed in [CORRECTIONS.md](CORRECTIONS.md).

## Historical proof checks

On 5 December 2026 the native Lean 4.35.0 Comparator checked the explicit
statements for `theorem113`, `theorem116`, `theorem36` and `mainResults`
in namespace `OrbitalBetaComparator`. The primary run exited 0 after
statement agreement, the axiom allowlist check and Lean kernel acceptance.
The additional `--paranoid` run exited 0 after acceptance by Lean paranoid,
lean4lean, nanoda, con-leche, con-ron and Lean default.
lean4lean reported 67,596 declarations. con-leche and con-ron reported 67,599.
These are historical exported-proof checks.

The focused Solution axiom queries reported exactly `propext`,
`Classical.choice` and `Quot.sound` for each of the four exports.
The ordinary root build completed 4,436 Lake jobs and compiled all 334 root
modules. Its source scan found no forbidden proof holes. The ordinary audit
covered 1,330 distinct declarations. The separate application project was
outside that build.

The retained logs are excerpts. Machine-specific launcher command lines were
removed. All remaining Comparator output, including the four intended Challenge
warnings and the final exit status, is retained verbatim. The axiom-log copy
omits its machine-specific command line. Original-log and excerpt hashes are
recorded in `verification/evidence/index.json`.
The excerpts reside in [verification/evidence](verification/evidence).

Launcher compatibility checks returned exit 1 for unavailable namespaces,
a missing mount point and a read-only build path. A setup check with an empty
axiom allowlist returned nanoda exit 101. The three-axiom configuration passed.
A lean4lean invocation without `--import` returned exit 1, while the bundled
invocation with `--import` passed. The successful project runs used the
three-axiom allowlist, the bundled invocation and the supported mount arrangement.

## Source-package checks

The preparation checks compare executable tokens with the sources covered
by the historical record. The 1,291 copied Lean files retain identical
executable tokens, including definitions, theorem types and proof terms.
Comment edits and the relocation to `comparators/` do not change these tokens.
Both Comparator configurations retain the same targets and allowlist.
All nine public package revisions and Lean 4.35.0 are preserved.

Required companion inputs are now local source packages. The complete import
inventory resolves each nonstandard module in the package. This checks source
availability; it does not establish compilation of the adapted path configuration.
The file inventory, hashes, documentation links, shell syntax and content
checks passed during preparation on 6 December 2026.

The new `verification/Check.lean` applications and adapted entry scripts have
not been elaborated or executed against this packaged snapshot. No fresh clean
build, proof export, Comparator run or standalone kernel replay was performed
during packaging. The historical evidence binds executable mathematical content;
the new local dependency arrangement requires a clean build before a fresh
package-level build claim can be made.
