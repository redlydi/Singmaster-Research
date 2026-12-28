# Obstructions and rejected implications

## CP01 • quantifiers

CP08 full support and CP10 small discrepancy apply nontrivially only
when log t dominates powers of the product D of the selected widths.
Even a proof that a large full, nearly balanced grid cannot have
consecutive slices would still need an argument forcing such a grid
or covering sparse grids. For example the numerical scale k ~ sqrt(log t)
makes the CP10 error larger than log t already for one width.
This scale example is not a family of actual collisions.
CP09 only covers each fixed positive ratio k/omega(t) from below.
In contrast, a uniform cap for the exact feasibility test of section 1
at arbitrary widths and arbitrary occupancy would suffice, by equivalence.

## CP02 • literature correction

The research-open labels in Formal Conjectures and the Erdős 849 metadata
are not current proof audits. The square-root estimate already appears in
https://github.com/razeghi71/SingmasterBounds (Singmaster/Main.lean).
A separate proposed reduction at AEjonanonymous/Singmasters-Conjecture
defines a proposition bounding both coordinates on a relaxed domain.
That proposition fails for (n,2) and t=n(n-1)/2 as n grows. It is not
used. The two December proof sources in the current proof concern
cardinality itself and require separate checks.

## CP03 • quantifier audit

The denominator in the exterior estimate is used only along K tending
to infinity. A uniform direction constant over all slopes would not
follow from our argument. The external theorem only asks for one
constant per fixed slope. Fixed small widths are counted, so no
fixed-width Diophantine finiteness theorem is needed. The symmetry
factor of two is an upper bound even at the center.

## CP04 • sharpness and balance

The assertion log gcd = o(weight) without any direction assumptions
is false even at very large heights. Doubling a whole block gives
the 1/2 example of section 4. In section 5 the split at V = W/8
ensures the correct ordered pair is used and its earlier weight is
at most eight times its later weight. No lower bound on s/d occurs.

## CP05 • formal statement safeguards

The final Lean statement includes both Set.Finite and an ncard bound
on exactly the set in the question. A cardinality statement alone
could be vacuous under Lean's infinite-set convention. A completed
upstream audit is not by itself a check of this separate proof.

