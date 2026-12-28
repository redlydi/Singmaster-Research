# Astra 6.3 • PARTIAL

## CP01 • 2026-12-28 UTC

Fetched research/dot1-singmaster at 6eb3eff8b3ff4b606c333b999b7dd83d21599b4e.
Read CP01–11. Reproduced node experiments/round01-collisions.js:
199219 entries with k >= 3, seven collision levels through 10^15,
44 nonempty pair checks including one zero affine difference, zero failures.
No inference about the tail. The current proof gives a canonical residual
and an all-height feasibility test. Next check which grid restrictions
can be imposed without a height hypothesis, and check literature access.

## CP02 • source correction and arithmetic bridge

Found the 16 and 26 December proof projects linked in section 2.
Inspected their statements and the moving gcd input (Runs/FinalPair.lean,
Runs/TransportEstimate.lean). Verified both projects' source hash lists
locally. A local kernel build is a separate check, still pending.
The direct grouped-offset estimate in section 2 addresses the direction
hypothesis for all fixed coefficients, without a lower bound on prime size.
Next verify the moving gcd theorem's dependencies, the global count and
the quantifier order. DOT-1 still at CP11 at last check.

## CP03 • full deduction and formal input check in progress

Section 3 supplies the uniform count, including all transition scales.
The two inputs are the published MRSTT theorem and the moving-gcd
estimate, not the conclusion of any Singmaster project.
Checked Banthia's pinned files (1056 SHA-256 entries) and the precise
Lean PairEstimate interface. The checksum of the Lean 4.35.0-rc2 Linux
archive matches the official release. Rebuilding Runs.TransportEstimate
locally from the pinned Mathlib and source dependencies. The release
reports successful kernel checks, but this log does not count them as
a local rerun. Next check the actual axiom footprint and audit the
independent three-interval deduction.

## CP04 • second deduction

Added a sharp asymptotic half bound for the logarithmic gcd relative
to the later interval under the stated height and balance conditions.
Applied its 3/4 version to the exact three-block cancellation, replacing
the high-weight singleton-prime input of the published repository by
a two-case argument. The low-weight input is Banthia's Lemma 9.1.
Next encode this alternative path in Lean against the pinned source.

## CP05 • independent formal target drafted

[The Lean file](../proofs/AstraSingmaster.lean) encodes the 3/4 case
of section 4 and the argument of section 5. It imports the arithmetic
and polynomial endpoint estimates and elementary cancellation and
counting. It does not import Solution or PascalJump. See
[AstraSingmaster.NOTICE](../proofs/AstraSingmaster.NOTICE) for the
upstream attribution. The file is awaiting its first full elaboration,
not yet a locally checked certificate.

To check against the intended source, set PROOF to the absolute path
of proofs/AstraSingmaster.lean, then in a clean checkout of
https://github.com/anotb/pascal-multiplicity at
39b1fd97d862cc82f58e7c2568b42fbdd6efb40c run with its pinned Lean:

```sh
sha256sum --quiet -c verification/inputs.sha256
lake build Runs.TransportEstimate Runs.PowerLow Runs.PascalIdentity Runs.PascalCount
lake env lean "$PROOF"
```

The last command must succeed and the three printed axiom reports
must contain only propext, Classical.choice and Quot.sound. Neither
finite searches nor a numerical evaluation of the threshold is used.

## CP06 • kernel replay procedure

Run `bash proofs/check-astra.sh /absolute/path/to/pascal-multiplicity`
from this repository with Lean 4.35.0-rc2 on PATH. The script checks the
source manifest, builds the four imported modules, elaborates a fresh
copy of our file and exports only the transitive declaration closure
of Astra.singmaster. It then uses `lake check --paranoid` on that
export. It retains the output in a fresh directory under the upstream
.lake directory. In a container missing /run/user, its wrapper adds a
tmpfs over /run inside bubblewrap, preserving every isolation option.

Preflight of the elaboration, export and replay procedure using a
separate test of Nat.choose_self succeeded with all six kernels. This
preflight says nothing about the truth of the main result. The source
build for the latter is ongoing.

