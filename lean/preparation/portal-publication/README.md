# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mojallal’s Question 6.3 on a lower bound for the fort number

## Original statement

    Let $G$ be a finite simple undirected graph with $Z^*(G)=Z(G)$. Must $\operatorname{ft}(G)\ge \frac{Z(G)}{2}$?

## Source or original work

    Seyed Ahmad Mojallal. On two open problems concerning fractional zero forcing. arXiv:2612.08785v1, 5 December 2026. Question 6.3, §6, p. 17. Section 2 gives the graph convention and the fort cover formulation.

## Definitions and assumptions

    A fort is a nonempty vertex set $F$ such that every vertex outside $F$ has a number of neighbors in $F$ different from one. The fort number $\operatorname{ft}(G)$ is the largest size of a pairwise disjoint family of forts. The zero forcing number $Z(G)$ is the smallest size of a set meeting every fort, by the fort characterization of zero forcing sets. The fractional zero forcing number $Z^*(G)$ is the minimum total of nonnegative real vertex weights whose sum on each fort is at least one. Disconnected graphs and the empty graph are included. All three parameters are zero on the empty graph. Lean uses $Z(G)\le 2\operatorname{ft}(G)$ and compares $Z^*(G)$ with $Z(G)$ in $\mathbb{R}$.
