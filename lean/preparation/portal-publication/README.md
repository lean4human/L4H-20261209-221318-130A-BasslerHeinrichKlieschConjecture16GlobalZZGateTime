# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Baßler–Heinrich–Kliesch Conjecture 16 on the global ZZ gate-time bound

## Original statement

    Let $n\ge 2$ and let $M$ be any real symmetric $n\times n$ matrix with zero diagonal. Set
    $$
    S_n=\{m\in\{-1,+1\}^n:m_n=+1\},\qquad d(M)=\max_{1\le i<j\le n}|M_{ij}|.
    $$
    Does every such $M$ admit a schedule of nonnegative durations $(\lambda_m)_{m\in S_n}$ satisfying
    $$
    \begin{aligned}
    M_{ij} &= \sum_{m\in S_n}\lambda_m m_i m_j &&(1\le i<j\le n),\\
    \sum_{m\in S_n}\lambda_m &\le d(M)\begin{cases}
    n, & n\text{ odd},\\
    n-1, & n\text{ even}.
    \end{cases}
    \end{aligned}
    $$
    The total duration is the objective of the gate-synthesis linear program (12), so this is the conjectured upper bound on the optimal total gate time. Theorem 21 of the paper gives equality at the optimum when every upper-triangular coupling is $M_{ij}=-c$ for a constant $c>0$.

## Source or original work

    P. Baßler, M. Heinrich and M. Kliesch. “Time-optimal multi-qubit gates: Complexity, efficient heuristic and gate-time bounds.” Quantum 8, 1279 (2024). DOI 10.22331/q-2024-03-13-1279. arXiv:2307.11160v2. §7, printed and PDF p. 14, Conjecture 16, Eq. (44). Also stated in §3, p. 5, Eq. (15).

## Definitions and assumptions

    In the hardware model, $A$ is the target coupling matrix of the global ZZ gate and $J$ is the fixed physical coupling matrix. Both are real symmetric with zero diagonal and satisfy $\operatorname{nz}(A)\subseteq\operatorname{nz}(J)$, where $\operatorname{nz}$ records the strictly upper triangular nonzero positions. The effective coupling $M=A\oslash J$ has $M_{ij}=A_{ij}/J_{ij}$ for $i\ne j$ and $J_{ij}\ne 0$, and zero otherwise. Linear program (12) is stated in terms of $M$.
