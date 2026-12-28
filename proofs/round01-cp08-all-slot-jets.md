# Full Cartesian offset support at very large multiplicative height

**Partial unconditional theorem.** There exists a universal constant C such that, for distinct actual half-widths k_1,...,k_r>=2 at one t, put D=prod_i k_i. If log t > (10D)^C then EVERY choice of routing the maximal prime powers p^v_p(t) to one divisible numerator term in every row realizes ALL D Cartesian tuples of offsets. In particular omega(t)>=D.

As a consequence there exists an absolute c>0 such that, uniformly for t>=2 with w=omega(t)<=(log t)^c, 
 N(t)=O(1+log(2+w)/loglog(3+w)).
This strengthens CP07 on one fixed-power sparse-prime regime, but is still not an absolute bound.

## 1. Inverse branches and controlled coefficients

Use the irreducible simultaneous fiber C from CP04, with variables z and x_i satisfying (x_i)_{k_i}=k_i! z. Over z=0 its D branches are indexed by tuples j_i in [0,k_i-1], all unramified. Individual branch x_{i,j}(z) is analytic near zero and takes value j at zero. Let K=max k_i, S=sum k_i (both bounded by D^2), and m=4rD. Denote by P_{i,j}(z) its Taylor polynomial through degree m-1.

Write G(u)=(j+u)_k/u, a polynomial with integer coefficients, constant G(0)=(-1)^{k-1-j}j!(k-1-j)! dividing K! up to sign. By Lagrange inversion the coefficient of z^a, a>=1, in x_{i,j}(z)-j is
 (k!)^a/a * [u^{a-1}] G(u)^(-a).
Expanding the inverse power about the nonzero constant shows its denominator divides a |G(0)|^(2a-1). A common denominator J0=m!(K!)^(2m) clears every branch coefficient through degree m-1. All coefficients after this clearing have log magnitudes D^{O(1)} universally: e.g. ||G||_1 <= (K+1)^K, each inverse coefficient is a sum of at most exp(O(m log(m+K))) products of at most m such coefficients and factorial powers, hence polynomial in D in logarithmic height. Here r<=D, m<=4D^2, K<=D. Multiplying or truncating a product of at most S branch polynomials through degree m-1 preserves logarithmic height D^{O(1)}, after clearing by J0^S.

## 2. Interpolation conditions at all observed branches

For each maximal prime power q=p^v_p(t) choose one offset in each row with q|n_i-j_i(q), which exists by the Legendre argument. Let U be the number of distinct joint tuples of these assignments. Suppose U<=D-1.

Put A=m-2r. Consider the AD monomials z^a prod_i x_i^{b_i}, 0<=a<A, 0<=b_i<k_i. For each observed tuple impose the m homogeneous linear conditions that the first m Taylor coefficients after substitution of its inverse branches vanish. There are mU<=m(D-1)<AD conditions, since m>2rD. Their coefficient matrix is rational with cleared integer entries of logarithmic height D^{O(1)} by section 1 and dimensions <=4D^3. Determinant minors of a maximal-rank subsystem give a nonzero integer polynomial F in these AD monomials with coefficient logarithmic height D^{O(1)}, uniformly in all widths and assignments. This is purely finite integer interpolation. Since C is irreducible and finite free over C[z] with product power basis prod x_i^{b_i}, the nonzero F is not identically zero on C.

## 3. Exact lifting even at small primes

Put J1=J0(K!)^m. For each branch,
 J1 [j+u-P_{i,j}(f_{k_i}(j+u))] in u^m Z[u].
Indeed the coefficients of this polynomial are cleared by J1 (f_k has denominator k!), while formal inverse composition has its first m terms zero. At an actual row n_i with q|n_i-j_i, evaluate u=n_i-j_i:
 q^m | J1 (n_i-P_{i,j_i}(t)).
By telescoping monomials and clearing their denominators using J1^S, this implies q^m divides J1^S(F(t,n)-F(t,P_{i,j_i}(t))). The branch Taylor conditions from section 2 also imply J1^S F(z,P_{i,j_i}(z)) is an integer polynomial divisible by z^m; substituting t gives q^m divisibility of the other term. Hence q^m divides J1^S F(t,n) for every maximal prime power of t, without assuming p>K or removing any primes. Product yields the exact global divisibility
 t^m | J1^S F(t,n).

For actual n_i<=2K t^(1/k_i), the exponent of t in every monomial of F is at most (A-1)+sum_i b_i/k_i <= m-1. The prefactor, even after multiplying by J1^S, is exp(D^{O(1)}). Thus for log t>D^{C_1} with a sufficiently large universal constant (absorbing absolute numerical factors), the divisible integer is smaller in magnitude than t^m, forcing F(t,n)=0.

## 4. Norm obstruction and universal height

Take R(z)=prod F(z,x) over the D root tuples of the monic equations. The basis argument in section 2 implies R is a nonzero element of Z[z] (determinant of multiplication, or separate symmetric polynomials). On |z|<=1, every root |x_i|<=2K by the monic factorial product inequality. Thus |R(z)|<=exp(D^{O(1)}) since F has polynomial-in-D degree, coefficient log-height, and number of monomials, and D factors occur. Cauchy's coefficient estimates followed by the integral polynomial root bound imply log |t|<=D^{C_2} whenever R(t)=0, for some universal exponent, contradicting a sufficiently large log t>(10D)^C. All height estimates above are polynomial in D in logarithmic form, not merely constants depending on a fixed list. For clarity, conservative estimates from the construction give logarithmic heights of cleared branch coefficients bounded by (10D)^5, jet entries by (10D)^7, pivot minors by (10D)^11, the archimedean divisibility prefactors by (10D)^12, and the norm by (10D)^13; choosing a larger universal C is harmless. 

Therefore U cannot be smaller than D. Since there is at most one tuple chosen per distinct prime, w>=D.

## 5. Consequence for sparse prime inventory

Let L=log t and w<=L^c, for fixed sufficiently small c<1/(3C). For large L every half-width k<=2w, by t<=n^w and n<=k t^(1/k), giving L/w<=L/k+log k with log k<=log(2L). If the product of all distinct nontrivial half-widths exceeds w, pick a minimal subset crossing w. Its D<=2w^2, since each factor <=2w. Then L>(10D)^C for all sufficiently large L by choice of c; the full support theorem implies w>=D, contradiction. Thus the product of nontrivial half-widths is at most w. If their number is R, this product is at least (R+1)!, giving R=O(log(2+w)/loglog(3+w)) by Stirling. Trivial width and symmetry give the asserted bound. Finitely many small t absorbed.

## 6. Exact remaining obstacle

The proof only works when log t is polynomially large in the product of selected widths and requires a dense enough prime inventory. If widths themselves exceed all small fixed powers of log t, the height requirement is not forced even for two widths. Even the product bound permits a slowly unbounded number of widths as w grows. The simultaneous curve supports all Cartesian branches; at generic function-field heights it does not supply an integer contradiction by itself. A future step must exploit actual arithmetic specialization or shrink the height cost drastically. We cannot conclude Singmaster's O(1).
