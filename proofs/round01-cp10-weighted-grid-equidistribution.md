# Weighted Cartesian grid equidistribution

Strengthens CP08 from support to logarithmic mass. Let t, L=log t, r distinct half-widths k_i>=2, D=prod k_i, K=max k_i, and choose one slot j_i(q) with q|n_i-j_i(q) in every row for each full prime power q||t. For any subset T of the D-grid, write s=|T| and M_T=prod_{q:j(q) in T}q.

There exists a universal constant C such that, for every T simultaneously,
 |log M_T-(s/D)L| <= C D^4 sqrt(L log(2+L)).
In particular this holds without any prime lower cutoff or independence assumption; the error may be larger than L for large D, when the estimate is vacuous. This is a genuine simultaneous weighted constraint, not a proof of Singmaster.

## Proof with variable jet multiplicity

The cases s=0,D are immediate. For each integer m>=1, put A=floor(ms/D)+1. Consider the AD monomials z^a prod_i x_i^{b_i}, 0<=a<A,0<=b_i<k_i, as in CP08. Impose vanishing of the first m Taylor coefficients at each branch in T, exactly ms linear constraints. Since AD>ms, there is a nonzero integral kernel polynomial F.

For completeness the variable-m height costs are as follows. Here K,r<=D and S=sum k_i<=D^2 (indeed S<=D for all k_i>=2). The Lagrange coefficients of the branch through j, with G(u)=(j+u)_k/u, are (k!)^a/a [u^{a-1}]G(u)^(-a) for 1<=a<m. Their denominators divide J0=m!(K!)^(2m); expanding the inverse around its constant term gives log cleared coefficient heights O(m K log(2mK)) using ||G||_1<=(K+1)^K. Truncating products of <=S branch factors and clearing by J0^S gives log jet-entry heights O(m D^3 log(2mD)). There are O(mD) columns and rows (A<=m+1), so pivot-minor integer kernel construction gives log coefficient height O(m^2 D^4 log(2mD)), by elementary determinant size (including factorial). J1=J0(K!)^m and all extra denominator clearances contribute at most O(mD^3 log(2mD)) logarithmic height. These bounds have universal constants.

For each q assigned to T, the same exact inverse-composition identity as CP08 gives q^m | J1^S F(t,n), including small primes. Thus M_T^m divides this integer. We must verify it is nonzero before comparing size. The simultaneous curve is irreducible (CP04) and F uses its product power basis over C[z], so its relative norm R(z) is a nonzero integral polynomial. On |z|<=1 all root coordinates have magnitude <=2K; the product of D factors gives log sup norm O(m^2 D^5 log(2mD)). Indeed F's coefficient log-height is as stated, its number of monomials O(mD), its x-degree <=S. Thus the integral root bound shows that if
 L > C0 m^2 D^5 log(2mD)
for a sufficiently large universal C0, then F(t,n)!=0.

Since n_i<=2K t^(1/k_i), the t-exponent of any monomial is <=A-1+r<=ms/D+r. Including the clearance, its log magnitude is at most (ms/D+r)L+O(m^2D^4 log(2mD)). The divisibility and non-vanishing give
 log M_T <= (s/D+r/m)L + O(mD^4 log(2mD)).
Apply the identical argument to the complement, using log M_T+log M_complement=L, to obtain the lower bound with the same error.

If L is sufficiently large relative to D^5 log(2+L), choose m=floor(c0 sqrt(L/(D^5 log(2+L)))) with c0 a sufficiently small universal constant so m>=1, the root condition holds, and m is comparable to that expression. Since D<=L in this nontrivial range, log(2mD)=O(log(2+L)). With r<=D the error rL/m+O(mD^4 log(2mD)) is O(D^(7/2) sqrt(L log(2+L))) <= O(D^4 sqrt(L log(2+L))). If this m would be less than a fixed positive constant, the claimed error already exceeds a universal multiple of L, so the trivial bound suffices. This proves the claimed uniform estimate.

## Further weighted sector consequence

Let Q=max_{p|t} p^v_p(t) and u=L/log Q (>=1). For u<=L^(1/100), all half-widths satisfy k<=2u for sufficiently large L, from L/k+log k>=log Q=L/u and k<=L/log 2. If the product of all distinct nontrivial half-widths exceeds 2u, choose a minimal subset crossing that threshold, hence D<=4u^2. The tuple to which Q is assigned has mass >=log Q; apply the theorem with s=1:
 1/u <= 1/D + C D^4 sqrt(log(2+L)/L)
       < 1/(2u)+O(u^8 sqrt(log(2+L)/L)).
This is impossible for large L since u^9 sqrt(log(2+L)/L)=o(1) in this sector. Thus the product of distinct nontrivial half-widths is <=2u. Their number is O(log(2+u)/loglog(3+u)), as in CP08. This holds regardless of omega(t), but is not a fixed constant if u grows.

## Limitation

Uniform log masses on a complete Cartesian grid are compatible with many distinct factor partitions in the abstract. For arbitrary widths one can assign primes to the full tuples with near-uniform log weights; the slice products then factor t exactly in each view, but they are NOT forced to be literal consecutive numerator terms. The unresolved step is this exact arithmetic additive spacing, or an alternate upper constraint forcing a globally incompatible inventory. No claim that every possible t meets this small-u condition or the small-D height regime.
