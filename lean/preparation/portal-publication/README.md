# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kurkov’s double-array conjecture for indecomposable permutations

## Original statement

    Let $a(n)$ count the indecomposable permutations of $\{1,\ldots,n\}$. Let $U$ and $V$ be the arrays defined below. Prove Kurkov’s conjecture that $a(0)=a(1)=1$ and that for every $n\ge 2$,
    
    $$a(n)=U(n-2,0)=V(n-2,0).$$

## Source or original work

    Mikhail Kurkov, conjecture in the OEIS entry A003319. FORMULA, conjecture dated April 26, 2024.

## Definitions and assumptions

    A permutation is indecomposable if it sends no initial segment $\{1,\ldots,k\}$ with $0<k<n$ to itself as a set. For all nonnegative integers $m,k$, the entries of OEIS arrays A370380 and A370381 are given by the recurrences for $U$ and $V$, respectively.
    
    $$\begin{aligned}
    U(0,k)&=V(0,k)=1,\\
    U(m+1,k)&=(k+2)U(m,k+1)+\sum_{j=0}^{k}U(m,j),\\
    V(m+1,k)&=\sum_{j=0}^{k+1}\binom{k+2}{j+1}V(m,j).
    \end{aligned}$$
