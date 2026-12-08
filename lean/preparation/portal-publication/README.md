# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Koutschan–Krattenthaler–Schlosser Conjecture 23, equation (10.11) on shifted determinants

## Original statement

    For $x\in\mathbb{Q}$ and $p\in\mathbb{Z}$, use the generalized binomial coefficient in (1.2), with the empty product equal to $1$.
    
    $$
    \binom{x}{p}=
    \begin{cases}
    x(x-1)\cdots(x-p+1)/p!, & p\ge 0,\\
    0, & p<0.
    \end{cases}
    $$
    
    For integers $\alpha,\beta,\gamma,\delta$ and a positive integer $m$, define the rational determinant
    
    $$
    G_{\alpha,\beta,\gamma,\delta}(m)=
    \det_{0\le i,j\le m-1}\left(
    2^{i+\beta}\binom{i+4j+\gamma}{4j+\alpha}
    +\binom{-i+4j+\delta}{4j+\alpha}
    \right).
    $$
    
    Prove that for every integer $n\ge 3$ the following identity holds.
    
    $$
    G_{1,1,0,-2}(n)
    =-\frac{1}{49}G_{2,3,0,-6}(n)
    =-\frac{2}{7}G_{6,4,5,-3}(n-1)
    =-\frac{4}{5577}G_{7,6,5,-7}(n-1).
    $$

## Source or original work

    Christoph Koutschan, Christian Krattenthaler and Michael J. Schlosser, Determinant evaluations inspired by Di Francesco’s determinant for twenty-vertex configurations, arXiv:2401.08481v1 (16 January 2024), DOI 10.1016/j.jsc.2024.102352. §10, Conjecture 23, equation (10.11), printed and PDF p. 33. §10, definition of the shifted determinant, printed and PDF p. 32. §1, generalized binomial convention (1.2), printed and PDF p. 1.

## Definitions and assumptions

    The size $n$ is an arbitrary integer with $n\ge 3$. The first two determinants have size $n$, and the last two have size $n-1$. Each determinant counts rows and columns from $0$ to one less than its size. All entries and scalar factors are rational.
