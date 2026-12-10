# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Rather’s question on unimodality of zero-divisor graph independence polynomials

## Original statement

    Is the independence polynomial $I(\Gamma(R),t)$ unimodal for every zero-divisor graph $\Gamma(R)$ under the assumptions below? Equivalently, writing $d=\alpha(\Gamma(R))$, does there always exist an integer $m$ with $0\le m\le d$ for which the coefficient sequence $s_0,\ldots,s_m$ is weakly increasing and $s_m,\ldots,s_d$ is weakly decreasing?

## Source or original work

    Bilal Ahmad Rather, Combinatorial and analytic aspects of independence polynomials of zero divisor graphs, arXiv:2606.04789v1 (3 June 2026). End of §3, p. 18 (printed and PDF), the unnumbered question immediately after Conjecture 1 and before §4. “How about unimodality of the independence polynomial of any zero divisor graph?”

## Definitions and assumptions

    Let $R$ be a commutative ring with identity $1_R\ne 0_R$. The vertices of $\Gamma(R)$ are the nonzero elements $x\in R$ for which there exists a nonzero $y\in R$ with $xy=0$. Two distinct vertices are adjacent exactly when their product is zero. Assume $\Gamma(R)$ has finitely many vertices, allowing the empty graph. Let $d=\alpha(\Gamma(R))$ be the maximum size of an independent vertex set. For each $k$, let $s_k$ count the independent vertex sets of size $k$, including the empty set for $k=0$. Then $I(\Gamma(R),t)=\sum_{k=0}^{d}s_k t^k$.
