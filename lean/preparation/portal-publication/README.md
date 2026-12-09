# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Diagonal-ratio conjecture for Delannoy numbers with self-power borders

## Original statement

    Prove that the array defined below satisfies
    $$\lim_{n\to\infty}\left(\frac{f_{n+1,n+1}}{f_{n,n}}-e\left(n+\tfrac12\right)\right)=0.$$
    Here $e=\exp(1)$, the ratio is taken in $\mathbb{R}$, and $n$ tends to infinity through the nonnegative integers.

## Source or original work

    José María Grau, Antonio M. Oller-Marcén and Juan Luis Varona state this conjecture in §6 of A class of weighted Delannoy numbers, arXiv:2501.09726v2, p. 18, with OEIS A346385 identifying the diagonal sequence.

## Definitions and assumptions

    Let $(f_{m,n})_{m,n\ge 0}$ be the array specified by $f_{n,0}=f_{0,n}=n^n$ for every $n\ge 0$, with $0^0=1$. All three recurrence weights are $1$, so for every $m,n\ge 0$,
    $$f_{m+1,n+1}=f_{m,n+1}+f_{m+1,n}+f_{m,n}.$$
