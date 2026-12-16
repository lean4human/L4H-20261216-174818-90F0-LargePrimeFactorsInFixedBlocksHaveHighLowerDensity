# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős Problem 1201 on the lower density of large prime factors in consecutive integers

## Original statement

    Given positive reals $\varepsilon$ and $\eta$, does there exist a fixed positive integer $k$ such that the positive integers $n$ for which at least one of $n+1,\ldots,n+k$ has a prime divisor strictly greater than $n^{1-\varepsilon}$ have lower natural density strictly greater than $1-\eta$?
    
    Equivalently, is there such a $k$ for which
    $$
    \liminf_{N\to\infty}\frac{\#\{1\le n\le N:\exists i,p,\ 1\le i\le k,\ p\text{ is prime},\ p\mid(n+i),\ p>n^{1-\varepsilon}\}}{N}>1-\eta?
    $$

## Source or original work

    Paul Erdős, A survey of problems in combinatorial number theory, Annals of Discrete Mathematics 6 (1980), pages 89–115. Section 6, Some problems on sieve methods, item 2, printed page 107.

## Definitions and assumptions

    The starting point $n$, offset $i$, prime divisor $p$, and counting bound $N$ are positive integers. The parameters are $\varepsilon,\eta\in\mathbb{R}$ with $\varepsilon>0$ and $\eta>0$. The length $k$ may depend on $\varepsilon$ and $\eta$ and is held fixed as $N$ tends to infinity.
