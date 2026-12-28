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


## 4. A direction-free consequence for ordered intervals

This also gives a way to use the arithmetic in section 2 after
cancelling overlapping numerators. Write $P(x,k)=\prod_{i=1}^k(x+i)$,
$W(x,k)=k\log(x+k)$, $H=\max(k,l)$ and $S=H\log H$.

**Lemma.** Fix $U>0$ and $\eta>0$. There is $N=N(U,\eta)\ge 2$
such that for $k,l\ge N$, $0\le x,\ x+k\le y$, $W(x,k)\le U W(y,l)$
and $NS\le W(y,l)$, one has
\[
  \log\gcd(P(x,k),P(y,l))\le(1/2+\eta) W(y,l).
\]
The term on the right uses the *later* interval. The fraction $1/2$
is sharp in general for $U=1$: take $x=2^{k^2}, y=2x,l=2k$.
Every $2(x+i)$ occurs in the later interval, so the earlier product
divides the later and the log ratio tends to $1/2$.

**Proof.** Otherwise take violations with $N\to\infty$.
Put $M=W(y,l)$, $G=\gcd(P(x,k),P(y,l))$. Then
$M/2<\log G\le W(x,k)\le UM$ and $S=o(M)$.
The elementary inequalities (for $1\le h\le H$, $H\ge2$)
\[
 W(z,h)-2S\le h\log(\max(1,z))\le\log P(z,h)\le W(z,h)
\]
follow from $z+h\le 2H\max(1,z)$. Thus both starts are positive
eventually, and both length-times-log-start quantities are comparable
to $M$. Let $g=\gcd(\binom{x+k}k,\binom{y+l}l)$. Then $G\mid k!l!g$
by taking the minimum of the two prime valuations, so $\log g\ge
\log G-2S$. For fixed coprime $A,B>0$, set $D=Ax-By$. Apply
section 2's grouping to the full prime powers of $g$, which localize
in both intervals since they divide both binomial coefficients.
The zero differences use at most $(l+1)/2$ later slots. Consequently
\[
 (\tfrac12+\eta)M-2S < \log g
 \le \frac{l+1}{2l}M+((A+B)H+1)\log(|D|+(A+B)H).
\]
For large indices the last term exceeds $\eta M/2$. Since
$\log((A+B)H)=o(M/H)$, this forces $\log|D|\gg_{A,B,\eta} M/H$;
scaling yields the same for any fixed positive integral $A,B$.
Theorem 1.2 now gives $\log G=o(M)$, impossible.

This argument uses the moving common-divisor estimate only. In
particular, no claim about the radical of an individual product is
needed. The counting of exceptional positions and the product over
nonzero offsets are as in Banthia's Runs/FinalDirection.lean.


## 5. The three-block argument without the high-weight radical estimate

Use the lemma with $U=8,\eta=1/4$. Suppose $s,d\ge N$, $H=s+d$,
$a+s\le b,\ b+H\le c$ and
\[
 P(b,H)=P(a,s)P(c,d).
\]
Write $W=W(b,H)$, $V=W(c,d)$, $S=H\log H$.
We claim $W< B S$ with $B=8N+128$. If $W\ge BS$ and $8V\ge W$,
the lemma for the middle and last blocks applies, giving
$\log P(c,d)\le 3V/4$ since the latter product divides the former.
But $\log P(c,d)\ge V-2S>3V/4$. If $8V<W$, use the first and
middle blocks instead. Here $W(a,s)\le W$ by order, so
$\log P(a,s)\le3W/4$ while $\log P(a,s)\ge W-2S-V>3W/4$.
This proves $b+H<H^B$.

Now use [Banthia, Equal products, Lemma 9.1](https://github.com/anotb/equal-products/blob/v1.0.0/paper/equal-products.pdf),
in the weaker form [Power.polynomial_weight](https://github.com/anotb/pascal-multiplicity/blob/39b1fd97d862cc82f58e7c2568b42fbdd6efb40c/Runs/PowerLow.lean).
For three disjoint positive intervals with longest length $H$ large
enough in terms of $B+1$, if all endpoints are at most $H^{B+1}$
then some prime occurs exactly once in the combined product.
Here the product is $P(b,H)^2$, hence $c+d>H^{B+1}$.
Take $J\ge N$ at least this last length threshold.

For clarity, the following cancellation and count are due to
[R. Banthia, Repeated entries, §§2–4](https://github.com/anotb/pascal-multiplicity/blob/39b1fd97d862cc82f58e7c2568b42fbdd6efb40c/paper/pascal.pdf).
Take folded positions $(n,K),(m,k)$ at one level, with $m-n,K-k,k\ge J$.
Put $s=K-k,\ d=\min(k,m-n),\ a=k,\ b=n-K,\ c=m-d$.
Then $b+H=\min(n,m-k)$ and $c=\max(n,m-k)$, so the blocks are disjoint.
The factorial equality $n!(m-k)!=(K!/k!)(n-K)!m!$ is exactly the
displayed three-block identity after cancelling $b!c!$.
Thus $b+H<H^B$ and $m>H^{B+1}>H(b+H)$. If $m-n\le k$ then
$b+H=m-k\ge m/2$, a contradiction. Hence $H=K$, so $n<K^B$
and $m>k^B$. Among positions with width at least $J$ on either one
side of the cut (strictly below, or on and above), $J+1$ positions
would give a pair with both gaps at least $J$ by strict reverse order.
Thus there are at most $2J+(J-1)$ folded positions and $6J-2$
ordered ones. This route replaces MRSTT Theorem 1.3 by a different
analytic input, sharing the moving-gcd estimate with sections 2–3.

