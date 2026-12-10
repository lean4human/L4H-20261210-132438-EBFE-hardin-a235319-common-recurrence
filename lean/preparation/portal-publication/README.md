# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s common order-18 recurrence conjecture for OEIS A235319

## Original statement

    For positive integers $n,k$, let $T(n,k)$ count the indexed $(n+1)\times(k+1)$ arrays with entries in $\{0,1,2,3,4,5,6\}$ such that every contiguous $2\times2$ block $\begin{smallmatrix}a&b\\c&d\end{smallmatrix}$ satisfies $|(a+d)-(b+c)|=7$.
    
    The signed lag coefficients are
    
    $$
    \begin{aligned}
    (c_1,\ldots,c_{18})={}&(4,47,-200,-901,4204,8957,\\
    &-48440,-47194,334096,101948,-1410080,170136,\\
    &3549696,-1446912,-4861440,2954880,2764800,-2073600).
    \end{aligned}
    $$
    
    Prove that for every pair of positive integers $n,k$, both identities hold.
    
    $$
    \begin{aligned}
    T(n+18,k)&=\sum_{j=1}^{18} c_j T(n+18-j,k),\\
    T(n,k+18)&=\sum_{j=1}^{18} c_j T(n,k+18-j).
    \end{aligned}
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A235319 (entry dated January 5, 2014), revision #9, FORMULA. The signed order-18 coefficients come from A235317 (column 6 of A235319), revision #7, FORMULA.

## Definitions and assumptions

    Each indexed array is counted individually. Both indices start at $1$. The signed identities are evaluated over the integers, with the first full recurrence window using indices $1$ through $19$ in each direction. The fixed index may be $1$.
