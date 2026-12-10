# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    La Piana’s quantum Birkhoff–von Neumann conjecture for the five-cycle

## Original statement

    Let $C_5$ be the cycle on $\mathbb{Z}/5\mathbb{Z}$. For each positive integer $s$, let $\mathcal{M}^{(C_5)}_s$ consist of arrays $X=(X_{ij})_{i,j\in\mathbb{Z}/5\mathbb{Z}}$ with positive semidefinite complex $s\times s$ blocks. Require that every row and column sums to $I_s$ and that
    $$
    X_{i,j-1}+X_{i,j+1}=X_{i-1,j}+X_{i+1,j}
    \qquad\text{for all }i,j.
    $$
    Let $\mathcal{P}^{(C_5)}_s$ be the subset in which every block is an orthogonal projection, so $X_{ij}^2=X_{ij}=X_{ij}^*$.
    
    For the family $\mathcal{P}^{(C_5)}=(\mathcal{P}^{(C_5)}_s)_{s\ge 1}$, let $\operatorname{mconv}(\mathcal{P}^{(C_5)})$ be the smallest graded family containing it and closed under the following combinations. If each member of a finite family $X^{(\ell)}$ belongs to level $s_\ell$ of this family and the matrices $V_\ell\in\mathbb{C}^{s_\ell\times t}$ satisfy $\sum_\ell V_\ell^*V_\ell=I_t$, then the resulting array with blocks $\sum_\ell V_\ell^* X_{ij}^{(\ell)} V_\ell$ belongs to level $t$ of the same family.
    
    Prove that $\operatorname{mconv}(\mathcal{P}^{(C_5)})_s\subseteq\mathcal{M}^{(C_5)}_s$ for every $s\ge 1$, and that for some $s\ge 1$ there is an $X\in\mathcal{M}^{(C_5)}_s$ outside $\operatorname{mconv}(\mathcal{P}^{(C_5)})_s$.

## Source or original work

    Francesca La Piana, Graph Quantum Magic Squares and Free Spectrahedra, arXiv:2512.08797v3 (3 March 2026), DOI 10.48550/arXiv.2512.08797. §4.1 (p. 20), the unnumbered strict-containment conjecture for the named candidate C₅, and Question 1.3 (p. 3). Definitions 2.1 (p. 4), 2.3 (p. 5) and 3.1–3.2 (pp. 8–9) specify the objects and the hull.

## Definitions and assumptions

    Adjacency in $C_5$ is given by adding or subtracting $1$ modulo $5$. The graph and external size $5$ are fixed, while all finite positive internal sizes are allowed. In Lean the internal sizes also include $0$, where each family and the hull have just the unique empty-block array.
