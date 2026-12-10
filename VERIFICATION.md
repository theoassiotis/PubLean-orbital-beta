# Verification

Use Python 3.11 or later for the lightweight source checks.

```sh
python3 verification/check.py
bash scripts/verify.sh
bash scripts/verify-comparator.sh --independent
```

The Python command checks the exact inventory, file hashes, executable-token
contracts, import availability, local companion paths, public dependency pins
and the placement of the four challenge placeholders. It invokes no Lean build.

`scripts/verify.sh` builds the root library and Solution, elaborates the full
statement applications in `verification/Check.lean`, and checks its axiom
reports. The full mathematical types are recorded in
`verification/statements.json`.

The Comparator script uses the native Comparator bundled with Lean 4.35.0.
It builds and exports Challenge and Solution in the supported Bubblewrap
sandbox, compares theorem types and their referenced declarations, checks
reachable axioms, and invokes Lean's kernel. Its `--independent` option adds
lean4lean with the bundled `--import` invocation. Its `--paranoid` option
runs every bundled checker. Run on Linux with Bubblewrap, taskset and working
user namespaces. The script fails if it cannot establish the sandbox.
The only permitted axioms are `propext`, `Classical.choice` and `Quot.sound`.

The four intended challenge placeholders occur only in
`comparators/Challenge.lean`, outside the default build. The Solution
imports the proved principal results. Challenge imports only the
meaning-carrying definitions, whose own imports are Mathlib.

On container systems without `/run/user`, the script supplies that mount point
in a temporary outer namespace. The native Comparator retains its inner
sandbox. A checkout-owned temporary directory supplies writable space.

Logs and command exit statuses are written below `.lake/`. The current
snapshot is identified in [verification/source.json](verification/source.json).
[VERIFICATION_REPORT.md](VERIFICATION_REPORT.md) distinguishes the preserved
historical checks from source-package checks.
