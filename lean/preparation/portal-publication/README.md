# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Karttunen’s OEIS A400168 question on the primorial length gap

## Original statement

    Let $p_j$ denote the $j$th prime for $j\ge 1$, and set $P_0=1$ and $P_k=\prod_{j=1}^{k}p_j$ for $k\ge 1$. The length of the primorial base representation of a nonnegative integer $m$ is
    $$
    L(m)=\min\{k\in\mathbb{N}_0:m<P_k\}.
    $$
    Thus $L(0)=0$, and for $m>0$ it is the largest $k\ge 1$ with $P_{k-1}\le m$.
    
    For a positive integer $n$, let $v_p(n)$ be the exponent of the prime $p$ in $n$. Its arithmetic derivative is
    $$
    D(n)=\sum_{p\mid n,\ p\text{ prime}} v_p(n)\frac{n}{p}.
    $$
    The empty sum is zero, so $D(1)=0$. Also set $D(0)=0$. Define $M(1)=0$, and for $n\ge 2$ let
    $$
    M(n)=\max_{p^e\mid n,\ p\text{ prime},\ e\ge 1}L\left(\frac{n}{p^e}\right).
    $$
    OEIS A400168 is the sequence $a(n)=L(D(n))-M(n)$ for $n\ge 1$. Does it have a term greater than $1$? Equivalently, is there a positive integer $n$ satisfying
    $$
    L(D(n))>M(n)+1?
    $$

## Source or original work

    Antti Karttunen, The On-Line Encyclopedia of Integer Sequences, A400168 (23 September 2026), revision 8, COMMENTS.

## Definitions and assumptions

    The index satisfies $n\ge 1$. Only prime-power divisors $p^e$ with prime $p$ and integer exponent $e\ge 1$ occur in the maximum. The empty maximum at $n=1$ equals zero.
