# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the first index of the largest gap between consecutive residues coprime to a primorial grow faster than every polynomial?

## Original statement

    For every natural number $d$, does there exist a natural number $K\ge 3$ such that every natural number $k\ge K$ satisfies
    $$r_k>k^d\,?$$
    Equivalently, for any fixed real $C>0$ and natural number $d$, does $r_k>Ck^d$ hold for all sufficiently large $k$? The bound with degree $d+1$ implies this version once $k\ge C$. The converse uses $C=1$.

## Source or original work

    Paul Erdős, Some Problems on Number Theory, Congressus Numerantium 54 (1986), pp. 225–244. Printed p. 232, immediately after equation (18).

## Definitions and assumptions

    For a natural number $k\ge 3$, let $p_i$ be the $i$th prime and set $P_k=\prod_{i=1}^{k}p_i$. List all integers coprime to $P_k$ in the interval $[1,P_k-1]$ in increasing order as $a_1<\cdots<a_{m_k}$. Since $P_k\ge 30$ and both $1$ and $P_k-1$ are coprime to $P_k$, the residue list has at least two entries and its internal gap list is nonempty.
    
    Use the internal gaps $a_{i+1}-a_i$ for $1\le i<m_k$. Let
    $$M_k=\max_{1\le i<m_k}(a_{i+1}-a_i),\qquad r_k=\min\{i:1\le i<m_k,\ a_{i+1}-a_i=M_k\}.$$
    Thus the gap from $a_1$ to $a_2$ has index $1$.
