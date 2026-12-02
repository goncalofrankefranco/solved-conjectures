"""Compute D(H,-4) directly from the published edges, using only Python."""
from functools import cache

edges = [(0,1),(0,3),(0,4),(0,12),(1,2),(1,12),(1,18),(2,3),(2,6),
         (2,8),(2,10),(2,18),(2,21),(3,21),(3,24),(4,5),(6,7),(8,9),
         (10,11),(12,13),(12,14),(12,15),(12,16),(12,17),(18,19),
         (18,20),(21,22),(21,23),(24,25),(24,26),(26,27),(27,28),
         (28,29),(28,31),(29,30),(31,32)]
neighborhood = [1 << v for v in range(33)]
for a, b in edges:
    neighborhood[a] |= 1 << b
    neighborhood[b] |= 1 << a


@cache
def weight(available, needed):
    if not needed:
        return (-3) ** available.bit_count()  # Each remaining choice weighs 1 - 4.
    choices = min((mask & available for v, mask in enumerate(neighborhood)
                   if needed & (1 << v)), key=int.bit_count)
    total = 0
    while choices:
        first = choices & -choices
        available ^= first
        choices ^= first
        total -= 4 * weight(available, needed & ~neighborhood[first.bit_length() - 1])
    return total


full = (1 << 33) - 1
assert weight(full, full) == 0
print("Verified D(H,-4) = 0 directly from the 36 edges.")
