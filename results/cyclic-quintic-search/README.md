# No cyclic quintic factor among connected graphs of order ten

Cosme-Álvarez and Zenteno report that the cyclic group $C_5$ is one of the transitive quintic groups not yet realized by a domination polynomial of a connected graph ([§6](https://arxiv.org/html/2611.37797v1#S6)). An exhaustive census of connected graphs on ten vertices found no such factor. This is a bounded search: it does not settle orders other than ten.

### Census

The input is Brendan McKay's catalogue of all 11,716,571 connected unlabeled graphs of order ten, `graph10c.g6.gz`, from the [graph catalogue](https://users.cecs.anu.edu.au/~bdm/data/graphs.html). `Program.cs` reads its decompressed graph6 file, counts dominating vertex sets by size, and collapses graphs with the same domination polynomial. It reports 11,716,571 graphs and 116,877 distinct polynomials.

For each polynomial $D(x)$, `check.py` bounds the number of its negative real roots. It partitions $t>0$ at the rational endpoints

$$0,\frac14,\frac12,\frac34,1,\frac54,\frac32,\frac74,2,\frac52,3,4,6,10,\infty,$$

and applies Descartes' rule of signs on each interval after the fractional-linear change of variable from a positive parameter to $t$. The sum of the sign-variation bounds is below five for all but 96 polynomials. The remaining polynomials are factored exactly over $\mathbb Q$; every irreducible degree-five factor is checked with SymPy's exact Galois-group routine, and none has group of order five.

This proves the order-ten claim as follows. If an irreducible quintic factor had Galois group $C_5$, complex conjugation would restrict to an element of order dividing both two and five, hence the identity. All five roots would be distinct and real. Domination polynomials have nonnegative coefficients, so none of these roots can be positive; rational interval endpoints cannot be roots of an irreducible quintic. Such a factor would therefore contribute five negative roots to its full domination polynomial, which the census excludes in every case.

### Reproducing the check

Decompress `graph10c.g6.gz` to `graphs.g6` in a working directory, then run the checked-in C# census there with .NET 8:

```text
dotnet run --project Census.csproj --configuration Release
```

This writes `classes.txt`. Copy it to the same working directory as `check.py`, then run `python check.py` with NumPy and SymPy installed. The verification run reported:

```text
11,716,571 graphs, 116,877 different polynomials
116877 polynomials; 96 survived the real-root filter; zero cyclic quintics.
```

The SHA-256 digest identifies the downloaded input archive. The census and exact factor checks are computational evidence for order ten only; the unrestricted existence question remains open here.
