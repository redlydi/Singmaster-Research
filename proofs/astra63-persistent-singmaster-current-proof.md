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

