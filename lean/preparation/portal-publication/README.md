# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s seven-lag recurrence conjecture for constant-stress square arrays (OEIS A235281)

## Original statement

    For each positive integer $m$, let $a(m)$ count the $(m+1)\times(m+1)$ arrays with entries in $\{0,1,2,3\}$ for which every contiguous $2\times2$ block has absolute difference $4$ between the sums along its two diagonals. Each assignment to the indexed cells counts separately.
    
    Hardin’s conjecture asserts that for every integer $m\ge 1$,
    
    $$
    a(m+7)=a(m+6)+9a(m+5)-9a(m+4)-26a(m+3)+26a(m+2)+24a(m+1)-24a(m).
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A235281 (entry credited 5 January 2014). FORMULA (%F) reads “Empirical: a(n) = a(n-1) +9*a(n-2) -9*a(n-3) -26*a(n-4) +26*a(n-5) +24*a(n-6) -24*a(n-7).”

## Definitions and assumptions

    The sequence starts at index $1$. With $m\ge 1$, the left-hand index $n=m+7$ ranges over all integers $n\ge 8$. The recurrence is an identity over the integers.
