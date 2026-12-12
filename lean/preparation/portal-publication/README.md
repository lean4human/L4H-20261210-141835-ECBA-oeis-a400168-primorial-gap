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

## Source attribution

Authors: Antti Karttunen

Location: OEIS A400168, revision 8 (23 September 2026), COMMENTS: “Question: Are there terms greater than 1?” NAME, OFFSET and PROG give the definitions and positive-index domain.

Antti Karttunen posed the existence question in OEIS A400168. The Trureturing team registered the question in issue number 11883 on 1 October 2026 and answered it affirmatively. Its fixed formal proof uses the index two raised to the forty-ninth power. The arithmetic derivative has primorial representation length fifteen, and the maximum representation length among the prime-power divisor quotients is thirteen.

Previous manuscript commit: `fe6f780f6f9ba3dff74711b052fe0776cde1beb8`

## 中文题面

令 $p_j$ 为第 $j$ 个素数（$j\ge 1$），取 $P_0=1$，并对 $k\ge 1$ 定义 $P_k=\prod_{j=1}^{k}p_j$。非负整数 $m$ 的素数累乘进位制表示长度定义为
$$
L(m)=\min\{k\in\mathbb{N}_0:m<P_k\}.
$$
于是 $L(0)=0$，且当 $m>0$ 时，$L(m)$ 为满足 $P_{k-1}\le m$ 的最大正整数 $k$。

对于正整数 $n$，记 $v_p(n)$ 为素数 $p$ 在 $n$ 的素因数分解中的指数。其算术导数为
$$
D(n)=\sum_{p\mid n,\ p\text{ 为素数}} v_p(n)\frac{n}{p}.
$$
空和取零，故 $D(1)=0$，另规定 $D(0)=0$。定义 $M(1)=0$，且对 $n\ge 2$ 令
$$
M(n)=\max_{p^e\mid n,\ p\text{ 为素数},\ e\ge 1}L\left(\frac{n}{p^e}\right).
$$
OEIS A400168 定义为数列 $a(n)=L(D(n))-M(n)$（$n\ge 1$）。该数列是否存在大于 $1$ 的项？等价地，是否存在正整数 $n$ 满足
$$
L(D(n))>M(n)+1?
$$
