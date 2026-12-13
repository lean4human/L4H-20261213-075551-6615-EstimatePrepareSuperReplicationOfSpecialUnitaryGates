# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Estimate-and-prepare super-replication of special unitary gates

## Original statement

    Fix an integer $d\ge 2$. An unknown $U\in\mathrm{SU}(d)$ induces the gate channel $\mathcal U_U(X)=UXU^\dagger$. An estimate-and-prepare protocol queries that channel $N$ times, obtains a classical outcome $\ell$ specifying an estimate $V_\ell\in\mathrm{SU}(d)$ and prepares $M_N$ copies of the channel induced by $V_\ell$. The resulting channel averages over all outcomes.
    
    For every fixed $0<\delta<1$, set $M_N=\lfloor N^{2-\delta}\rfloor$. Do there exist deterministic estimate-and-prepare protocols $\mathsf P_{N,M_N}$, independent of the unknown gate, whose worst-case global Choi–Jamiołkowski fidelity satisfies
    
    $$
      \lim_{N\to\infty}\inf_{U\in\mathrm{SU}(d)}
      F_{\mathrm{CJ}}\!\left(
          \mathsf P_{N,M_N}[\mathcal U_U^{\times N}],\,
          \mathcal U_U^{\otimes M_N}
      \right)=1.
    $$

## Source or original work

    Pavel Sekatski, Yelena Guryanova, Naga Bhavya Teja Kothakonda and Michalis Skotiniotis, Cloning Quantum Channels, arXiv:2509.08059v1 (9 September 2025). Section Four, subsection B, part one, page twelve, final paragraph after Equation Sixty-One.

## Definitions and assumptions

    A channel Choi matrix $J_i$ in the tester pairing is unnormalized, with $J_i\succeq 0$ and $\operatorname{Tr}_{\mathrm{out}}J_i=I_d$. A finite-outcome scalar tester has positive semidefinite matrices $W_\ell$ on the tensor product of all query input and output spaces. In the paper's general process model the total tester is normalized for every independent tuple of channel Choi matrices. In a fixed basis, the probabilities are
    
    $$
      p_\ell(J_1,\ldots,J_N)
         = \operatorname{tr}\!\left(
             W_\ell (J_1\otimes\cdots\otimes J_N)^{\mathsf T}
           \right),
      \qquad
      \sum_\ell p_\ell(J_1,\ldots,J_N)=1.
    $$
    
    For the actual queries all $J_i$ are the Choi matrix of $\mathcal U_U$. Write $p_\ell(U)$ for the resulting outcome probability. The fidelity uses normalized Choi states and the paper's square-root convention. The Choi state of the ideal output is pure, so the fidelity of the prepared mixture is
    
    $$
     F_{\mathrm{CJ}}\!\left(
        \mathsf P_{N,M_N}[\mathcal U_U^{\times N}],\,
        \mathcal U_U^{\otimes M_N}
     \right)
       = \sqrt{\sum_\ell p_\ell(U)
           \left(\frac{|\operatorname{tr}(U^\dagger V_\ell)|^2}{d^2}\right)^{M_N}} .
    $$
    
    Finite outcomes suffice for the limit. For each fixed $d$ and output count, the powered overlap in the formula is uniformly continuous on $\mathrm{SU}(d)\times\mathrm{SU}(d)$. Partition the estimates into finitely many measurable cells of sufficiently small diameter, aggregate the tester effects in each cell and prepare the gate of a representative. The change in squared fidelity can be made arbitrarily small uniformly in $U$. The range $0<\delta<1$ describes strictly superlinear subquadratic growth. Fidelity tending to one at any larger output count also gives fidelity tending to one at smaller output counts by keeping fewer prepared copies.
