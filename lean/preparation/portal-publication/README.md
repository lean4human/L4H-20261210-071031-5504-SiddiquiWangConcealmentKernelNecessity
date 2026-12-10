# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does concealment-equivalence determine the adjoint kernel of a quantum channel?

## Original statement

    Let $\mathcal E_i:\mathcal L(H_{\mathrm{in},i})\to\mathcal L(H_{\mathrm{out}})$ for $i=1,2$ be quantum channels with a common finite-dimensional complex output space. For each channel, fix a tomographically complete family $\mathcal T_i$ of input states.
    
    Suppose that for every pair of finite outcome sets $\Omega,\Lambda$ and every POVM pair $M=(M_a)_{a\in\Omega}$, $N=(N_b)_{b\in\Lambda}$ on $H_{\mathrm{out}}$, the pair $(M,N)$ is concealed by $\mathcal E_1$ relative to $\mathcal T_1$ if and only if it is concealed by $\mathcal E_2$ relative to $\mathcal T_2$. Must the kernels of the two Heisenberg adjoints coincide as subspaces of $\operatorname{Herm}(H_{\mathrm{out}})$?
    $$
    \ker(\mathcal E_1^\dagger)=\ker(\mathcal E_2^\dagger).
    $$

## Source or original work

    Mohd Asad Siddiqui and Zizhu Wang, “Operational Concealment of Measurement Incompatibility: Rank Loss versus Contraction,” arXiv:2607.11762v2 (17 August 2026). DOI 10.48550/arXiv.2607.11762. Printed and PDF p. 6, §III.C (“Kernel invariance and channel ordering”), the paragraph immediately after the proof of Theorem III.6. “Whether equality of adjoint kernels is also necessary for concealment-equivalence remains open.”

## Definitions and assumptions

    All Hilbert spaces are finite-dimensional and complex. A quantum channel is a completely positive trace-preserving map. In Kraus form, $\mathcal E_i(\rho)=\sum_j K_{ij}\rho K_{ij}^\dagger$ with $\sum_j K_{ij}^\dagger K_{ij}=I_{H_{\mathrm{in},i}}$. Its Heisenberg adjoint acts by $\mathcal E_i^\dagger(A)=\sum_j K_{ij}^\dagger A K_{ij}$. The kernel in the question consists of Hermitian $A$ with $\mathcal E_i^\dagger(A)=0$.
    
    An input state is a positive semidefinite matrix with trace one. The family $\mathcal T_i$ is tomographically complete when its real linear span equals $\operatorname{Herm}(H_{\mathrm{in},i})$.
    
    A POVM is a family of positive semidefinite effects that sum to the identity. Two POVMs $F$ and $G$ on outcome sets $\Omega$ and $\Lambda$ are compatible if a joint POVM $(J_{ab})_{(a,b)\in\Omega\times\Lambda}$ has marginals $F_a=\sum_b J_{ab}$ and $G_b=\sum_a J_{ab}$. The pair $(M,N)$ is concealed by $\mathcal E_i$ relative to $\mathcal T_i$ when some such compatible pair $F,G$ on the output space satisfies
    $$
    \operatorname{Tr}(F_a\mathcal E_i(\rho))=\operatorname{Tr}(M_a\mathcal E_i(\rho)),
    \qquad
    \operatorname{Tr}(G_b\mathcal E_i(\rho))=\operatorname{Tr}(N_b\mathcal E_i(\rho))
    $$
    for all $\rho\in\mathcal T_i$ and all outcomes $a\in\Omega$, $b\in\Lambda$.
