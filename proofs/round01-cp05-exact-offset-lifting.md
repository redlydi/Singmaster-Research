# Exact simultaneous prime power lifts

Partial unconditional results. They constrain actual equal binomial coefficients, including all primes, but do not by themselves imply an absolute multiplicity bound.

Write t=binom(n,k)=binom(m,l), with 2<=k<l<=K, n>=2k, m>=2l, and D=lcm(1,...,K). For each prime p|t, set q=p^e, e=v_p(t). By the Legendre carry argument in CP04 choose an offset a in [0,k-1] and b in [0,l-1] such that q|n-a,m-b. Group the *entire* prime powers by the chosen offset pair; Q_ab is their product.

Define the signed integer A_{k,a}=(-1)^(k-1-a) k binom(k-1,a). Its absolute value divides D: its p-valuation is a sum, over powers p^j<=k, of floor(k/p^j)-floor(a/p^j)-floor((k-1-a)/p^j), each term 0 or 1. This uniform divisor property is essential.

## 1. Nonzero affine difference

Let Delta=A_{l,b}(n-a)-A_{k,a}(m-b). If Delta !=0, we prove the exact divisibility Q_ab^2 | D Delta and hence
 Q_ab <= sqrt(2) D sqrt(max(n,m)).

For a prime in the group put d=v_p(D). If e<=d then q|Delta and p^(2e)|D Delta. If e>d, all other factors n-j have valuation v_p(a-j), since |a-j|<=K and q|n-a. The binomial factorial equality gives v_p(n-a)=e+v_p(A_{k,a}). Set z=(n-a)/A_{k,a} in Q_p; v_p(z)=e. Then exactly
 t = z prod_{j !=a}(1 + A_{k,a} z/(a-j)).
Each factor in the product is 1 mod p^(e-d), so v_p(t-z)>=2e-d. The analogous identity for z'=(m-b)/A_{l,b} yields v_p(z-z')>=2e-d. Therefore p^(2e)|D Delta, giving the group product by coprimality. Since |A_i|<=D, the announced magnitude bound follows.

## 2. Zero affine difference still forces a bounded group

Suppose Delta=0. The rational z=(n-a)/A_{k,a}=(m-b)/A_{l,b} is nonzero. Put
 B_{k,a}(w)=f_k(a+A_{k,a}Dw)/D
       = w prod_{j !=a}(1+(A_{k,a}D/(a-j))w) in Z[w].
Here f_k(X)=binom(X,k) as a rational polynomial. These polynomials have linear term w. We show that B_{k,a} and B_{l,b} have distinct coefficients in degree 2 or 3.

For u=a,v=k-1-a, let S=H_u-H_v and V=H_u^(2)+H_v^(2), where H_u=sum_{1<=j<=u}1/j and H_u^(2)=sum 1/j^2, H_0=0. In f_k(a+A_{k,a}z) the second and third coefficients are A S and A^2(S^2-V)/2. Equality of both coefficients between two offsets implies equality of W=|A|sqrt(V) and R=|S|/sqrt(V), by subtracting twice the cubic coefficient from the square of the quadratic coefficient. V>0 for k>=2.

Sort the sides U=max(u,v), L0=min(u,v). W is strictly increasing with either side (|A|=(u+v+1)!/(u!v!) grows strictly in each; V grows as well). R=(H_U-H_L0)/sqrt(H_U^(2)+H_L0^(2)) strictly decreases when increasing L0<=U and strictly increases when increasing U: adding x=1/(U+1) changes (S,V) to (S+x,V+x^2); the difference is positive because V>=xS (each old reciprocal in the U sum is >=x, and the L0 sum only improves the inequality). More explicitly (S+x)^2 V - S^2(V+x^2)=x(2SV+x V-x S^2)>0 since S>=0 and V>=xS. If W is equal for distinct sorted side pairs, one side increases and the other decreases, so R differs. Equality of both jets would force identical sorted pairs and hence identical widths, impossible. Multiplication by the common powers of D in B preserves this distinction.

Let c be the nonzero first differing coefficient of B_{k,a}-B_{l,b}, of degree 2 or 3. It satisfies |c|<=4D^4(1+log K)^2, by the sums of reciprocal magnitudes <=2(1+log K) and |A_i|<=D. For any grouped prime with e>d, w=z/D has v_p(w)=e-d>0, and B_{k,a}(w)=B_{l,b}(w)=t/D. Dividing by w^{deg c}, the constant term c must be divisible by p^{e-d}; hence q|D c. When e<=d this holds trivially. Thus Q_ab|D c and Q_ab<=4D^5(1+log K)^2.

## 3. Combined bound and limitation

For every assigned offset pair, without any restriction on p or width ratios,
 Q_ab <= max(sqrt(2) D sqrt(max(n,m)), 4D^5(1+log K)^2).
In the deep comparable-width regime log n >> K this is substantially below the trivial row size at the level of one large group, since log D=O(K) by elementary prime estimates. 

The group count k*l grows; the proof does not force any one group to contain enough of the total log t. Indeed the full prime inventory can split into many smaller groups. To close Singmaster one must use higher simultaneous lifts or global concentration/partition restrictions, not a bound for one selected pair of offsets.
