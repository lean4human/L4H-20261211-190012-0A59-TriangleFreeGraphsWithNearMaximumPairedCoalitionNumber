# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Paired coalition numbers two below the order of triangle-free graphs

## Original statement

    Characterize all finite simple undirected triangle-free graphs $G$ of order $n$ whose paired coalition number satisfies $\operatorname{PC}(G)=n-2$.
    
    Prove that these are exactly the edgeless graph of order two and the triangle-free graphs of order at least four satisfying at least one of the following conditions.
    
    1. Three vertices $a,b,c$ induce a single edge $ab$, and every vertex outside $\{a,b,c\}$ is adjacent to $c$.
    2. Three vertices $a,b,c$ induce the path $a-b-c$. Every vertex outside $\{a,b,c\}$ is adjacent to at least one of $a$ and $c$, and some vertex outside that set is adjacent to exactly one of them.
    3. The graph has a bipartition with sides $A$ and $B$. Each side contains a vertex adjacent to every vertex on the opposite side, and at least one pair across the sides is nonadjacent. All missing edges across the sides have their endpoint in $A$ among two distinct vertices $a_1,a_2$, and no vertex in $B$ is nonadjacent to both $a_1$ and $a_2$. In addition, at least one of the following holds. The side $A$ has exactly two vertices, the side $B$ has at least two vertices adjacent to every vertex of $A$, or some vertex of $A$ has exactly one nonneighbor in $B$.

## Source or original work

    Mohammad Reza Samadzadeh, Doost Ali Mojdeh, and Reza Nadimi, Paired coalition in graphs. Fourth arXiv version, Section Six, page twenty, Problem Three. The definitions are in Section One, pages one and two.

## Definitions and assumptions

    All graphs are finite, simple, and undirected. Triangle-free means that no three vertices induce a triangle.
    
    A vertex set $S$ is paired dominating if every vertex is in $S$ or adjacent to a vertex in $S$, and the induced graph $G[S]$ has a perfect matching. Two disjoint vertex sets form a paired coalition if neither is paired dominating and their union is paired dominating. A paired coalition partition is a partition into nonempty parts such that every part forms a paired coalition with a distinct part of the same partition. The paired coalition number $\operatorname{PC}(G)$ is the maximum number of parts of such a partition, with value zero if no such partition exists. The equality $\operatorname{PC}(G)=n-2$ is understood as $\operatorname{PC}(G)+2=n$.
