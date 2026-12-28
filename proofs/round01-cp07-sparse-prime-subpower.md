# Sparse-prime multiplicity from simultaneous weighted CRT interpolation

**Partial unconditional theorem:** For every epsilon>0 there exist positive constants c_epsilon,C_epsilon such that if t>=2 and w=omega(t)<=(log t)^c_epsilon, then
 N(t)<=C_epsilon w^epsilon.
In particular along sequences w=(log t)^o(1), w->infinity, N(t)=w^o(1). This materially strengthens the O(w) estimate in this sparse class; no literature priority asserted. It is not a uniform absolute bound.

## 1. Weight-spectrum lemma

Take s actual distinct reduced widths k_i<=K for t, and write n_i>=2k_i, d=lcm(k_i). Define V to be the set of distinct rationals sum_i a_i/k_i<1 with a_i nonnegative integers. Write m=|V| and choose one monomial X^a for every such weight. Each a_i<k_i and total degree sum_i a_i<K. For every full prime power q=p^v_p(t)>K, there is exactly one offset j_i in [0,k_i) with q|n_i-j_i, by the carry localization and q>K. These are simultaneous joint slot tuples J_q. Dropping prime powers q<=K loses a factor dividing L_K=lcm(1,...,K); hence Q=prod_{q>K}q>=t/L_K.

Suppose fewer than m distinct joint slot tuples occur. The integer evaluation matrix on the chosen monomials has fewer than m rows; choose a nonzero integer kernel polynomial P supported on them, with coefficients bounded by H=m!K^{Km} (use independent rows and the signed minors of a maximal-rank subsystem; entries are <=K^K). For all q>K, P(n_1,...,n_s)=P(J_q)=0 mod q. Thus Q divides P(n).

We have t^(1/k_i)<=n_i<=2K t^(1/k_i), directly from the product formula. The chosen weights are distinct multiples of 1/d, all at most 1-1/d. If lambda is the largest weight in the nonzero support then its monomial has magnitude >=t^lambda; the rest have total magnitude <=mH(2K)^K t^(lambda-1/d). Consequently if
 t^(1/d)>2 L_K mH(2K)^K,
the leading monomial dominates and P(n)!=0, while |P(n)|<=mH(2K)^K t^(1-1/d)< t/L_K <=Q. This is impossible by divisibility. We have proved at least m distinct simultaneous offset tuples (and hence at least m distinct primes) under the displayed explicit height hypothesis.

## 2. Lower bound m>=d/s!

Consider all tuples 0<=a_i<k_i. The map sum_i a_i d/k_i mod d from product of cyclic groups to Z/d is surjective because gcd(d/k_1,...,d/k_s)=1. Every fiber has size prod_i k_i/d. Independent uniforms U_i in [0,1) have sum less than 1 with probability 1/s!. Rounding each down to floor(k_i U_i)/k_i gives uniformly distributed tuples and does not increase their sum. Thus at least (prod k_i)/s! tuples have sum <1. On these the residue identifies the weight without ambiguity. Their number of distinct weights is at least d/s!, as claimed.

Combining sections 1 and 2, the height hypothesis forces
 d <= s! w.
This is a simultaneous lcm constraint for *every* chosen s-tuple of actual widths, not a bound merely on an individual width.

## 3. Sparse-prime global consequence

Set L=log t. Fix s sufficiently large, and take c=1/(4s+4). When w<=L^c, all half-widths satisfy k<=2w for sufficiently large L, since w log(2L)=o(L) and the inequalities t<=n^w and n<=k t^(1/k) imply L/w<=L/k+log k. For any s distinct widths choose K<=2w. Then d<=K^s, m<=d, log L_K=O(K), and
 d log(2L_K mH(2K)^K) = O_s(w^(2s+1) log(2w)) = o(L).
Hence the displayed height requirement in section 1 holds uniformly over every such tuple (including bounded w). Consequently all the ordered s-tuples of distinct half-widths have lcm<=s!w.

If h is the total number of half-widths, and h>=s, the count of ordered distinct s-tuples is (h)_s=h(h-1)...(h-s+1). For each possible lcm d'<=s!w, every entry is a divisor of d', hence
 (h)_s <= sum_{d'<=s!w} tau(d')^s <= C_{s,eta} w^(1+s eta)
for every eta>0 using the standard elementary divisor bound tau(d')=O_eta(d'^eta). Since (h)_s>=(h/s)^s when h>=s, we get h=O_{s,eta}(w^(1/s+eta)), also if h<s as w>=1. Choose s>2/epsilon and eta<epsilon/2. Symmetry gives the theorem, with c_epsilon=c and after absorbing finitely many small values in the constant. 

## 4. First remaining implication

The constants are fixed for a chosen epsilon but not uniformly as epsilon->0, and the sparse-prime cut c_epsilon also shrinks. Therefore this cannot be described as O(1). The joint CRT argument yields a lower required prime inventory; it does not rule out an enormous inventory with many small primes. Closing the full conjecture needs exact arithmetic information about specialization of all rows rather than just valuation budgets and weight-degree comparisons. Function-field covers in CP04 demonstrate the distinction between such formal compatibility and actual integer coincidence.
