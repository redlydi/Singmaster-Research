# Singmaster research • PARTIAL

Based on DOT-1 R01 CP11, 6eb3eff8b3ff4b606c333b999b7dd83d21599b4e.

## 1. Exact target and a canonical factorial residual

Write $R(t)$ for the number of representations with $2\le k\le n/2$.
For $t>2$ the exact count is $2+2R(t)-c(t)$, where $c(t)$ is 1 if
$t$ is central and 0 otherwise. Central terms increase strictly, width
one accounts for the two outer terms, and $N(2)=1$. At fixed $k$ the
row number is unique by strict increase. Thus the target is bounded $R$.

Here is an exact simultaneous formulation, with no restriction on the
size of a grid. For each width $k$ and each prime $p\le k$ or $p\mid t$
choose a slot $a_p\in[0,k-1]$. Define integers $d_j$ by prescribing
for these primes
\[
 v_p(d_j)=
 \begin{cases}
 v_p(j-a_p)& j\ne a_p,\\
 v_p(k!/(a_p!(k-1-a_p)!))& j=a_p.
 \end{cases}
\]
All other exponents are zero. Put $B_j=d_j\prod_{p\mid t:a_p=j}p^{v_p(t)}$.
The admissibility test is
\[
 B_0\ge2k,\qquad B_j-B_{j+1}=1\quad(0\le j<k-1).
\]
There exists a choice passing this test iff the width occurs.

Indeed, in an actual row choose $a_p$ where $v_p(n-j)$ is largest.
For $j\ne a_p$ one has $v_p(n-j)=v_p(j-a_p)$: in case of equal
valuations the difference has at least that valuation and could have
more. To cover ties, note that a multiple of the next power lies in
the interval if the distance is at least that power, contradicting
maximality. Thus equality holds also for ties. Summing these other
valuations gives $v_p(a_p!(k-1-a_p)!)$. The exact factorial identity
now gives $B_j=n-j$ in every slot. Conversely, for *any* choices
$\prod_j d_j=k!$ prime by prime, so the test gives
$\binom{B_0}{k}=t$. Apply independently to each distinct width using
the same $t$. This test accounts also for the primes absent from $t$
but present in the factorial.

The needed conclusion is an absolute bound on the number of widths
that can pass simultaneously. The test itself gives no such bound.


## 2. A route via the moving common-divisor theorem

Literature update, 28 December 2026. There are already two public
formal proof projects, [Singmaster Lean](https://github.com/famininoo/singmaster-lean/tree/d645e6b0d695ce6121d4e5594a84c00d60c6ecdd)
and [R. Banthia](https://github.com/anotb/pascal-multiplicity/tree/39b1fd97d862cc82f58e7c2568b42fbdd6efb40c).
The following direct reduction uses the common-divisor theorem of
[Banthia, Equal products, Thm. 1.2](https://github.com/anotb/equal-products/blob/v1.0.0/paper/equal-products.pdf)
and the published MRSTT interior theorem. It avoids assuming an abc
inequality. We are auditing the input separately. No novelty claim.

Suppose two folded positions $(n,K),(m,k)$ have $k<K$, so $m>n$.
Set $x=n-K,\ y=m-k,\ L=\log t$. Consider a sequence with $k\to\infty$
and $K\log(2K)=o(L)$. Then $K\log x\sim k\log y\sim L$ since
$x\ge n/2,\ y\ge m/2$ and $t^{1/K}\le n\le Kt^{1/K}$ and likewise
for $m$. In particular $n$ dominates every fixed power of $K$.
We have $m>n+K$ eventually, since otherwise
\[
 1\le\binom{n+K}{K-1}/\binom nK
 \le {K\over n-K+1}\left({n+K\over n-K+1}\right)^{K-1}=o(1).
\]

Fix positive coprime integers $A,B$ and write $D=Ax-By$.
Assign each whole prime power in $t$ to a pair of divisible terms
$x+i,y+j$ with $1\le i\le K$, $1\le j\le k$ by section 1.
For the pairs with $D+Ai-Bj\ne0$, group by the *integer value*
$Ai-Bj$. All assigned powers in each such group have product dividing
$D+Ai-Bj$. There are at most $(A+B)K+1$ groups. For the zero pairs,
$A(x+i)=B(y+j)$ requires $A>B$ by disjointness and thus $A\ge2$.
All their $j$ lie in a single residue class modulo $A$, and each
determines a unique $i$. They use at most $K/2+1$ distinct $i$, and
all powers assigned at any one $i$ have product at most $n$. Therefore
\[
 L\le (K/2+1)\log n+((A+B)K+1)\log(|D|+(A+B)K).
\]
Since $K\log n\sim L$, this gives $\log|D|\gg_{A,B}L/K$
eventually, including when some affine differences vanish. It holds
for non-coprime coefficients by scaling. Same signs and axes are immediate.

Thus the hypotheses of Theorem 1.2 with scale $L$ hold for every
subsequence, even when the widths are far apart. But the gcd of the
two products is precisely $k!t$ and hence cannot have logarithm $o(L)$.
This would rule out the sequence. The proof uses all atoms, with no
full-grid hypothesis.


## 3. Uniform count from the exterior exclusion

Use MRSTT, Theorem 1.3, Q. J. Math. 73 (2022), 1137–1177,
[doi:10.1093/qmath/haac006](https://doi.org/10.1093/qmath/haac006)
with $\varepsilon=1/30$. Its interior is
$\exp((\log n)^{7/10})\le K\le n/2$. Fix its threshold $T\ge 2$.
There are at most two such folded positions for each $t\ge T$.

There is an absolute $J\ge2$ for which at most one exterior position
of width at least $J$ occurs at any one level. Indeed otherwise take
two exterior positions of widths $K>k\ge j$ at some $t_j$ for each
integer $j\ge2$. For the wider one $(n,K)$, use
$\binom nK=\prod_{i=0}^{K-1}(n-i)/(K-i)\ge(n/K)^K$.
Writing $L=\log t_j$, eventually
\[
 0\le \frac{K\log(2K)}{L}\le
 \frac{\log(2K)}{(\log K)^{10/7}-\log K}\longrightarrow0.
\]
This is exactly the sequence excluded by section 2. In particular
$J$ is chosen before $t$ and need not be computed.

For $t\ge T$ there are $\le J-1$ smaller widths, at most one large
exterior position, and at most two interior positions. For $1<t<T$
every folded row has $n\le t$ by monotonicity from column one. Hence
$C=2\max(T,J+2)$ works by reflection, including the central axis.

### Exact interface to the external common-divisor theorem

In [FinalPair.lean](https://github.com/anotb/pascal-multiplicity/blob/39b1fd97d862cc82f58e7c2568b42fbdd6efb40c/Runs/FinalPair.lean)
the assertion is for sequences of positive starts, lengths tending to
infinity and real scale $M$. The two length-times-log-start quantities
are between $M/U$ and $UM$ eventually for one $U\ge1$. The maximum
length times its logarithm is $o(M)$. For every fixed $A,B>0$ integral,
$\max(K,k)\log(\max(1,|Ax-By|))\ge c_{A,B}M$ eventually. Its conclusion
bounds the log gcd by $\epsilon M$ eventually for each $\epsilon>0$.
Here $U=2$, $M=L$, and $\epsilon=1/2$ suffice. No single starting
index for all $A,B$ is requested. The theorem is
[Consecutive.Final.pair_estimate](https://github.com/anotb/pascal-multiplicity/blob/39b1fd97d862cc82f58e7c2568b42fbdd6efb40c/Runs/TransportEstimate.lean).
The offset grouping is related to Banthia's Runs/FinalDirection.lean
and Singmaster Lean's uniform/Singmaster/Separation.lean. These
sources are credited for the underlying techniques.

