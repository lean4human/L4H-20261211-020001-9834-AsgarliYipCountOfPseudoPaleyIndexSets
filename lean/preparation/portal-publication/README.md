# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Asgarli–Yip’s counting conjecture for pseudo-Paley graphs with the largest possible clique number

## Original statement

    For every prime $p\ge 3$, fix a generator $g$ of the multiplicative group $\mathbb F_{p^4}^{\times}$. For $0\le j\le p$, write $C_j=g^j\langle g^{p+1}\rangle$ for the cyclotomic classes of index $p+1$. Given $I\subseteq\{0,1,\ldots,p\}$ with $0\in I$ and $|I|=(p+1)/2$, let $PP(p^4,p+1,I)$ be the graph on the additive group of $\mathbb F_{p^4}$ in which distinct vertices $x,y$ are adjacent when $y-x\in\bigcup_{j\in I}C_j$.
    
    Show that exactly $\frac{p^2+3}{4}$ such index sets $I$ satisfy $\omega(PP(p^4,p+1,I))=p^2$, where $\omega$ is the size of a largest clique.

## Source or original work

    Shamil Asgarli and Chi Hoi Yip, The subspace structure of maximum cliques in pseudo-Paley graphs from unions of cyclotomic classes, arXiv:2110.07176v5 (2024). Section 5.3, first sentence of Conjecture 5.8, page 17. Section 1, Definition 1.1 and equation (1), pages 1–2.

## Definitions and assumptions

    The prime $p$ and the generator $g$ are arbitrary. The count includes the Paley choice $I=\{0,2,\ldots,p-1\}$ and counts distinct index sets.
