from math import isqrt, prod


def prime(n):
    return n >= 2 and all(n % divisor for divisor in range(2, isqrt(n) + 1))


for p, q, limit, n in [
    (43_054_087, 2_380_299_617, 47, 922_334_641_167_462_111),
    (10_247, 529_982_574_314_777, 53, 48_876_582_951_031_679_271),
]:
    assert prime(p) and prime(q)
    assert 9 * p * q == n and n > 9 and n % 3 == 0
    derivative = 6 * p * q + 9 * (p + q)
    assert derivative == prod(i for i in range(2, limit + 1) if prime(i))
    print(f"D({n}) = {derivative} = {limit}#")
