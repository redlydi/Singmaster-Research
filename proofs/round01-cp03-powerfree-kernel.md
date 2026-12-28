# Small power-free kernel: eventually N(t)<=4

**Partial unconditional theorem (using established PNT, explicit hyper/superelliptic height bounds, and fixed-column collision finiteness).** For fixed integer g>=2 and fixed real A>0, let
c_g(t)=prod_{p|t} p^{v_p(t) mod g}.
Then for all sufficiently large integers t satisfying c_g(t)<=(log t)^A, N(t)<=4. The threshold may depend on g,A (and the fixed-column finiteness theorem is ineffective). This is not a bound for unrestricted t.

## 1. Kernel controls every half-width

Fix t=binom(n,k), 1<=k<=n/2. For each 0<=i<k write n-i=a_i b_i^g with a_i positive g-free. Put a=prod_i a_i. For each p, v_p(a) is congruent to v_p(k! c_g(t)) mod g. Also
v_p(a)<=sum_{j=1}^{g-1} #{i:p^j divides n-i}<=v_p(k!)+g-1.
The difference v_p(a)-v_p(k!c_g(t)) is a multiple of g, at most g-1. Thus a divides k!c_g(t).

We show k=O_g(1+log c_g(t)).
For n>=k^2 and k>=2, the a_i are distinct: two positive numbers of the form a_i b^g in this interval, if different, have distance at least g(n-k+1)^(1-1/g)>k-1, by the mean value theorem and a_i>=1. Let u_j be the j-th g-free positive integer. Its natural density is 1/zeta(g), by inclusion-exclusion with the Mobius function, so u_j~zeta(g) j. Hence c_g(t)>=prod_{j<=k}u_j/k! = exp((log zeta(g)+o(1))k). This yields the claimed bound in this regime.

For 2k<=n<=4k and k large, every prime in (n-k,n] exceeds k and appears with exponent exactly one in t: its square exceeds n, and it divides one numerator term and no denominator. Thus log c_g(t)>=theta(n)-theta(n-k)=(1-o(1))k by the prime number theorem uniformly in this interval.

For 4k<n<k^2, every prime p>k appears at most once in t. Kummer's theorem implies p^{v_p(t)}<=n for all p. Therefore c_g(t)>=binom(n,k)/n^{pi(k)}. For integer n>=2k, the consecutive ratio of this last expression is
(n+1)/(n+1-k) * (n/(n+1))^{pi(k)} >= exp(k/(n+1)-pi(k)/n)>=1
because pi(k)<=k-1. At n=4k its logarithm is ((4 log 4-3 log 3-1)+o(1))k>k for k sufficiently large, by Stirling and PNT. This closes all regimes and absorbs finitely many small k.

## 2. Three least kernel parts give a fixed-degree height estimate

For k>=3 select distinct indices i1,i2,i3 with the three smallest a_i. Their product B is at most (prod_i a_i)^(3/k) <= (k!c_g(t))^(3/k)<=k^3 c_g(t)^(3/k). Their exact equation is
prod_{j=1}^3 (n-i_j)=B y^g,
with y=prod_{j=1}^3 b_{i_j} a positive integer. The monic cubic f(X)=prod(X-i_j) has distinct roots, and coefficient height at most (k+1)^3. 

Use Berczes–Evertse–Gyory, *Effective results for hyper- and superelliptic equations over number fields*, Theorems 2.1 (g>=3), 2.2 (g=2), https://arxiv.org/abs/1301.7168 . With number field Q and S={infinite place}, degree 3, and fixed exponent g, these give
log n <= C_g k^{C_g} c_g(t)^{C_g/k}
for some absolute-in-k,t constant depending only on g. Indeed the bounds are a constant times exp(constant * log max(1,B,coefficients)), and all stated hypotheses are satisfied. Enlarge constants to absorb small k>=3.

Let L=log t. If c_g(t)<=L^A, section 1 gives k=O_{g,A}(log L). Also L<=k log n. Taking logs of the height bound yields
(1-C_g A/k) log L <= O_g(1+log k).
If k>2C_g A+1, the left is at least (log L)/2, while the right is O_{g,A}(log log L), contradiction for sufficiently large L. Thus k is bounded by a constant depending only on g,A, even though its width was not fixed in advance.

## 3. Multiplicity

For fixed 2<=k<l, the equation binom(n,k)=binom(m,l) has only finitely many half-triangle integer solutions, by Beukers–Shorey–Tijdeman (fixed widths; see MRSTT Remark 1.5, https://arxiv.org/abs/2106.03335, and Leshem–Sayag introduction, https://arxiv.org/abs/2611.34736). With a finite fixed set of eligible widths from section 2, no sufficiently large t has two nontrivial half-widths. The trivial width 1 and at most one nontrivial width give N(t)<=4 under reflection.

## Consequence and remaining issue

Along any sequence t->infinity of values with N(t)>=5, log c_g(t)/log log t tends to infinity for every fixed g>=2. This excludes polylogarithmically small power-free kernels even when their prime support varies and widths might otherwise grow. It supplies **no** unconditional bound for power-free t or numbers with large kernels for all fixed g. In particular no new assumption on t can be silently added to Singmaster's conjecture.
