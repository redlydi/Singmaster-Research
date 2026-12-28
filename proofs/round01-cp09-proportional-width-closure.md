# Absolute multiplicity in fixed prime-support-proportion sectors

**Partial unconditional theorem (using published MRSTT only for the interior):** For each fixed delta>0 there exists C_delta such that for every t>=2 the number of half-widths k>=delta omega(t) with binom(n,k)=t, k<=n/2, is at most C_delta. There is NO assumption that the unrestricted number of widths is bounded. This proves an actual constant in a sector, not a growing estimate there.

We develop the simultaneous prime-power cloud and its lattice-width slicing. Write w=omega(t), L=log t. The trivial bound k<=L/log 2 and n<=k t^(1/k) are available. Since t<=n^w by Kummer, either L=O_delta(w log(2w)) or, choosing a sufficiently large constant in this comparison, k<=2w for every representation and log n<=L/(delta w)+log(2w) for the widths in question. To see the first alternative covers the possible failure of k<=2w, L<=2w log(2L) implies L=O(w log(2w)) by the elementary inverse-log estimate. In this alternative k>=delta w yields log n=O_delta(log(2w)) and hence the published MRSTT interior region for sufficiently large w. There are at most two such half-widths for sufficiently large t. Bounded w is harmless in the second alternative by k<=2w, and in the first t is bounded. We work in the deep alternative L>C_delta' w log(2w) with C_delta' as large a constant as needed.

Let s be the number of the selected widths, n=(n_1,...,n_s), K=max k_i<=2w, N=max n_i. Each maximal prime power q|t is assigned a joint offset vector a_q, 0<=a_{qi}<k_i, with q|(n_i-a_{qi}) for every i, as in CP04. 

## 1. Large mass in one bounded-dimensional cloud

Fix integer d>=max(2,ceil(8/delta)). Set Y=[(d+1)d! N K^{d-1}]^(1/d). Let the cloud consist of the a_q with q>Y, each assigned its log q mass (multiple q may occupy one point). The omitted weight is at most w log Y. Since log N<=L/(delta w)+log(2w), w log Y<=L/(delta d)+O_d(w log(2w)) <=L/2 by the choice of constants.

Every d by d minor of the vectors n-a_q vanishes: select d columns, each divisible by its assigned q, and subtract the first column from the others to bound the absolute determinant by d!N K^{d-1}; divisibility by the product of those q and their size >Y forces zero. Repeated offsets cause no issue. Their span, and hence the affine dimension r of the cloud, is <=d-1.

In every retained cloud of mass >=L/3 and affine dimension r<=d-1, n belongs to its affine hull. Otherwise, choose r independent differences of offset vectors from a base offset a0. Some r+1 coordinate projections of these differences plus n-a0 are independent. Signed r by r minors give an integral functional lambda on those coordinates with coefficients O_d(K^r), killing the differences but not n-a0. Then all retained q divide the same nonzero integer lambda(n-a0) of size O_d(K^r N). Its log is O_d(log K)+log N=o(L) uniformly as w grows in the deep alternative. This contradicts product of retained q having log mass >=L/3. If r=0 the same argument simply selects a differing coordinate.

## 2. Slice away narrow lattice directions at small cost

For a current cloud with span V of its offset differences and base point a0, let Lambda=V intersect Z^s be the saturation lattice of rank r, and Lambda* its real-linear integral dual. Since n and every a_q are in the same affine hull, n-a_q lies in Lambda. More importantly n-a_q in q Z^s implies (n-a_q)/q lies in Lambda. Thus every lambda in Lambda* satisfies q | lambda(n-a_q).

Define width W(lambda)=max_q lambda(a_q-a0)-min_q lambda(a_q-a0). This is a norm on the real dual of V since the differences span V; integer for lattice functionals. Choose a fixed small eta>0 depending only on delta,d, e.g. eta=delta/(100d) (if delta>2 the deep sector is empty).

If nonzero lambda in Lambda* has W(lambda)<eta K, let a= lambda(n-a0), an integer. Retain only points with lambda(a_q-a0)=a. For each distinct other integer value b, all q in that slice divide the same nonzero integer a-b. Its size is O_d(K^r N): choose r independent differences of offsets and r coordinate projections with a nonsingular integer minor. Cramer's rule expresses lambda as a combination of those coordinate projections with coefficients O_d(K^r), since the values of lambda on the chosen differences have absolute values <=W(lambda)<=K, and the denominator determinant is a nonzero integer. Thus |a-b|=|lambda(n-a_q)|<=O_d(K^r N).

There are at most eta K+1 other occupied integer values. Total log mass removed is at most
 (eta K+1)(log N+O_d(log(2K))).
Using K<=2w and the log N bound, this is <= (2eta/delta+o(1))L + O_d(eta w log(2w)) <= L/(6d), after fixing the large constant C_delta' and sufficiently large w. The o(1) from the +1 term is uniform. In particular a nonempty slice is retained and its affine dimension strictly falls. Its weight remains >=L/3 after at most d iterations, so section 1 reapplies to show n lies in its new affine hull. Recompute the saturation lattice there. Iterate until r=0 or all nonzero integral duals have norm width >=eta K.

## 3. Packing forces a constant number of physical coordinates

For the resulting rank-r lattice, every coordinate restriction pi_i to V is a dual lattice element of width <=K. Distinct lattice elements within this width ball have distance >=eta K. A standard disjoint norm-ball volume packing gives at most (1+2/eta)^r such elements (trivial when r=0).

These s coordinate restrictions must all be distinct. If pi_i=pi_j, since n-a0 belongs to V we get n_i-n_j=a0_i-a0_j, so |n_i-n_j|<K. But distinct actual half-widths in the deep regime have row numbers separated by more than K: if k<l, n_i=n>m=n_j by monotonicity, and if m>=n-K, then
 binom(m,l)>=binom(n-K,k+1)
 >=binom(n,k)*(n-k)/(k+1)*(1-K/(n-k))^(k+1)>binom(n,k)
for n>=8(K+1)^2 (the condition holds in the deep alternative since n>=exp(L/(2w))). The first comparison uses n-K>=2l, valid here. This contradicts the shared value. Thus s<=(1+2/eta)^(d-1), depending only on delta. This completes the proof in every regime after enlarging C_delta for finitely many small values.

## 4. General profile consequence

The same proof (with K~M, N=max n_i) applies to any dyadic deep-edge band M<=k_i<=2M if prime powers q>[(d+1)d!N (2M)^{d-1}]^(1/d) carry a fixed positive fraction c of L. Indeed log N<=L/M+log(2M), M log M=o(L) in that deep-edge regime, so the separator bound and small-loss cutting proceed with constants depending on d,c and the final packing is constant. Thus an unbounded same-dyadic-band count would force at each fixed epsilon>0 the log mass of prime powers q>N^epsilon to be o(L), by choosing d>2/epsilon. This is stronger than merely having one small largest prime factor.

## 5. Remaining obstruction

The unrestricted conjecture can have all unboundedly many exceptional widths k/omega(t)->0. In that case the omitted weight w log Y can consume the whole budget, and no fixed-dimension cloud follows from optimally choosing the large prime powers. The profile consequence also cannot bound an unbounded number of widely separated dyadic bands. This is a genuine constant-sector theorem, not an absolute bound on unrestricted N(t). No full proof or formal verification claimed.
