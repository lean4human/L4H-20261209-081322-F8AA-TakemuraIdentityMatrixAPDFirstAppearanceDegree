# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Takemura’s Conjecture 1 on the first appearance degree of the identity matrix

## Original statement

    For each integer $n\ge 2$, let $I_n$ be the identity matrix of order $n$ and $S_n$ the symmetric group on $\{1,\ldots,n\}$. For $\sigma\in S_n$, put $\operatorname{fix}(\sigma)=\operatorname{tr}(I_nP_\sigma)=\#\{i:\sigma(i)=i\}$, where $P_\sigma$ is the permutation matrix of $\sigma$. For an integer $m\ge 1$ define $\operatorname{APD}_m(I_n)=\sum_{\sigma\in S_n}\operatorname{sgn}(\sigma)\operatorname{fix}(\sigma)^m$. Prove that the least such $m$ for which $\operatorname{APD}_m(I_n)\ne 0$ is $n-1$.

## Source or original work

    Kenichi Takemura, Alternating Power Difference and Matrix Symmetry: Closed-Form Formulas for the First Appearance Degree m₁, arXiv:2512.18169v1 (2025), §5.4, Conjecture 1, p. 4. The paper reports numerical verification through n = 10.

## Definitions and assumptions

    The sum is over all permutations in $S_n$, with sign $+1$ for even permutations and $-1$ for odd ones. The sum is taken in $\mathbb Z$ and the first appearance degree is measured over positive integer powers. The paper assigns degree $\infty$ if all these powers have zero alternating power difference. The Lean goal asserts a least element of the set of positive exponents giving nonzero sums and uses $\operatorname{Fin}(n)$ to index the $n$ points.
