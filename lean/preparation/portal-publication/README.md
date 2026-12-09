# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Jakóbczyk’s conjecture on two-qubit trace-norm geometric discord and maximal mutual correlation

## Original statement

    Prove that every two-qubit density matrix $\rho$ satisfies $D_1(\rho)\le C_M(\rho)$.

## Source or original work

    Lech Jakóbczyk, Maximal mutual correlation: an algebraic measure of correlations in bipartite quantum systems, arXiv:1607.06585v1 (22 July 2016). § I, p. 1, final paragraph of the introduction.

## Definitions and assumptions

    Let $\rho$ be any positive semidefinite operator of trace $1$ on $\mathbb C^2_A\otimes\mathbb C^2_B$. For each orthonormal basis $(u_0,u_1)$ of the first qubit $A$, set $P_k=u_ku_k^\dagger$ for $k=0,1$. The projective measurement with its outcome discarded is
    $$
    \mathcal P_A(\rho)=\sum_{k=0}^1 (P_k\otimes I_2)\rho(P_k\otimes I_2).
    $$
    
    The one-sided trace-norm geometric discord is $D_1(\rho)=\min_{\mathcal P_A}\|\rho-\mathcal P_A(\rho)\|_1$, where the minimum runs over all such bases and $\|M\|_1=\operatorname{tr}\sqrt{M^\dagger M}$.
    
    Write $\omega_\rho(X)=\operatorname{tr}(\rho X)$. The maximal mutual correlation is
    $$
    C_M(\rho)=
    \sup_{\|a\|_{\mathrm{op}}=\|b\|_{\mathrm{op}}=1}
    \bigl|\omega_\rho(a\otimes b)-\omega_\rho(a\otimes I_2)\omega_\rho(I_2\otimes b)\bigr|.
    $$
    Here $a$ and $b$ range over complex $2\times 2$ matrices acting on $A$ and $B$, respectively, and $\|\cdot\|_{\mathrm{op}}$ is the operator norm.
