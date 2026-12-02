# Equal displacement multisets for Monopoly and backgammon parking

Clifton, Harris, and Khaqan ask in Question 5.4 of [arXiv:2611.29890v1](https://arxiv.org/abs/2611.29890v1) whether one can characterize and enumerate preference lists whose Monopoly and backgammon displacement multisets agree. Their Definition 1.11 measures each car's displacement from its **final** parking spot.

**Characterization.** Simulate either scheme by keeping the set of occupied spots. Whenever a car prefers an occupied spot, let $f$ be the first empty spot. The preference list has equal displacement multisets exactly when no such overflow spot $f$ is preferred by a later car.

**Enumeration.** Let $W_i(d)$ count valid prefixes of length $i$ with $d=|S|-|F|$, where $S$ is the occupied set and $F$ is the set of overflow spots forbidden as future preferences. Set $W_0(0)=1$. From a state at step $i-1$, there are $n-i+1$ fresh preferences, each increasing $d$ by one, and $d$ repeated preferences, each leaving $d$ unchanged. Therefore

$$W_i(d)=(n-i+1)W_{i-1}(d-1)+dW_{i-1}(d),$$

and the number of lists is $A_n=\sum_d W_n(d)$. The computed values for $n=1,\ldots,6$ are $1,4,24,200,2130,27636$.

### Proof

Let $S_i$ be the set of occupied spots after $i$ cars have entered. Both schemes start with the same $S_0$. At a step with a fresh preference, both place the arriving car there. At a repeated preference $x$, Monopoly sends the arriving car to the first empty spot $f$; backgammon sends the occupant of $x$ to that same $f$ and puts the arriving car at $x$. In either case the new occupied set is $S_i=S_{i-1}\cup\{f\}$. Thus occupied spots agree after every step.

At a repeated preference $x$, Monopoly gives the arriving car final spot $f$. Backgammon gives the displaced car spot $f$; if this car has not previously been bumped, its preference is $x$. Both therefore assign displacement $|f-x|$ at this collision. In backgammon, however, a car moved to $f$ can be displaced again if a later car prefers $f$. Monopoly cars displaced earlier never move again. Hence if no overflow spot is later preferred, every collision bumps a car that has not previously been bumped, and the two multisets agree collision by collision.

For the converse, suppose some overflow spot is later preferred, and choose the first such later preference. Until then, every car sent to an overflow spot has stayed there in backgammon. At this step a car that was already bumped is bumped again. Thus the number of distinct cars ever bumped in backgammon is strictly smaller than the number of collision events. Each collision event contributes one positive-displacement car in Monopoly, because the arriving car parks at a spot different from its preference. In backgammon, the positive-displacement cars are exactly the distinct cars that were bumped: a bumped car cannot return to its preferred spot, since that spot is taken by the car that bumped it. So the multiset cardinalities differ, proving necessity.

For the recurrence, write $S$ for the occupied set and $F$ for the forbidden overflow spots. A fresh preference has $n-i+1$ choices after $i-1$ cars; it adds one spot to $S$ and does not change $F$, so $d=|S|-|F|$ increases by one. A repeated preference must lie in $S\setminus F$, giving exactly $d$ choices; it adds the new overflow spot to both $S$ and $F$, so $d$ is unchanged. This proves the recurrence, which counts every valid list once.

### Verification and scope

`check.py` exhaustively enumerates every preference list for $1\le n\le6$, simulates both schemes, computes each car's absolute final displacement, and checks the characterization and recurrence counts. Run `python results/parking-displacement-equality/check.py`.

The source is [Clifton, Harris, and Khaqan, *Parking Functions Inspired by Board Games*, arXiv:2611.29890v1, Question 5.4](https://arxiv.org/abs/2611.29890). A bounded search of the paper and indexed web results found discussion of Question 5.2 but no prior resolution of Question 5.4; this records search scope, not a priority claim. The argument is a written proof; the script is finite computational evidence, not formal verification.
