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

