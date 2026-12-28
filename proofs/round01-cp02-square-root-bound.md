# Fixed-degree integral determinant: N(t) = O(sqrt(log t))

**Status:** rigorous deduction from the cited analytic results (not a proof of Singmaster or an independently formalized statement). New refinement in this investigation: integer-valued polynomial basis in the interpolation determinant. Priority not asserted before a comprehensive literature comparison. We use Whitmore's Propositions 3.1 and 6.1 and his large-index Lemma 7.1, the last based on the published MRSTT theorem. Source: https://hexagonmath.org/pdf/2611.00106v1 .

Let L=log t and S(t)={(n,m):binom(n,m)=t, 1<=m<=n/2}. N(t)<=2|S(t)|, with at most one n for each m. We show |S(t)|=O(sqrt L) with an absolute constant, assuming these cited theorems. All constants below are fixed independently of t.

Fix the n-degree b<=2 and A=a_0(2) as in Whitmore. Let U>=1 be a sufficiently large absolute constant fixed later. Trivially the solutions m<=U sqrt L contribute O(sqrt L). For L sufficiently large, Whitmore Lemma 7.1 gives at most two solutions with m>=L/(log L)^(7/5).

Consider M in [U sqrt L,L/(log L)^(7/5)], and an integer center x0 in [M,2M]. Let beta=L/M, R=x0/2, d=floor(beta/A), D=3(d+1), W=D(D-1)/2, B=3x0 exp(2L/x0), and delta=exp(-L/8). Uniformly over these centers as L tends to infinity:
- beta/A tends to infinity, beta/(2A)<=d<=beta/A, d<=R;
- log(B+1)<=4beta, D<=6beta/A;
- x0>=exp(30), L/x0>=100 log x0.

Thus Proposition 3.1 supplies holomorphic F on the disk of radius R about x0, bounded by B there, with |F(m)-n|<=delta for each actual solution m in that disk, and the holomorphic kappa representation needed by Proposition 6.1.

## Normalized integer determinant

For j=0,...,d use P_j(X)=binom(X,j), a polynomial integer-valued at every integer (including negative X). For b=0,1,2 form columns P_j(m-x0)n^b. If D distinct solutions are in a disk of radius r about x0, the resulting determinant is an integer.

On |X|<=R, P_0=1 and |P_j(X)|<=(2eR/j)^j for j>=1 (by d<=R and j!>=(j/e)^j). Let S=3d(d+1)/2. Summing log norms of these columns before multiplication by F^b gives at most S(log(R/d)+4): use j log(d/j)<=d/e and sum j=d(d+1)/2. The sum of the exponents b over all columns equals D.

For the determinant Delta_F with n replaced by F(m), the Schwarz interpolation argument gives
log |Delta_F| <= log(D!) - W log(R/r) + S(log(R/d)+4) + D log B.
Indeed rescaling all centered arguments by a common complex variable gives a holomorphic determinant vanishing to order at least 0+1+...+(D-1) at zero, because Taylor coefficient degrees must be distinct for a nonzero determinant. On the outer disk the determinant is bounded by D! times the product of column suprema. Apply the Schwarz lemma of order W.

Take r=exp(-10A-10) R^(2/3)d^(1/3).
Since S/W=d/(3d+2)<1/3 and d<=R, the log(R/d) terms cancel in the favorable direction. Also D log B/W=2 log B/(3d+2)<=6A and log(D!)/W=o(1). Thus log |Delta_F|<-1, for L sufficiently large, uniformly in the chosen M,x0. Also r<=x0/(4A).

## Approximation error including normalization

Let H=(2eR/d)^d(B+1)^2. Each original or modified entry is bounded by H (the bound (2eR/j)^j is increasing for j<=d<=R). Each entry difference is at most 2H delta, by |n-F(m)|<=delta and b<=2. Telescoping products in the determinant gives
|Delta-Delta_F| <= 2D D! H^D exp(-L/8).

Put u=M/sqrt L>=U. Since R<=M, d>=beta/(2A), R/d<=2Au^2; D<=6beta/A and d<=beta/A. We have
log(2D D! H^D)
<= O(sqrt L log L) + (L/u^2)[6 A^(-2) log(4eAu^2)+48/A].
The O term is uniform for u>=U. Fix U large enough that the bracket divided by u^2 is at most 1/32 for every u>=U. Then for sufficiently large L the displayed log is at most L/16. Hence |Delta-Delta_F|<=exp(-L/16), |Delta|<1, and Delta=0 by integrality.

If at least D solutions lie in the window, all D-row minors vanish. Thus there are polynomials A_0,A_1,A_2 of degree <=d, not all zero, with sum_{b=0}^2 A_b(m)n^b=0 on all its solutions. Nonzero coefficients in the P_j basis give a nonzero polynomial since that basis is independent. If fewer than D, their number is already O(beta).

## Zero bound and global sum

For Proposition 6.1 with k=2, put T=L/(Ax0). We have T>=beta/(2A) tending uniformly to infinity; d<=2T. Its holomorphic variation parameter eta_0 from Proposition 3.1 tends uniformly to 0. Its tolerance delta_5=exp(-1000*9*(T+1)*log(6x0+6)) exceeds delta for large L because (T+1)log(6x0+6)=O(sqrt L log L)=o(L). Distinct m are integers, so separated by at least 1, and r<=x0/(4A).
Consequently Proposition 6.1 bounds the window count by 17*11*T=O(beta). Together with the fewer-than-D case, this holds in every window.

The radius r is bounded below by a fixed positive multiple of (LM)^(1/3), and bounded above by M. Cover [M,2M] by O(M/(LM)^(1/3)) windows with integer centers in [M,2M]; for sufficiently large L integer rounding costs a fixed factor. Thus on this interval the count is
O( (M/(LM)^(1/3)) (L/M)) = O(L^(2/3) M^(-1/3)).
For M=2^i U sqrt L, i>=0, up to the large-m cutoff, the resulting geometric sum is O(sqrt L). The small-m and large-m regions described at the start finish the proof. Symmetry and finitely many small t give N(t)=O(sqrt(log t)).

## Remaining gap

This removes the subpower exponent loss in the November preprint using fixed determinant degree. It does NOT turn the bound into O(1): when M is on the order of sqrt L the zero bound and trivial small-index count remain of that order. To prove the conjecture, arithmetic must constrain actual binomial points more strongly than arbitrary approximate zeros of low-degree analytic curves. Next attack: simultaneous prime-power atom assignments and divisibility/special arithmetic on the forced curve. No full proof or Lean claim.
