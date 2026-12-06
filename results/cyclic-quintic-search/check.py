"""Read classes.txt written by the graph6 census. All arithmetic is exact."""
from math import comb
from pathlib import Path

import numpy as np
from sympy import Poly, symbols
from sympy.polys.numberfields import galois_group

rows = [line.split() for line in Path("classes.txt").read_text().splitlines()]
assert len(rows) == 116877
coeffs = np.array([[int(c) for c in row.split(",")] for _, row in rows], dtype=np.int64)
assert np.all((0 <= coeffs) & (coeffs <= [comb(10, i) for i in range(11)]))
signed = coeffs * [(-1)**i for i in range(11)]
bound = np.zeros(len(rows), dtype=int)
ends = [(0,1),(1,4),(1,2),(3,4),(1,1),(5,4),(3,2),(7,4),(2,1),(5,2),
        (3,1),(4,1),(6,1),(10,1),(1,0)]
for (a,b), (c,d) in zip(ends, ends[1:]):
    # A row of the matrix holds coefficients of (a+cz)^i (b+dz)^(10-i).
    assert (a+b+c+d)**10 < 2**63
    transform = []
    for i in range(11):
        left = [comb(i,j)*a**(i-j)*c**j for j in range(i+1)]
        right = [comb(10-i,j)*b**(10-i-j)*d**j for j in range(11-i)]
        transform.append(np.convolve(left, right))
    prev = np.zeros(len(rows), dtype=int)
    for col in (signed @ transform).T:
        sign = np.sign(col)
        bound += prev*sign < 0
        prev = np.where(sign, sign, prev)
x = symbols("x")
assert np.count_nonzero(bound >= 5) == 96
for counts in coeffs[bound >= 5]:
    polynomial = Poly.from_list(list(map(int, reversed(counts))), x)
    for factor, _ in polynomial.factor_list()[1]:
        if factor.degree() == 5:
            group, _ = galois_group(factor)
            assert group.order() != 5, factor
print("116877 polynomials; 96 survived the real-root filter; zero cyclic quintics.")
