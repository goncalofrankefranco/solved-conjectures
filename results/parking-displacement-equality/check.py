from itertools import product


def simulate(preferences, backgammon):
    n = len(preferences)
    occupant = [None] * n
    for car, preferred in enumerate(preferences):
        spot = preferred - 1
        if occupant[spot] is None:
            occupant[spot] = car
        elif backgammon:
            bumped = occupant[spot]
            occupant[spot] = car
            occupant[occupant.index(None)] = bumped
        else:
            occupant[occupant.index(None)] = car
    return tuple(sorted(abs(spot + 1 - preferences[car])
                        for spot, car in enumerate(occupant)
                        if spot + 1 != preferences[car]))


def characterized(preferences):
    n = len(preferences)
    occupied = set()
    for i, preferred in enumerate(preferences):
        if preferred not in occupied:
            occupied.add(preferred)
        else:
            overflow = next(x for x in range(1, n + 1) if x not in occupied)
            if overflow in preferences[i + 1:]:
                return False
            occupied.add(overflow)
    return True


def count_by_recurrence(n):
    counts = [1] + [0] * n
    for i in range(1, n + 1):
        next_counts = [0] * (n + 1)
        for d in range(i + 1):
            fresh = counts[d - 1] if d else 0
            next_counts[d] = (n - i + 1) * fresh + d * counts[d]
        counts = next_counts
    return sum(counts)


for n in range(1, 7):
    valid_count = 0
    equal_count = 0
    for preferences in product(range(1, n + 1), repeat=n):
        equal = simulate(preferences, False) == simulate(preferences, True)
        valid = characterized(preferences)
        assert equal == valid, (n, preferences, equal, valid)
        valid_count += valid
        equal_count += equal
    assert valid_count == equal_count == count_by_recurrence(n)
    print(n, valid_count)
