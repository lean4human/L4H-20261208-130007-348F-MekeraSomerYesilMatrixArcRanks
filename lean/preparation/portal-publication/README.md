# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Rank criterion for ordered arcs in the matrix annihilator digraph (Mekera–Somer–Yeşil)

## Original statement

    Write $C=AB$ and $k=\operatorname{rank}C$. In the annihilator digraph, Definition 4.1 gives the arc $A\to B$ exactly when there exists $L\in M_n(F)$ with $LC=0$, $LA\ne 0$ and $LB\ne 0$, or there exists $R\in M_n(F)$ with $CR=0$, $AR\ne 0$ and $BR\ne 0$.
    
    Prove the following rank criterion for the ordered arc.
    
    $$
    A\to B\ \Longleftrightarrow\
    \bigl(k<\operatorname{rank}A\ \land\ k<\operatorname{rank}[C\mid B]\bigr)
    \ \lor\
    \left(k<\operatorname{rank}B\ \land\
     k<\operatorname{rank}\begin{bmatrix}C\\ A\end{bmatrix}\right).
    $$
    
    The block $[C\mid B]$ appends the columns of $B$ to the right of $C$. The vertical block stacks the rows of $A$ below $C$.

## Source or original work

    Rasie Mekera, Defne Somer, and Didem Yeşil, Annihilator Digraphs and Extended Zero-Divisor Digraphs of Semigroups and Rings, arXiv:2608.09243v2 (11 August 2026), DOI 10.48550/arXiv.2608.09243. §7, p. 17, paragraph beginning “Future studies”, clause beginning “as well as how the arcs” and ending “in terms of matrix ranks”.

## Definitions and assumptions

    Let $F$ be any field, $n$ an integer with $n\ge 2$, and $M_n(F)$ the full matrix ring. The vertices are the nonzero singular matrices in $M_n(F)$. Let $(A,B)$ be an ordered pair of distinct vertices, so $A\ne B$, $A,B\ne 0$, and $\det A=\det B=0$.
