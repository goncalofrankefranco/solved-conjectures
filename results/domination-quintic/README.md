# A nine-vertex graph realizing an alternating quintic

Section 6 of Cosme-Álvarez and Zenteno asks which transitive groups occur on the roots of an irreducible factor of the domination polynomial of a connected graph. They leave the alternating quintic case open. The following graph realizes it. [Original paper, Section 6](https://arxiv.org/html/2611.37797v1#S6)

Use vertices 0 through 8 and the following edges, listed by their larger endpoint.

| Vertex | Neighbors with smaller labels |
|---|---|
| 5 | 0 |
| 6 | 0, 1 |
| 7 | 1, 2 |
| 8 | 0, 1, 2, 3, 4, 5, 7 |

Every vertex is at distance at most two from 8. A set dominates if every vertex belongs to it or has a neighbor in it. Counting these sets by size from 0 through 9 gives

$$
(0,0,3,18,47,75,68,34,9,1).
$$

The corresponding polynomial factors as $x^2(x^2+3x+1)f(x)$, where

$$
f(x)=x^5+6x^4+15x^3+17x^2+9x+3.
$$

**Proof of the Galois group.** Modulo 2, $f=x^5+x^3+x^2+x+1$ has no root and has remainder $x$ modulo $x^2+x+1$ (equivalently, evaluate at an element of order 3). These tests exclude all factors of degrees 1 and 2. A reducible quintic must have such a factor, so $f$ is irreducible. Its discriminant is $42849=207^2$, hence its Galois group is contained in $A_5$.

Modulo 11 the factorization is $(x+3)(x+4)(x^3-x^2-x+3)$. The cubic has no root modulo 11 and the factors are distinct. The Frobenius cycle-type theorem therefore gives a 3-cycle. Transitivity gives divisibility of the group order by 5. Its order is consequently 15, 30, or 60. The first two would give a subgroup of index 4 or 2 in $A_5$. Its action on the cosets would embed the simple group $A_5$ into $S_4$ or $S_2$, which their orders exclude. Thus the group of the quintic factor is $A_5$.

[Exact verifier](check.py) enumerates all 512 vertex subsets directly and checks the finite-field and discriminant calculations. Run `python results/domination-quintic/check.py` with SymPy 1.14.0. The example was found by searching Brendan McKay's connected graph data. [Graph data](https://users.cecs.anu.edu.au/~bdm/data/graphs.html)
