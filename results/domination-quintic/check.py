from itertools import combinations
from sympy import Poly, discriminant, symbols

vertices = set(range(9))
neighbors = {v: {v} for v in vertices}
for v, earlier in {5: [0], 6: [0, 1], 7: [1, 2], 8: [0, 1, 2, 3, 4, 5, 7]}.items():
    for w in earlier:
        neighbors[v].add(w)
        neighbors[w].add(v)

assert set.union(*(neighbors[v] for v in neighbors[8])) == vertices
counts = [
    sum(set().union(*(neighbors[v] for v in subset)) == vertices
        for subset in combinations(vertices, size))
    for size in range(10)
]
assert counts == [0, 0, 3, 18, 47, 75, 68, 34, 9, 1]
x = symbols("x")
f = x**5 + 6*x**4 + 15*x**3 + 17*x**2 + 9*x + 3
assert sum(c*x**i for i, c in enumerate(counts)) == (x**2*(x**2+3*x+1)*f).expand()
assert discriminant(f, x) == 207**2
binary = Poly(f, x, modulus=2)
assert all(binary.eval(a) for a in (0, 1))
assert binary.rem(Poly(x**2+x+1, x, modulus=2)).as_expr() == x
cubic = x**3 - x**2 - x + 3
assert all(int(cubic.subs(x, a)) % 11 for a in range(11))
assert Poly(f - (x+3)*(x+4)*cubic, x, modulus=11).is_zero
print("512 subsets, quintic factor, square discriminant and cycle types verified")
