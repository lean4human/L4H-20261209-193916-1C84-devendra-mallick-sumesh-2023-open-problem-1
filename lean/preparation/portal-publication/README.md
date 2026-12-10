# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Decomposability of 2-entanglement-breaking maps (Devendra–Mallick–Sumesh, Open Problem 1)

## Original statement

    For every pair of positive integers $d_1,d_2$, is every complex-linear 2-entanglement-breaking map $\Phi:M_{d_1}(\mathbb C)\to M_{d_2}(\mathbb C)$ decomposable?

## Source or original work

    Repana Devendra, Nirupama Mallick, and K. Sumesh. Mapping cone of k-entanglement breaking maps. Positivity 27, article 5 (2023), DOI 10.1007/s11117-022-00956-4. Author text arXiv:2105.14991v2 (2021). arXiv:2105.14991v2, §7 “Discussion”, Open Problem 1, printed and PDF p. 26.

## Definitions and assumptions

    Write $M_d(\mathbb C)$ for the algebra of all $d\times d$ complex matrices. A map $\Phi$ is 2-entanglement breaking if its left amplification $\operatorname{id}_2\otimes\Phi$ is positive and sends every positive semidefinite $X\in M_2(\mathbb C)\otimes M_{d_1}(\mathbb C)$ to a separable matrix in $M_2(\mathbb C)\otimes M_{d_2}(\mathbb C)$. A separable matrix is a finite sum $\sum_i A_i\otimes B_i$ with both factors positive semidefinite. A map $\Phi$ is completely positive if $\operatorname{id}_k\otimes\Phi$ preserves positive semidefiniteness for every integer $k\ge 1$. Decomposability means $\Phi=P+Q$ for complex-linear maps $P,Q:M_{d_1}(\mathbb C)\to M_{d_2}(\mathbb C)$ such that $P$ and $T_{d_2}\circ Q$ are completely positive, where $T_{d_2}$ is ordinary transpose in the standard basis of $\mathbb C^{d_2}$.
