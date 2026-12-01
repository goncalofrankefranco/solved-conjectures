from sympy import QQ, Poly, cancel, diff, fraction, groebner, oo, symbols, together

x, y, d, u, z = symbols("x y d u z")

# Each row gives Phi in A(x) = Phi(x, A(x)), then the claimed equation for u.
CASES = [
    ("A101785", 1 + x*y/(1 - (x*y)**2),
     33124*u - (-36*d**3 + 2160*d**2 + 1059*d - 2180)),
    ("A101786", 1 + x*y/(1 - 2*(x*y)**2),
     192200*u - (-36*d**3 + 6080*d**2 + 3151*d - 12456)),
    ("A198888", (1 + x*y)*(1 + x**3*y**4),
     2045413182336*u - (2886141257*d**4 + 30108163672*d**3 - 77270060032*d**2 + 30732844032*d - 3666337280)),
    ("A198951", (1 + x*y)*(1 + (x*y)**3),
     54621*u - (7859*d**2 - 17343*d + 41715)),
    ("A198953", (1 + x*y)*(1 + x*y**3),
     1147500*u - (-1064*d**4 + 7944*d**3 + 34884*d**2 + 27351*d - 31806)),
    ("A199874", (1 + x*y**2)*(1 + (x*y)**2),
     10589104*u**5 - 9222768*u**4 + 870944*u**3 - 46589*u**2 + 772*u - 4),
    ("A200028", 1 + x*y**3 + 2*x**2*y**2 + x**3*y,
     289444*u - (272856*d**5 - 2044146*d**4 - 902664*d**3 - 138236*d**2 - 129057*d + 357804)),
    ("A200029", 1 + x*y**3 + x**2*y**2 + x**3*y,
     120870152*u - (15821028*d**8 - 44879319*d**7 - 447020667*d**6 - 596661405*d**5 - 422978325*d**4 - 93725181*d**3 + 125291698*d**2 + 194395245*d + 68124564)),
    ("A200074", (1 + x*y**2)*(1 + x**2*y),
     6160324*u - (-21186*d**6 - 63456*d**5 + 660222*d**4 + 649767*d**3 - 66884*d**2 + 583935*d + 21800)),
    ("A200075", (1 + x*y**2)*(1 + x**2*y**3),
     569901056*u**4 - 272097840*u**3 + 11581968*u**2 - 129420*u - 135),
    ("A200725", (1 + x**2)*(1 + x*y**3),
     144*u - (-52*d**5 + 351*d**4 + 28*d**3 + 864*d**2 + 513)),
    ("A212383", 1 + x*y/(1 - (x*y)**3),
     128744*u - (19710*d**5 - 87423*d**4 + 161569*d**3 - 193999*d**2 - 52224*d + 29371)),
    ("A216490", 1 + x*y**2 + x**3*y**5,
     16443304*u - (432656*d**2 - 1205333*d + 1584375)),
    ("A218250", (1 + x*y)*(1 + x**2*y)**2,
     739600*u - (28256*d**4 + 222036*d**3 - 23711*d**2 - 82292*d + 25932)),
    ("A218251", (1 + x*y)**2*(1 + x**3*y),
     6160324*u - (206752*d**6 - 909307*d**5 + 847812*d**4 - 1251664*d**3 - 1889808*d**2 + 133160*d + 415908)),
]

for sequence, phi, claim in CASES:
    # At the positive characteristic point, d = 1/x and all denominators are nonzero.
    equation, denominator = fraction(cancel((y - phi).subs(x, 1/d)))
    curvature = diff(equation, y, 2)
    constraints = [equation, diff(equation, y), z*d*denominator*curvature - 1]
    basis = groebner(constraints, z, y, d, domain=QQ)
    assert list(basis) != [1], sequence
    amplitude_squared = -d * diff(equation, d) / (2 * curvature)
    numerator = fraction(together(claim.subs(u, amplitude_squared)))[0]
    assert basis.reduce(numerator.expand())[1] == 0, sequence
    if not claim.has(d):
        assert Poly(claim, u).count_roots(0, oo) == 1, sequence
    print(sequence, "verified")
