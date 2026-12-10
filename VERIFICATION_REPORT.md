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

The source-package checks above were performed on 6 December. The fresh
compilation below additionally validates the bundled dependency arrangement and
`verification/Check.lean`. The historical Comparator and kernel results remain
separate proof checks.


## Fresh checkout compilation — 10 December 2026

The tested release source is `3034118c2d65fb0e4aee12fb8f87d88bbfbaf8dc`.
The isolated checkout began at `3405625e2cb6ae9e38766953e67320154e82c755`,
where all 334 root modules were compiled freshly. The application lockfile was
then corrected to encode the unchanged hyphenated root package name as the
quoted Lean name `«lean-orbital-beta»`. The documented verification script was
rerun successfully at the tested source above. All mathematical source and
public dependency revisions are identical between these two commits.

The environment was Linux x86-64, Lean 4.35.0 (commit
`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`), Lake 5.0.0-src+eb6cafb and
Python 3.12.14, with three Lean threads. Exact-revision public package source
and build caches were used. Root and bundled companion code had no preseeded
build artifacts. All required companion input came from the bundled source.

| Command or check | Outcome |
| --- | --- |
| `lake exe cache get` | Timed out at 45 seconds, exit 124, after HTTP 403 responses. Matching pinned public cache inputs were available locally. |
| `bash scripts/verify.sh` | Exit 0. Root build completed 4,436 jobs; Solution built successfully. Full-type contract applications elaborated and the axiom policy passed. |
| `lake -d vendor/randomEntire build` | Exit 0 after the lockfile correction. Completed 4,569 jobs and freshly compiled all 116 application modules. |
| Owned-source compilation | All 334 root and 116 application modules compiled freshly. No compiler errors or warnings. Required companion modules also compiled from source. |
| Main declaration axioms | Eight reports for the four production exports and four Solution exports use exactly `propext`, `Classical.choice` and `Quot.sound`. |

An initial inventory invocation rejected an auxiliary local file, exit 1.
After that file was moved outside the source tree, the inventory passed. The
first application invocation exited 1 while reading the lockfile's unquoted
hyphenated package name. Its corrected spelling changes the identifier
encoding only. The dependency revisions, toolchain, definitions and proofs
are preserved.

The test commands, statuses, dependency and input hashes are recorded in
[the compilation summary](verification/evidence/clean-build-20261210/summary.json)
and [input binding](verification/evidence/clean-build-20261210/inputs.json).
Supporting [root build](verification/evidence/clean-build-20261210/root-build.log),
[application build](verification/evidence/clean-build-20261210/application-build.log)
and [contract/axiom](verification/evidence/clean-build-20261210/contracts.log)
logs are included. Absolute checkout prefixes in the new log copies are
normalized to `<checkout>`; their original and normalized hashes are listed
in [the log index](verification/evidence/clean-build-20261210/logs.json).

No new Comparator, proof-export or independent-kernel replay was run.
Compilation establishes acceptance of these sources and interfaces in the
pinned environment. The mathematical correspondence and scope qualifications
remain those in CORRESPONDENCE.md and CORRECTIONS.md.
