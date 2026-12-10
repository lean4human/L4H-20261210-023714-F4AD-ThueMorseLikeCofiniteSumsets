# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cofinite same-colour sumsets of Thue–Morse-like sequences

## Original statement

    For each natural number $k\ge 2$, use the alphabet $\{0,\ldots,k-1,0',\ldots,(k-1)'\}$. Let $\xi_k$ map $0$ to $01$ and $0'$ to $0'1'$. For $1\le j<k-1$, it maps $j$ to $j+1$ and $j'$ to $(j+1)'$. It maps $k-1$ to $0'$ and $(k-1)'$ to $0$. Let $\pi_k$ send $0$ and the primed nonzero letters to $0$, and the other letters to $1$.
    
    Let $x_k=\pi_k(\xi_k^\omega(0))$ with indices starting at zero. For $c\in\{0,1\}$, let $J_c=\{i\in\mathbb N:x_k(i)=c\}$. For every $k\ge 2$, are both $J_0+J_0$ and $J_1+J_1$ cofinite in $\mathbb N$? Equivalently, does each $k\ge 2$ admit an $N\in\mathbb N$ such that for every $n\ge N$ and each $c\in\{0,1\}$, there are $a,b\in\mathbb N$ with $a+b=n$ and $x_k(a)=x_k(b)=c$?

## Source or original work

    Lubomíra Dvořáková, Savinien Kreczman, and Edita Pelantová, On two conjectures of Shallit about Thue-Morse-like sequences, arXiv:2506.04407v1 (4 June 2025). §7, final bullet, p. 20, beginning “Let us fix k ∈ N”. The underlying word is defined in §1, equations (1.1) and (1.2), p. 2. The paper says “every n ∈ N”. This entry follows the cofinite formulation in the TrureTuring problem archive. At $n=1$, the only summands are $0$ and $1$ in either order, and these positions have different colours.

## Definitions and assumptions

    The delay $k$ is a natural number with $k\ge 2$. Indices are zero-based and the two summands may coincide. The threshold may depend on $k$ and is shared by the two colours.
