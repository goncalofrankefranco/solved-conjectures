# Fifteen exact leading constants for algebraic generating functions

Le Duy Phuc proposed exact formulas on November 27, 2026 for the leading constants in fifteen counting sequences. For each sequence write its asymptotic in the same units,

$$
a_n\sim \frac{\sqrt{u}}{\sqrt{\pi}}\frac{d^n}{n^{3/2}}.
$$

**Result.** All fifteen proposed formulas hold. For example, A198951 has $u=(7859d^2-17343d+41715)/54621$. The fifteen exact equations are the third entries of the rows in [the certificate](check.py). In the two rows giving a higher-degree equation for $u$, the polynomial has exactly one positive root.

| Original conjecture and generating function | Conversion from the source constant |
|---|---|
| [A101785](https://github.com/oeis/oeisdata/blob/68da2221a4b58e5334cd46892c412e33ec12effa/seq/A101/A101785.seq) | c² |
| [A101786](https://github.com/oeis/oeisdata/blob/68da2221a4b58e5334cd46892c412e33ec12effa/seq/A101/A101786.seq) | c² |
| [A198888](https://github.com/oeis/oeisdata/blob/68da2221a4b58e5334cd46892c412e33ec12effa/seq/A198/A198888.seq) | c² |
| [A198951](https://github.com/oeis/oeisdata/blob/68da2221a4b58e5334cd46892c412e33ec12effa/seq/A198/A198951.seq) | πc² |
| [A198953](https://github.com/oeis/oeisdata/blob/68da2221a4b58e5334cd46892c412e33ec12effa/seq/A198/A198953.seq) | c² |
| [A199874](https://github.com/oeis/oeisdata/blob/68da2221a4b58e5334cd46892c412e33ec12effa/seq/A199/A199874.seq) | πc² |
| [A200028](https://github.com/oeis/oeisdata/blob/68da2221a4b58e5334cd46892c412e33ec12effa/seq/A200/A200028.seq) | πc² |
| [A200029](https://github.com/oeis/oeisdata/blob/68da2221a4b58e5334cd46892c412e33ec12effa/seq/A200/A200029.seq) | πc² |
| [A200074](https://github.com/oeis/oeisdata/blob/68da2221a4b58e5334cd46892c412e33ec12effa/seq/A200/A200074.seq) | πc² |
| [A200075](https://github.com/oeis/oeisdata/blob/68da2221a4b58e5334cd46892c412e33ec12effa/seq/A200/A200075.seq) | c² |
| [A200725](https://github.com/oeis/oeisdata/blob/68da2221a4b58e5334cd46892c412e33ec12effa/seq/A200/A200725.seq) | πc² |
| [A212383](https://github.com/oeis/oeisdata/blob/68da2221a4b58e5334cd46892c412e33ec12effa/seq/A212/A212383.seq) | πc² |
| [A216490](https://github.com/oeis/oeisdata/blob/68da2221a4b58e5334cd46892c412e33ec12effa/seq/A216/A216490.seq) | πc² |
| [A218250](https://github.com/oeis/oeisdata/blob/68da2221a4b58e5334cd46892c412e33ec12effa/seq/A218/A218250.seq) | πc² |
| [A218251](https://github.com/oeis/oeisdata/blob/68da2221a4b58e5334cd46892c412e33ec12effa/seq/A218/A218251.seq) | πc² |

### Why one calculation applies to all fifteen

Write $A(x)=\Phi(x,A(x))$. Each row of the certificate gives the corresponding $\Phi$. Let $\rho=1/d$ and let $s=A(\rho)$. At the positive characteristic point,

$$
s=\Phi(\rho,s),\qquad \Phi_y(\rho,s)=1,\qquad
u=\frac{\rho\Phi_x(\rho,s)}{2\Phi_{yy}(\rho,s)}.
$$

These are the smooth implicit-function equations. The last formula comes from expanding $y-\Phi(x,y)$ about $(\rho,s)$. Its linear term in $y-s$ vanishes, leaving $A(x)=s-2\sqrt{u}\sqrt{1-x/\rho}+O(1-x/\rho)$. The coefficient of the negative square root is asymptotic to $d^n/(2\sqrt{\pi}n^{3/2})$. The aperiodic case of Theorem VII.3 justifies the transfer of this expansion to individual coefficients. [Flajolet and Sedgewick, *Analytic Combinatorics*, Chapter VII](https://algo.inria.fr/flajolet/Publications/book.pdf)

Here are the hypotheses in these particular examples. Shift the unknown to $A-1$, so the right side is $\Phi(x,1+y)-1$. Its series has nonnegative coefficients and vanishes at $x=0$. For every fixed $s>1$, $\Phi(x,s)$ increases strictly from 1 to infinity as $x$ increases to infinity or to its first pole. There is exactly one positive $x=x(s)$ with $s=\Phi(x,s)$. This curve tends to zero as $s\downarrow1$ and as $s\to\infty$. For the second limit, each expansion contains a positive monomial $x^j s^k$ with $k>1$. At an interior maximum, implicit differentiation gives $\Phi_y=1$ and $x''=-\Phi_{yy}/\Phi_x<0$. Every stationary point is therefore a strict maximum, so the characteristic point is unique and lies inside the domain of analyticity. Each expansion of $A-1$ has positive coefficients at degrees 1 and 2, giving aperiodicity.

### Checking the exact formulas

Replace $x$ by $1/d$ and let $P(d,y)$ be the numerator of $y-\Phi(1/d,y)$. The denominators are nonzero at the characteristic point. The three equations above become

$$
P=P_y=0,\qquad 2u P_{yy}=-dP_d.
$$

Multiplying the defining equation by a denominator leaves the derivative ratio unchanged there because both $P$ and $P_y$ vanish. For each claimed formula the certificate substitutes $u=-dP_d/(2P_{yy})$, clears denominators and divides the numerator by a Gröbner basis for the characteristic equations. The remainder is exactly zero in every case. The auxiliary variable $z$ enforces that the factors divided by are nonzero. For each higher-degree claim it also counts the positive roots exactly.

Run `python results/phuc-constants/check.py` with SymPy 1.14.0. The script uses rational arithmetic throughout. The analytic argument is given above as a written proof.
