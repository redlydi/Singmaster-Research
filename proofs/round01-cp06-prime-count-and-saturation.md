# Prime-count bounds and a critical-scale obstruction

Write L=log t, w=omega(t), S(t) the half-triangle solutions. This extends CP02, not Singmaster closure. No priority claim absent fuller literature comparison.

## 1. Subset-sum bound on a dyadic edge interval

For U sufficiently large or small t absorbed separately, consider M>=2 and M<=L/(log L)^(7/5), and s actual half-widths in [M,2M]. Put beta=L/M. We have beta >> log M as t grows, uniformly. The factorial equality implies
 log n=(L+log(k!))/k+O(k/n)
in this region because (t k!)^(1/k) lies between n-k and n; n>=exp(L/k) is much larger than k. The function log(k!)/k changes by at most O(log(2M)/M) per unit k on [M,2M], directly from the factorial recurrence. Consequently for actual k<l in this interval
 log(n_k/n_l) >= L(l-k)/(4M^2) - O((l-k) log(2M)/M) - o(1).
Thin the sorted widths by gaps at least H=max(1,ceil(20 M^2/L)) using greedy selection; at least r>=s/H retained rows. Their n values decrease by a factor at least 3. In particular all their 2^r subset sums are distinct (largest differing summand exceeds the sum of all the smaller ones) and every sum is less than 2 max n.

Every prime power q=p^v_p(t) divides some n_i-j_i(q) with 0<=j_i<k_i, as in CP04. Kummer n>=q also implies t<=n^w, so beta+log(2M)>=log n_max and w>=M/2 for large L. For M>=8 choose h=min(w,ceil(4w/M)) largest exact prime powers. If capped at w their product is t; otherwise their log-product is at least hL/w>=4L/M. In both cases the product Q exceeds 2 max n (use M>=8 and log n<=beta+log(2M)). The finite M<8 is trivial.

For any subset of the r indices, the vector of offset sums at these h primes belongs to a box with at most (1+2Mr)^h possibilities. If two subsets give the same vector, their distinct ordinary n-sums are congruent modulo every selected q, hence modulo Q, impossible since they lie in [0,Q). Thus
2^r <= (1+2Mr)^h,
and r <= C h log(2M) since r<=2M. Using r>=s/H and w>=M/2 yields
 s(M) <= C min(M, (1+M^2/L)(w/M) log(2M)).
The small finite M can be absorbed into the same bound.

## 2. Global bound in omega(t)

For any t, 1<=w=O(L/log(2+L)), by comparing product of w distinct primes with (w+1)!. Also all half-widths satisfy k<=2w if L>=2w log(2L): from t<=n^w and n<=k t^(1/k), L/w<=L/k+log k, with k<=L/log 2. If the inequality fails, then w is comparable (up to constants) to L/log L, and CP02 gives N(t)<=C sqrt L<=C' sqrt(w log(2w)), so assume k<=2w.

The sum of section 1 for M<=sqrt L is O(sqrt(w log(2w))) by dyadic summation of min(M,C w log(2w)/M). If L>=w^2, the sum on sqrt L <= M<=2w is O(w^2 log(2w)/L)=O(log(2w)), and the large-index MRSTT region adds O(1).

For L<=w^2, one may instead import a fixed higher n-degree b<=j (j>=2) version of CP02, proved exactly as there with A=a_0(j), D=(j+1)(d+1), W=D(D-1)/2 and d=floor(L/(AM)). The sum of log norms of integer-valued columns P_a(X)=binom(X,a) is bounded by S(log(R/d)+4), S=(j+1)d(d+1)/2, S/W=d/((j+1)d+j)<1/(j+1). The sum of n-degrees is jD/2, so the determinant radius can be chosen r=c_j R^(j/(j+1))d^(1/(j+1)), with fixed c_j>0 sufficiently small. The entry and determinant errors are bounded as in CP02, with fixed j-dependent constants: log total prefactor <= O_j(sqrt L log L)+(L/u^2)O_j(log(2+u^2)), u=M/sqrt L. Choose U_j large so the exponential error is still <=exp(-L/16). Whitmore Prop.6.1 applies with its fixed j and the same d<=2T and tolerance check. Thus for M>=U_j sqrt L,
 s(M) <= C_j sqrt L (M/sqrt L)^(-(j-1)/(j+1)).
All constants depend only on j and the cited analytic results. For sqrt L <= M<=U_j sqrt L the first bound of section 1 already gives O_j(w log(2w)/sqrt L).

Combining the increasing bound O((M/sqrt L) w log(2w)/sqrt L) from section 1 with the decreasing analytic bound, summing the smaller of the two along dyadic scales yields
 O_j(sqrt L (w log(2w)/L)^((j-1)/(2j))).
Indeed write x=M/sqrt L and a=w log(2w)/L=O(1); two bounds are sqrt L * a x and sqrt L * x^(-alpha), alpha=(j-1)/(j+1); their intersection x=a^(-1/(1+alpha)) gives the stated exponent, and geometric summation costs a fixed factor. For a>=1 merely use the analytic sum, which has the same claimed upper bound. The bridge and large-index O(1) are harmless. Since L<=w^2, this is O_j(w^((j+1)/(2j)) (log(2w))^((j-1)/(2j))). Taking j fixed sufficiently large depending on epsilon and absorbing log factors establishes
 **N(t)=O_epsilon((1+omega(t))^(1/2+epsilon)) for every epsilon>0.**
This is a deduction from CP02's normalized basis mechanism and the cited Whitmore/MRSTT results, not an independent formalization.

## 3. Saturation of O(sqrt L) forces dense small-prime inventory

Fix delta,c,C>0. Suppose c M^2<=L<=C M^2 and s>=delta M widths occur in [M,2M]. Greedily thin by a fixed gap h0>=1 so that the retained n's decrease by at least 3, using the estimate above. Then r>=delta M/h0. Fix A'>C+3. If the total log of prime powers q>=M^B is >=A'M, choose a subset until product Q first has log>=A'M. Every log q<=log(max n)<=CM+log(2M), so the total selected weight is <=(A'+C+1)M and the number selected is <=(A'+C+1)M/(B log M). Thus Q>2 max n.

Their offset vectors have at most (1+2Mr)^h values for all subset sums, where h is that selected prime-power count. For fixed B sufficiently large depending on delta,c,C, h log(1+2Mr)<r log 2 for all sufficiently large M, contradicting injectivity exactly as in section 1. Therefore
 sum_{q=p^v_p(t) >= M^B} log q <= A' M.
In words, all except O(M) log-mass must lie on prime powers at most a fixed power of M.

Using CP02 and its dyadic tail O(L^(2/3)M^(-1/3)), a sequence with N(t)>=delta sqrt L contains a positive-density dyadic band M comparable to sqrt L: discard m<=c_delta sqrt L trivially, discard m>=C_delta sqrt L by geometric summation and MRSTT, and use pigeonhole on the remaining fixed number of dyadic scales. Applied to that band, the preceding argument gives
 omega(t) >= (L-O_delta(sqrt L))/(B_delta log M) >>_delta L/log L.
Thus along any sequence with omega(t)=o(log t/log log t),
 **N(t)=o(sqrt(log t)).**

## Remaining gap

There is no uniform zero/constant bound for a densely factored level t. Integer prime inventories with most log-mass on polynomially small powers are not excluded by elementary size or residue constraints. The last theorem restricts possible saturation of the square-root bound, not arbitrarily slowly growing multiplicity. We need an arithmetic contradiction in the actual common-factor allocation of many rows, well beyond local pairwise checks.
