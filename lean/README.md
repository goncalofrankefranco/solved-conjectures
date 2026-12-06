# Lean verification

From this directory, run `lake exe cache get` and `lake build` with the toolchain in `lean-toolchain`. The mathlib revision is locked in `lake-manifest.json`. The default target imports every proof module.

| Written result | Kernel-checked scope | Scope of the written argument |
|---|---|---|
| Primorial counterexample | [Primorial.lean](Primorial.lean) proves the primary witness exceeds 9, is divisible by 3, and has arithmetic derivative exactly the primorial through 47. The derivative is defined from the prime factors with multiplicity. | The second, redundant witness has a Python check. |
| Equal parking displacements | [Parking.lean](Parking.lean) proves the final multiset equivalence for arbitrary preference lists from an empty street. It proves the scalar counting recurrence for the legal-continuation enumerator. | The result page describes the two games and gives the equivalent forward counting recurrence. Lean uses zero-based spot labels and counts continuations backwards. |
| Fifteen leading constants | [Constants.lean](Constants.lean) proves all fifteen polynomial consequences of the characteristic-point and curvature equations, with explicit nonzero hypotheses. | The analytic transfer theorem, verification of its hypotheses, and selection of the positive root remain in the written proof and exact checker. |
| Alternating quintic | [Domination.lean](Domination.lean) computes the nine-vertex graph's counts from its adjacency relation and verifies the polynomial factorization. | The discriminant, finite-field checks and Galois-group identification are in the result page and its verifier. |
| Frobenius factor | [Domination.lean](Domination.lean) proves the factor survives the polynomial substitution and that the subdegree constraints force degree $p(p-1)$. | The graph-to-substitution argument, irreducibility, and the faithful affine action are written proofs. |
| Tree eigenvalue | [TreeBound.lean](TreeBound.lean) derives the explicit error bound from the two crossing tests and the large-order inequalities in the paper proof. | Interlacing, block elimination and the cited spectral estimate supply the crossing tests. |
| Bala's series | [Bala.lean](Bala.lean) checks the rising-product telescoping identity and the odd-index formula from the two auxiliary recurrences. | Regrouping the infinite series, evaluating its tails, and applying the Basel sum are written steps. |
| Complete bipartite obstruction | [Bipartite.lean](Bipartite.lean) checks exclusion of negative roots for two even parts, the star identity and a coefficient-bound ingredient. | The root counts for the remaining parities and the conjugation argument remain in the written proof. |

The separate ten-vertex census uses exact external computations. Its bound applies to that catalogue of finite graphs.
