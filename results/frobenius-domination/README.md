# Frobenius groups on roots of domination-polynomial factors

Cosme-Álvarez and Zenteno leave open whether the order-20 Frobenius group occurs on the five roots of an irreducible factor of the domination polynomial of a connected graph. A connected graph on 165 vertices realizes it. More generally, the construction realizes the full affine group on the field of $p$ elements for every prime $p$. [Section 6, after Proposition 6.3](https://arxiv.org/html/2611.37797v1#S6)

**Construction.** Start with the connected 33-vertex graph $H$ of Alikhani and Griswold. Their Theorem 2.1 gives $D(H,-4)=0$. Replace each vertex by a clique of size $p$. For each old edge join every vertex of one corresponding clique to every vertex of the other. The resulting graph $G$ is connected. [Base graph and theorem](https://arxiv.org/html/2608.00109v1#S2)

**Counting proof.** A selected set dominates $G$ exactly when the cliques it meets correspond to a dominating set of $H$. Within each clique it meets, the selected vertices can be any nonempty subset, with size-generating polynomial $(1+x)^p-1$. Consequently

$$D(G,x)=D\big(H,(1+x)^p-1\big).$$

Since $(y+4)$ divides $D(H,y)$, the polynomial $(1+x)^p+3$ divides $D(G,x)$.

**Group proof.** Translating the variable leaves the splitting field unchanged. The polynomial $t^p+3$ is Eisenstein at $3$. A root $a$ has degree $p$, and a primitive $p$-th root of unity $\zeta$ has degree $p-1$. All roots are $a\zeta^i$, and their ratios recover $\zeta$. Thus the splitting field is exactly $\mathbb{Q}(a,\zeta)$. Its degree is a multiple of both $p$ and $p-1$, and is at most their product. Coprimality gives degree $p(p-1)$.

Any automorphism sends $a$ to $a\zeta^b$ and $\zeta$ to $\zeta^u$, with $u$ nonzero modulo $p$. On the root labels it acts by $i\mapsto ui+b$. This faithful action has order $p(p-1)$, so it contains every such affine permutation. Setting $p=5$ gives $C_5\rtimes C_4\cong F_{20}$.

The result concerns the indicated irreducible factor. The base graph and its root are due to Alikhani and Griswold. [Independent exact evaluation of the base graph](check.py)
