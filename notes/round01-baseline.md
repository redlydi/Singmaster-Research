# Round 01 — Research baseline (2026-12-28)

**Status: OPEN.** Objective: a single absolute constant bounding
`N(t) = #{(n,k): 1 <= k < n, binom(n,k) = t}` for every integer t>1. A growing bound is not closure. No positivity assumption: a counterexample family with unbounded multiplicity would also resolve the conjecture.

Starting main: `f0d4db85c4c8169eff3995fd0dd36e93709c42fb`. Work confined to `research/dot1-singmaster`.

## Exact reduction

Let S(t) be the solutions with 1 <= k <= n/2. For every k there is at most one n, by strict monotonicity in n. Reflection k -> n-k gives N(t) <= 2|S(t)| (central entries counted once). The inequality binom(2k,k) >= 2^k implies k <= log(t)/log(2).

For fixed epsilon in (0,1/3), Matomäki–Radziwiłł–Shao–Tao–Teräväinen, *Singmaster's conjecture in the interior of Pascal's triangle*, QJM 73 (2022), Thm. 1.3, https://arxiv.org/abs/2106.03335 , give at most two solutions in S(t) with k >= exp((log n)^(2/3+epsilon)) for all sufficiently large t. Finite exceptional t are harmless for existence of a constant. Thus the exact remaining target is an absolute uniform bound for the complementary near-edge solutions.

Ben Whitmore, *An improved upper bound on the number of representations of an integer as a binomial coefficient*, Hexagon preprint 2611.00106v1, Nov 5, 2026, https://hexagonmath.org/2611.00106v1 and https://hexagonmath.org/pdf/2611.00106v1 , claims N(t) <= (log t)^(1/2+o(1)) from an interpolation determinant and exponential-polynomial zero bound. Its Lean formalization is stated conditional on the published interior theorem. This is not a full resolution or an independently rebuilt certificate in this round. Remark 1.5 describes why the analytic method alone naturally stops at exponent 1/2.

King–Williams, *A bound for repeated binomial coefficients having large prime power factors*, NNTDM 32 (2026), 430–438, https://doi.org/10.7546/nntdm.2026.32.2.430-438 , Corollary 5.1 gives N(t)<=2r for sufficiently large t with a prime-power factor >=t^(1/r), r fixed. Indeed Kummer's theorem gives p^{v_p(t)} <= n for each representation, and k>=r+1 with k<=n/2 would yield t>=binom(n,r+1)>t for sufficiently large t. This cannot cover the near-edge regime without further arithmetic.

## Research lanes

Six real Astra 6.2 MAX subagents tasked with independent full-proof attacks: p-adic rigidity, normalized determinant, Diophantine geometry, multiscale inverse curve, exact factorial identities, sieve/short intervals. No audit-only lane. Coordinator investigates global arithmetic coupling.

## First unpaid implication

For arbitrarily large t, the near-edge solutions may have many distinct unbounded k; none of the cited results provides a bound independent of t. A bound for fixed indices, fixed number of prime factors, or any finite search is insufficient. We seek a global constant or an explicit unbounded family, not a surrogate.

Next: exploit the simultaneous integral-factor constraints among all representations, and test whether normalized interpolation determinants genuinely improve the existing upper bound.
