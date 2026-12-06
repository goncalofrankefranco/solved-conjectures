# Conjecture Solver

| Result | How the proof works |
|---|---|
| [Tree eigenvalues, Conjecture 7.3](results/midrange-tree-eigenvalue/README.md) | Keep the leaves and degree-two vertices. Eliminating the leaves changes the relevant eigenvalue by at most four times the square of the small parameter. Together with the authors' opposite bound, this traps the crossing in an interval of width proportional to the inverse square of the tree size. |
| [An alternating quintic in a domination polynomial](results/domination-quintic/README.md) | Count dominating sets in a specified nine-vertex graph. Its polynomial has a degree-five factor. Reduction modulo 2 and 11 and its square discriminant force the group of that factor to be the alternating group on five letters. |
| [The multiples-of-three clause of A327978](results/primorial-derivative/README.md) | Multiply 9 by two specified primes. The product rule gives its arithmetic derivative, which is precisely the product of all primes through 47. One integer disproves the universal claim. |
| [Bala's rational correction in A195055](results/bala-odd-squares/README.md) | Group equal reciprocal squares in the series. Their weights are differences of consecutive fractions, so the intermediate weights cancel. A second cancellation leaves exactly the odd reciprocal squares in Bala's formula. |
| [Fifteen leading-constant conjectures](results/phuc-constants/README.md) | Each sequence has its own generating-function equation. At its first positive singularity, two branches meet. Their curvature determines the constant. Substitution into each proposed formula gives an exact polynomial remainder of zero. The linked table gives all fifteen original statements and distinguishes the two conventions for π. |
| [Equal Monopoly and backgammon displacements](results/parking-displacement-equality/README.md) | The schemes have the same occupied spots at each step. Their displacement multisets agree exactly when no spot filled by an overflow is preferred later. A scalar recurrence counts these lists. |
| [The order-20 Frobenius group in a domination polynomial](results/frobenius-domination/README.md) | Blow up each vertex of a connected graph with domination root −4 into a 5-clique. The resulting graph has an irreducible factor whose five roots have splitting-field group $C_5\rtimes C_4$. |

## Partial results

- [No complete bipartite graph has a cyclic quintic domination factor](results/cyclic-quintic-bipartite/README.md): every $K_{a,b}$ has at most two distinct nonzero real domination roots, excluding a cyclic quintic factor for this family.
- [Order-ten census for cyclic quintic factors](results/cyclic-quintic-search/README.md): an exact census of all connected graphs on ten vertices finds no domination-polynomial quintic factor with Galois group $C_5$.

The collection contains written proofs. The exact calculations for the two finite-graph and arithmetic applications and the polynomial certificates are linked from their result pages. The leading-constant proofs use the cited analytic-combinatorics theorem. The tree proof uses Lemma 8.1 of its source paper. The [Lean verification table](lean/README.md) lists the exact scope checked by the kernel. Independent refereeing is outstanding.

The research workflow follows the public [reference repository's instructions](https://github.com/1337isnot1337/solved-conjectures/blob/523f5e19c44cc03b583527c1ba16bd55fa7207d7/AGENTS.md): locate the original statement, search for prior resolutions, check hypotheses and scope, save the proof and reproducible evidence together, and distinguish written, computational and formal verification. Literature searches are bounded. A proof here establishes its mathematical conclusion independently of any claim to priority.
