# Log

## Session 1 - 2026-07-22

**Goal:** Complete SG-01 through SG-07 at toy scale: reproduce both known
transfers, isolate their shared structure, and prove the strongest restricted
classification supported by the checked literature and direct arguments.

**Prediction (written before running anything):** The anomalous reduction will
be reproducible with arithmetic modulo $p^2$ and the formal parameter
$-x/y$, while a supersingular $j=1728$ curve will give a deterministic
embedding-degree-two Tate-pairing example. The requested broad classification
will remain open, but algebraic-group homomorphisms from an elliptic curve
should admit a short restricted classification by properness and dimension.

**Positive result criterion:** Both scripts recover fixed known logarithms,
independent group calculations verify the answers, smoke mode finishes in under
10 seconds, and every candidate family receives either a proved/cited exclusion
or a precisely logged gap.

**Negative result criterion:** A reduction fails a known-answer or bilinearity
test, a supposedly injective map collides on the tested subgroup, or a candidate
cannot be excluded without an unsupported structural assertion.

**Did:**

- Defined a uniform transfer package with target complexity measured in
  $n=\lceil\log_2 r\rceil$, full input length $L=n^{O(1)}$, and explicit
  treatment of qualifying Weil descent.
- Exposed the Smart formal-group character in `lib/anomalous.py`, added exact
  anomalous search and a $j=1728$ CM embedding-degree-two constructor in
  `lib/curves.py`, and used the staged pairing implementation in `lib/pairing.py`.
- Added known-answer and homomorphism tests, a smoke path, seven-size timing
  matrices, power-law fits, and per-point residuals.
- Checked primary sources for the two elementary attacks, Weil descent,
  high-genus target algorithms, Drinfeld-module structure, and algebraic-group
  structure.
- Reconciled concurrent shared-library work instead of overwriting it; the
  final baseline contains extension-field, pairing, height, and binary-field
  changes from the overlapping session.

**Found:**

- [EMPIRICAL: seven anomalous curves, 101 <= p <= 6421] Exact point counts and
  source-group checks passed, all homomorphism samples passed, and every fixed
  logarithm was recovered.
- [EMPIRICAL: seven k=2 subgroups, 43 <= p <= 8011 and 11 <= r <= 2003] Exact
  group orders, embedding degrees, bilinearity samples, target orders, and all
  recovered logarithms passed.
- [EMPIRICAL: Windows 11, Python 3.13.4, 50 timing repeats] The additive and
  affine-Tate map times fit exponents 1.050508 and 1.052569 against their
  explicit work predictors; all log-residuals are in the scaling CSV.
- [CITED] Belding (2007) supplies a pairing on characteristic-$p$ torsion over
  dual numbers and explicitly relates the Semaev--Ruck and MOV viewpoints.
- [PROVED] Every algebraic-group homomorphism from an elliptic curve to an
  affine algebraic group is trivial; every nontrivial algebraic-group image is
  an elliptic abelian subvariety and the source map is an isogeny.
- [CITED] Under the adopted definition, qualifying Weil-descent instances are
  a known third geometric transfer family, not a newly discovered mechanism.
- [EMPIRICAL: final local verification on 2026-07-22] All 53 shared-library
  tests and both P1.5 driver tests passed, bytecode compilation succeeded, and
  the smoke experiment completed in 1.4 seconds.

**Prediction vs. outcome:** Matched on both implementations and on the
restricted algebraic-group classification. The literature supplied a stronger
common pairing framework than the initial formal-log-versus-pairing contrast,
and the broad definition made the Weil-descent decision explicit rather than
terminological.

**Did not work:** The first full run used 200 timing repeats and hit the
30-second command ceiling before writing data. Repeating at 50 completed in
about 21 seconds. Initial microsecond additive timings were noisy, so the
driver now uses at least 5,000 calls for that map; the final residual range is
stored rather than hidden.

**Changed my mind about:** The additive and multiplicative cases are not merely
analogous at the level of "linearization." Belding's dual-number construction
makes a pairing-based umbrella precise, while Weil descent remains a separate
geometric route under the operational definition.

**Next:** Work A001 on the smallest ordinary CM curves: enumerate natural
point-to-ideal assignments, reject those that fail the homomorphism identity on
the full toy subgroup, and record the first structural obstruction.

## Session 2 - 2026-07-22

**Goal:** Resolve the natural CM/class-group branch of A001 as far as possible:
test annihilator ideals and kernel-isogeny classes, prove the endomorphism-order
size obstruction for cryptographic-size prime subgroups, and determine whether
ray class groups preserve enough point orientation to survive.

**Prediction (written before new experiments):** Annihilator ideals and
isogenies defined by $\langle P\rangle$ will be constant on every nonzero
multiple of $P$ and therefore cannot be injective for $r>2$. The class group of
the curve's own CM order should also be too small to contain an order-$r$
element when $r=\Theta(q)$. Ray class groups modulo $r$ will be prime-to-$r$
when $r$ is unramified; modulus $r^2$ may contain additive principal units but
will leave the evaluator problem rather than produce a natural point map.

**Positive result criterion:** A candidate produces $r$ distinct target values,
passes the homomorphism identity on a complete toy subgroup, and has a checked
subexponential target algorithm.

**Negative result criterion:** A proof shows the candidate factors through the
unoriented subgroup $\langle P\rangle$, the target order is not divisible by
$r$, or exhaustive evaluation finds a collision or homomorphism failure.

**Did:**

- Added `code/probe_cm_class_targets.py` and five regression tests for
  ordinary $j=1728$ CM eigenlines, annihilators, cyclic kernels, canonical
  Velu quotients, ray class orders, principal units, level-lift fibres, and the
  explicit class-number threshold.
- Split A001 into three dead natural branches: A003 for annihilator/kernel
  labels, A004 for ray principal units and oriented levels, and A005/A006 for
  local and global arithmetic class-pairing specializations.
- Checked primary or authoritative sources for the CM ideal action, ray class
  exact sequence, ring and analytic class-number formulas, arithmetic class
  pairings, and explicit number-field torsion bounds.

**Found:**

- [PROVED] For every nonzero $n\bmod r$,
  $\operatorname{Ann}_R(nP)=\operatorname{Ann}_R(P)$ and
  $\langle nP\rangle=\langle P\rangle$; annihilator, kernel, and quotient
  labels therefore cannot be injective homomorphisms.
- [EMPIRICAL: 8 ordinary j=1728 curves, 13 <= p <= 421, 5 <= r <= 113]
  Exhausting all 368 nonzero points produced exactly one CM eigenvalue,
  annihilator label, cyclic kernel, and canonical Velu quotient per subgroup;
  see `data/probe_cm_class_targets_full_20260722.csv`.
- [PROVED] The ring and analytic class-number formulas plus the elementary
  bound $|L(1,\chi)|\le\log|d|+2$ give
  $h(\operatorname{End}(E))\le(6/\pi)\sqrt q(\log(4q)+2)^2$.
- [PROVED] For $q\ge2^{21}$ and $r\ge q/2$, the last bound is below $r$, so
  the curve's own endomorphism class group cannot contain the source image.
- [PROVED] For $\mathbb Q(i)$, the ray class group modulo $r$ is prime to
  $r$; modulo $r^2$ its principal units linearize, but they move the $r$ level
  lifts above one source point rather than the $r$ source points.
- [CITED] Buell--Call (2016) give genuine point-to-class homomorphisms over
  number fields and relate them to Weil descent; direct finite/local
  specialization has trivial Picard target.
- [CITED] Parent's 1999 bound forces degree
  $d>(r/12480)^{1/7}$ for a number field carrying a rational order-$r$ point,
  which makes standard dense global lifts exponential in $\log r$.
- [EMPIRICAL: final local verification on 2026-07-22] All 63 shared tests and
  7 P1.5 tests passed, bytecode compilation succeeded, both smoke scripts
  completed together in 1.303 seconds, the full CM CSV has 8 rows, and no
  unresolved verification marker remains in P1.5.

**Prediction vs. outcome:** Matched. The annihilator and kernel constructions
were constant, the ordinary class group was too small in the large-prime
regime, and modulus $r^2$ exposed easy principal units without a source
evaluator. The stronger outcome is that standard level structure explains the
failure geometrically, and Parent's theorem closes standard global lifts.

**Did not work:** Annihilator ideals, cyclic-kernel quotients, modulus-$r$ ray
classes, modulus-$r^2$ level rescaling, finite/local arithmetic class pairings,
and standard dense global torsion lifts each fail for a different explicit
reason recorded in A003--A006.

**Changed my mind about:** Point-to-class-group homomorphisms do exist in
arithmetic geometry, so their mere existence is not the right obstruction.
The decisive finite-field questions are whether a nontrivial global class
target survives specialization, whether the lift fits the full input budget,
and whether its action follows point addition rather than level rescaling.

**Next:** Work SG-14: either find a finite-field point-to-class formula outside
the four excluded natural branches, or state a restricted oracle model for CM,
ideal, ray, and coordinate operations in which a lower bound is provable.

## Session 3 - 2026-07-22

**Goal:** Complete SG-14 by defining a generic-source transfer model, proving
that no package with a subexponential target DLP can exist in that model, and
locating exactly which representation-specific operations let anomalous,
pairing, and Weil-descent transfers escape.

**Prediction (written before the literature check):** Composing an injective
homomorphic evaluator with its subexponential target DLP algorithm will solve
the generic source DLP using $r^{o(1)}$ source-oracle queries, contradicting
the $\Omega(\sqrt r)$ generic lower bound. The result will classify every
generic-source candidate at once but will not rule out coordinate-sensitive
maps.

**Positive result criterion:** State the source encoding, setup, randomness,
success probability, and query accounting precisely enough that the composed
DLP algorithm falls under a checked published lower bound, then give an
explicit escape clause for every known transfer.

**Negative result criterion:** The published lower bound does not allow the
evaluator's auxiliary computation or preprocessing, or the transfer
definition permits a cross-representation oracle not captured by the model;
in that case narrow the theorem rather than claiming a generic impossibility.

**Did:**

- Defined a classical generic-source transfer model with random injective
  encodings, counted setup/evaluator source queries, explicit success, and no
  encoding-dependent cross-representation advice.
- Split the coordinate-sensitive residual into A008--A013: low-degree affine
  maps, shallow rational circuits, finitely branched affine maps, proper
  targets, piecewise proper targets, and mixed algebraic targets.
- Checked Shoup's primary paper metadata, Miller's republished
  straight-line-program account, the Stacks proper-target extension lemma, and
  Milne's rigidity result for zero-preserving maps of abelian varieties.

**Found:**

- [CITED] Shoup's 1997 random-encoding lower bound makes a prime-order generic
  DLP algorithm with $m$ source queries succeed with probability only
  $O(m^2/r)$.
- [PROVED] Composing a generic-source evaluator with its target DLP and
  truncating expected queries gives $m=r^{o(1)}$ with fixed success, a
  contradiction.  Every qualifying transfer must use a
  representation-specific source operation.
- [PROVED] If a rational map into an affine algebraic group is homomorphic on
  the order-$r$ subgroup and its common pole degree is $D<r/2$, its
  homomorphism defect vanishes globally and the map is trivial.
- [PROVED] A branch-free rational circuit therefore has depth
  $d\ge\log_2r-\log_2(2MD_0)$, and a $B$-branch piecewise-rational evaluator
  satisfies $\max(1,D)B^3\ge r/4$.
- [CITED] Miller's 1986/2024 account explains the matching escape: a
  $\Theta(\log r)$ straight-line program compactly represents a rational
  pairing function whose expanded degree is $\Theta(r)$.
- [PROVED] A rational evaluator into a smooth proper algebraic group extends
  globally.  Even with fewer than $r$ rational branches, two source points in
  one branch force the entire subgroup map to be the restriction of one
  global homomorphism, with trivial or elliptic-isogenous image.
- [PROVED] Chevalley decomposition reduces a single rational mixed-target map
  to its global abelian quotient and an affine-kernel homomorphism defect.  If
  the defect pole degree is below $r$ in the controlled fibres, the whole map
  is global and again has trivial or elliptic-isogenous image.
- [EMPIRICAL: final local verification on 2026-07-22] All 69 shared tests and
  7 P1.5 tests passed, bytecode compilation succeeded, both smoke experiments
  recovered every fixed logarithm, the trailing-whitespace audit passed, and
  P1.5 contains zero unresolved verification markers.

**Prediction vs. outcome:** Matched and strengthened.  The generic
composition did contradict Shoup exactly after query truncation.  The
representation-specific escape audit then yielded quantitative rational
degree, branch, and depth bounds plus a complete proper-target reduction.

**Did not work:** Generic class/ideal arithmetic, affine rational degree below
$r/2$, sublinear-depth rational circuits, polynomially many low-degree affine
branches, and fewer than $r$ proper rational branches all fail for explicit
reasons in A007--A013.

**Changed my mind about:** Coordinate access is necessary but not sufficient
for a new affine transfer.  The decisive resource is enough geometric degree,
branch complexity, or non-rational structure to cross an essentially
linear-in-$\log r$ boundary.  Proper targets are even more rigid: polynomially
many rational pieces collapse to one global elliptic-isogenous map.

**Next:** Continue A001 only in the genuine residual class: specify one
high-degree or non-rational coordinate/lift/valuation interface for a succinct
point-to-class evaluator, then either construct the homomorphism or prove a
lower bound for that exact interface.

## Session 4 - 2026-07-22

**Goal:** Push Q004 beyond the generic/rational lower bounds by classifying
class-group targets according to their base - finite/local rings, global
function fields, and number fields - and reduce the last succinct
cross-characteristic evaluator to an exact computational problem.

**Prediction (written before the literature search):** Finite and local bases
will have trivial Picard targets; global function-field class groups will be
Jacobians and hence fall under the proper-target classification; standard
number-field lifts will remain excluded by A006.  The only survivor will be a
direct bit/coordinate-to-ideal algorithm for a separately constructed number
field order.  Its evaluation complexity will be sandwiched between source
ECDLP and target class-group DLP, so an unconditional exclusion will require a
new concrete-coordinate lower bound rather than more CM size arguments.

**Positive result criterion:** Exhibit one uniform family of orders, known
order-$r$ ideal classes, and a polynomial-time coordinate evaluator that passes
the homomorphism law and nonzero-image test, with all setup and target DLP costs
inside SG-01.

**Negative result criterion:** Prove that an entire base category reduces to a
previously classified target, or state a two-way reduction showing exactly
which unresolved evaluator problem remains and why the existing lower bounds
do not cover it.

**Did:**

- Split A001 into A014--A022, covering class-target bases, evaluator
  reductions, discriminant budgets, the Buell residue-coordinate formula,
  checked literature, prescribed-order targets, and the ray evaluator.
- Added `code/probe_buell_reduction.py` with three tests and two CSVs, and
  `code/probe_exact_order_targets.py` with three tests and two CSVs.
- Checked primary or authoritative sources for Picard groups of finite rings,
  function-field class groups, Buell--Soleng point-to-class constructions,
  modern class-pairing specializations, and prescribed-order imaginary
  quadratic class groups.
- Updated P1.5/Q004 with an explicit positive and negative closure criterion.

**Found:**

- [PROVED] Finite and local bases have trivial Picard groups, while a pointed
  global function-field class group is a Jacobian rational-point group; a
  genuinely distinct class target must be a global number-field order.
- [PROVED] Evaluation and source DLP are polynomial-time equivalent given a
  target-DLP oracle.  A polynomial evaluator plus an $\exp(o(\log r))$ target
  algorithm is exactly a subexponential source-DLP reduction, not a
  contradiction to a known unrestricted lower bound.
- [PROVED] For discriminant bit length $B$ and
  $n=\lceil\log_2r\rceil$, the checked Hafner--McCurley route requires
  $2n-O(\log n)\le B=o(n^2/\log n)$.
- [CITED] All checked Buell, Soleng, Buell--Call, Gillibert, and
  Blum--Choi--Hoey--Iskander--Lakein--Martinez point-to-class maps use
  characteristic-zero rational or algebraic points.
- [EMPIRICAL: bounded primary-source search on 2026-07-22] No checked source
  supplied a direct $E(\mathbb F_q)[r]$-to-fixed-number-field-class
  homomorphism; this is a bounded search result, not a nonexistence theorem.
- [PROVED] Canonical integer representatives in the Buell formula produce
  discriminant $\mathcal D+k_Qp$, so different source points generally land
  in different quadratic orders rather than one class group.
- [EMPIRICAL: 10 nonsingular reductions, $23\le p\le59$, $13\le r\le37$,
  218 nonzero points] All 218 lifted discriminants were distinct, only two
  equalled the model discriminant, every discrepancy was divisible by $p$,
  195 were negative, and 199 form triples were primitive.
- [PROVED] For every prime $r\ge3$, the ideal
  $(2,(1+\sqrt{1-4\cdot2^r})/2)$ has exact class order $r$, but its
  discriminant has $\Theta(r)$ bits and violates SG-01.
- [EMPIRICAL: every negative order discriminant with
  $|\Delta|\le200000$, 13 primes $3\le r\le43$] Each least discriminant with
  $r\mid h(\Delta)$ had $h(\Delta)=r$ and
  $0.684711\le|\Delta|/r^2\le2.555556$; each recorded nonprincipal reduced
  form therefore has exact order $r$.
- [PROVED] The last census is nonuniform: exhaustive class-number search does
  not give a polynomial-time growing-family target constructor.
- [EMPIRICAL: bounded prescribed-order primary-source search on 2026-07-22]
  Checked exact-order theorems use $n$-th-power discriminant families or
  fixed-$n$ ineffective thresholds; no checked theorem supplied the uniform
  polynomial-bit constructor required by SG-01.
- [PROVED] Any nonzero evaluator into the modulus-$r^2$ Gaussian
  principal-unit target immediately reveals the source scalar through
  $1+rz\mapsto z\bmod r$.  Ray evaluation and source DLP are polynomial-time
  equivalent, so this easy target has no intermediate subexponential regime.
- [EMPIRICAL: final local verification on 2026-07-22] Python 3.13.4 was
  available while SageMath, PARI/GP, Singular, and msolve were unavailable;
  all 70 shared and 13 P1.5 tests passed, bytecode compilation succeeded, all
  four smoke scripts completed, the full exact-target census took 2.72
  seconds, the trailing-whitespace audit passed, and P1.5 contains zero
  unresolved verification markers.

**Prediction vs. outcome:** Matched and strengthened.  The target-base
taxonomy and evaluator sandwich left the predicted cross-characteristic
ordinary-class evaluator.  The stronger outcome separates two additional
issues: explicit prescribed-order targets can be either provably oversized or
small but nonuniform, and the ray principal-unit fallback is already
polynomially equivalent to source DLP.

**Did not work:** The direct Buell residue-coordinate formula failed because
its discriminant varied by multiples of $p$.  The self-certifying exact-order
target had exponential input length.  The small-target census found excellent
toy instances but only by exhaustive search.  Bounded literature searches
found no direct finite-field evaluator or uniform succinct prescribed-order
constructor.  Two initially selected Buell fixtures were singular and were
replaced by nonsingular cases; the new census test initially lacked the
repository import path and was repaired before the final run.

**Changed my mind about:** The ordinary target and the evaluator must be
treated as separate construction problems.  Small exact-order class targets
exist throughout the toy range, but this does not make them uniform; conversely
the uniform ray target is too transparent to provide a merely subexponential
reduction.  The main residual is now specifically an ordinary number-field
class target with a nontransparent target DLP and a direct
cross-characteristic evaluator.

**Next:** Work SG-32 first.  Fix one concrete ordinary-class output encoding
and one allowed coordinate/lift/valuation instruction set, then either build a
nonzero evaluator inside the SG-25 target window or prove a lower bound for
that exact program model.  SG-30 remains the separate prescribed-order target
construction task.

## Session 5 - 2026-07-23

**Goal:** Reconstruct and adversarially audit A008--A013, decide whether they
form a correct nontrivial restricted classification, and replace the scattered
claims by one externally reviewable theorem package.

**Prediction:** The one-branch affine and proper arguments would survive after
base-change and specialization cleanup, while the computational corollary
would need a narrower explicit model.  The \(B^3\) branch exponent looked like
a coloring artifact and might improve.

**Positive result criterion:** Every zero count has an intrinsic pole bound,
every proper/mixed argument handles components and descent, adversarial branch
sets are covered, and the circuit statement names a model that actually
implies a degree bound.

**Negative result criterion:** A constant/translation/disconnected-target,
vertical-denominator, characteristic, or branch-partition counterexample
survives the stated hypotheses; in that case replace the claim rather than
strengthening it silently.

**Did:**

- Read all P1.5 core files, A007--A016, A018, relevant references, every P1.5
  code file, and every P1.5 test.
- Reproved the affine theorem using one generator and translation invariance
  of the least common pole divisor, avoiding an unnecessary second
  specialization.
- Replaced the triple-color branch proof by a largest-branch
  ordered-difference argument.
- Restated proper rigidity over a perfect base, with explicit handling of
  disconnected and noncommutative targets.
- Restated the Chevalley defect theorem with the exact specialized and generic
  fibre pole bounds used by the proof and explicit descent.
- Defined a rational decision-tree evaluator and separated algebraic depth
  from general polynomial-time bit complexity.
- Performed a focused primary-literature search around interpolation and zero
  estimates on algebraic groups, proper-map rigidity, Chevalley decomposition,
  and algebraic computation trees.
- Wrote RATIONAL_TRANSFER_REVIEW.md and added an exhaustive finite
  combinatorial falsification certificate.

**Found:**

- [PROVED] A rational affine subgroup homomorphism of common pole degree
  \(D<r/2\) is the identity.  The proof works in every characteristic, but the
  degree is relative to a fixed faithful representation over \(\bar k\).
- [PROVED] For \(B\) arbitrary nonempty affine branches,
  \[
  \left\lceil\frac rB\right\rceil
  \left(\left\lceil\frac rB\right\rceil-1\right)\le2D(r-1).
  \]
  Hence \(\max(1,D)B^2\ge r/4\).  The previous \(B^3\) proof is correct but
  strictly weaker.
- [PROVED] In the rational decision-tree model the circuit corollary is
  \(d+2b\ge\log_2r-\log_2(4MD_0)\).  This is not a lower bound against
  arbitrary polynomial-time evaluators, and linear depth remains polynomial.
- [PROVED] A pointed rational map from \(E\) to a smooth proper algebraic group
  is global.  With fewer than \(r\) rational branches, any subgroup
  homomorphism equals one global homomorphism on \(C\), including for
  disconnected/noncommutative targets.
- [PROVED] The mixed Chevalley/cocycle theorem is valid under explicit
  fibrewise pole assumptions.  A generic displayed bidegree alone is
  insufficient to control vertical specialization.
- [PROVED] No exceptional-characteristic or purely inseparable counterexample
  occurs.  Genuine out-of-scope counterexamples arise from non-faithful
  representations, maps defined only on \(C\), \(r\) singleton proper
  branches, or programs with no controlled rational realization.
- [EMPIRICAL: bounded primary-source search, 2026-07-23] The closest checked
  prior art is Masser/Fischler/Fischler--Nakamaye interpolation on commutative
  algebraic groups, Gomez-Perez--Shparlinski on rational-function values in
  finite-field subgroups, Miller on short curve-function programs, and Ben-Or
  on algebraic computation trees.  No checked source states the same
  prime-subgroup defect, \(B^2\) branch, or proper-branch collapse theorem.
  This is not a certified novelty claim.
- [EMPIRICAL: final verification on 2026-07-23] All 70 shared and 16 P1.5
  tests passed, bytecode compilation succeeded, all four existing smoke
  drivers and the new certificate completed, and the edited-file trailing
  whitespace audit passed.

**Prediction vs. outcome:** The core affine/proper/mixed arguments survived
with explicit hypotheses.  The branch exponent improved from \(3\) to \(2\),
and the main correction was interpretive: polynomial time is not itself tied
to low geometric degree or sublinear algebraic depth.

**Classification status:** P1.5 now contains a repository-original synthesis
of restricted classification statements. The proper-target part is largely
standard rigidity, and the quantitative affine mechanism requires the A023
prior-art reconciliation. The package is neither an unrestricted solution nor
a certified literature novelty claim.

**Next:** Return to SG-32's non-rational coordinate/lift/valuation evaluator
model.  Do not apply the rational circuit theorem to that residual without an
explicit reduction to the audited decision-tree model.

## Session 6 - 2026-07-23

**Goal:** Reconcile the rational-transfer package with the missed
cryptographic interpolation and efficiently computable-homomorphism
literature before doing any further construction work, then resume SG-32 in
one exact non-rational evaluator model while leaving SG-30 separate.

**Prediction:** Coppersmith--Shparlinski would recover the quadratic
arbitrary-subset overlap scale but not the elliptic-source/arbitrary-target
theorems. Character-sum refinements would need structure absent from an
adversarial branch partition. A Verheul-style consequence would require
pairing structure unavailable in an ordinary reduced-form target, so SG-32
would need a model-internal lower bound.

**Positive result criterion:** A023 gives one proof-or-citation verdict for
all five synthesis items and directly answers both the \(B^2\) and
character-sum questions. Only after that audit, SG-32 fixes one canonical
ordinary output and finite lift/valuation instruction set and proves either a
nonzero evaluator or a lower bound in exactly that model.

**Negative result criterion:** A checked interpolation theorem derives the
full P1.5 statement or improves the worst-case exponent, requiring the
repository claims to be withdrawn; or the SG-32 interface cannot support a
sound nontrivial theorem without implicitly solving SG-30.

**Did:**

- Added seven P1.5 reference records and matching bibliography/BibTeX entries
  for Coppersmith--Shparlinski, Lange--Winterhof, Kiltz--Winterhof,
  Winterhof/Meidl--Winterhof, Verheul, Moody, and Koblitz--Menezes.
- Corrected the requested Meidl--Winterhof attribution: the discrete-logarithm
  interpolation paper is sole-authored by Winterhof, while the actual
  Meidl--Winterhof paper concerns a polynomial Diffie--Hellman
  representation.
- Wrote A023, reconciled Section 10, replaced novelty-adjacent wording by
  repository-original synthesis, and recorded the SG-14 and SG-23 conceptual
  overlaps.
- After A023 was complete, fixed A024's canonical reduced-form output and VFB
  instruction set, including exact coordinate lifts, integer arithmetic,
  valuations, comparisons, and fixed-factor-base target operations.
- Checked the Verheul/Moody pairing-and-distortion template before proving a
  model-internal transcript lower bound. SG-30 was not started.

**Found:**

- [CITED] Coppersmith--Shparlinski Theorem 1 proves
  \[
  d\ge |S|(|S|-1)/(2(p-2))
  \]
  for a polynomial computing discrete logarithms on an arbitrary subset.
  This is direct prior art for the quadratic-overlap mechanism and recovers
  \(D_+B^2=\Omega(r)\) in its scalar finite-field specialization.
- [PROVED] The checked interpolation papers do not state the elliptic-source,
  arbitrary faithfully represented affine-target result, nor the proper or
  mixed-target theorems. All five requested comparison verdicts are therefore
  (b), with the scalar scale and proof patterns explicitly credited.
- [PROVED] The checked character-sum improvements require dense, random, or
  otherwise structured sample sets. For an arbitrary branch the universal
  identity remains
  \(\sum_{t\ne0}|S\cap(S-t)|=|S|(|S|-1)\), so no improvement from \(B^2\)
  toward \(B\) follows.
- [PROVED] A024's VFB theorem states that a nonzero evaluator with \(C\)
  comparisons and valuation-operand bit bounds \(h_j\) must satisfy
  \[
  C+\sum_j\log_2(h_j+1)\ge\log_2r.
  \]
  Thus polynomial-height operands and \(C=o(\log r)\) require
  \(\Omega(\log r/\log\log r)\) valuation observations.
- [PROVED] Verheul/Moody would give a conditional Diffie--Hellman consequence
  if the ordinary target supplied an efficient pairing, distortion map, and
  tractable paired-target logarithm. No checked reduced-form construction has
  that package, so the template is not an unconditional lower bound here.
- [PROVED] A024 completes SG-32 only at the requested one-model scope. Its
  bound is compatible with polynomial time and excludes neither
  polynomial-length VFB programs nor direct raw-coordinate form synthesis.
  P1.5/Q004 remains open.
- [EMPIRICAL: final verification on 2026-07-23] All 70 shared and 16 P1.5
  tests passed, bytecode compilation succeeded, and the edited-file control
  character, unresolved-marker, and trailing-whitespace audits passed.

**Prediction vs. outcome:** Matched. The closest literature materially
narrows the novelty wording without deriving the repository's full theorem
statements. The Verheul/Moody template clarified the missing target structure,
and the exact VFB boundary supported a clean information-transcript lower
bound without entering SG-30.

**Next:** Keep SG-30 separate and untouched. If evaluator work continues,
formalize the direct raw-coordinate MAKEFORM-style extension excluded by VFB;
its fixed-discriminant and homomorphism invariants, rather than generic or
bounded-degree rational arguments, are the next unresolved issue.

## Session 7 - 2026-07-23

**Goal:** Finish Q004 under its recorded positive or negative closure criterion,
without conflating it with the stronger target-only SG-30 problem or claiming
that a repackaging of a known transfer is a new mechanism.

**Prediction:** The missing MAKEFORM invariant might be supplied by a standard
exact sequence rather than by a new point-to-class pairing. In the
embedding-degree-two Gaussian setting, the conductor quotient for
\(\mathbb Z+p\mathbb Z[i]\) should turn projective finite-field residues into
ordinary ring classes; the decisive tests are injectivity on \(\mu_r\), a
fixed-discriminant canonical form, and an explicit target-logarithm route.

**Positive result criterion:** Give an infinite family of polynomial-length
instances, one fixed ordinary class group per instance, a uniform evaluator
from ordinary point encodings, complete homomorphism and injectivity proofs,
and an \(\exp(o(\log r))\) target DLP including instance precomputation.

**Negative result criterion:** If the conductor quotient kills the order-
\(r\) pairing image, the form coefficients cannot be canonicalized in
polynomial time, or target forms cannot be converted to a qualifying DLP, close
the exact model negatively and leave Q004 open outside it.

**Did:**

- Defined \(\mathcal O_p=\mathbb Z+p\mathbb Z[i]\) for
  \(p\equiv3\pmod4\) and specialized Conrad's conductor exact sequence.
- Composed its quotient map with the nondegenerate degree-two pairing on
  \(E_p:y^2=x^3+x\), using \(\psi(x,y)=(-x,iy)\).
- Derived the direct fixed-discriminant output
  \((1+t^2,2pt,p^2)\), followed by ordinary positive-form reduction.
- Proved a Gaussian-gcd conversion from reduced target forms back to the same
  finite-field torus and preserved logs by exponent \(-4\bmod r\).
- Used CRT plus Linnik--Xylouris to obtain an infinite family with
  \(\log p=O(\log r)\), keeping SG-30 untouched.
- Added A025, its implementation and four regression tests; synchronized
  NOTES, STATE, HANDOFF, SUBGOALS, OPEN_QUESTIONS, PROBLEM, A001, the rational
  review postscript, references, bibliography, paper source, taxonomy figure,
  and the regenerated PDF.

**Found:**

- [PROVED] The exact sequence gives
  \[
  \operatorname{Pic}(\mathcal O_p)\cong
  \mathbb F_{p^2}^{\times}/
  (\mathbb F_p^{\times}\langle i\rangle),
  \qquad h(-4p^2)=(p+1)/2.
  \]
- [PROVED] Its kernel has order \(2(p-1)\), so it meets the odd order-
  \(r\) pairing image trivially when \(r\mid p+1\).
- [PROVED] For a projective pairing residue \(1+ti\), contraction is
  \([1+t^2,-pt+pi]\), represented by the primitive form
  \((1+t^2,2pt,p^2)\) of discriminant \(-4p^2\).
- [PROVED] Extending a reduced ideal to \(\mathbb Z[i]\), taking a Gaussian
  gcd \(\gamma\), and returning
  \((\gamma\bmod p)^{2(p-1)}\) is well defined and acts by
  \(-4\bmod r\) on the transfer image.
- [PROVED] The target DLP therefore reduces to the same degree-two finite-field
  DLP accepted for MOV/Frey--Ruck; independently, the stated conditional
  Hafner--McCurley route also fits the SG-25 window because
  \(\log|\Delta|=\Theta(\log r)\).
- [PROVED] Q004 is closed positively, but A025 is not a structurally new
  transfer: it factors through the known pairing and efficiently returns to
  that same torus. A004's ray-principal-unit negative result remains intact.
- [EMPIRICAL: complete \(p=43,211,331\) class groups] The A025 driver enumerated
  22, 106, and 166 reduced classes, obtained injective images of sizes 11, 53,
  and 83, and recovered every seeded logarithm.
- [EMPIRICAL: final verification on 2026-07-23] All 70 shared and 20 P1.5 tests
  passed, bytecode compilation succeeded, and the source control-character,
  unresolved-marker, trailing-whitespace, and bibliography-brace audits passed.
  Typst 0.14.2 rebuilt a 17-page PDF; raster inspection found no clipping,
  overlap, broken table, or unreadable formula on the updated pages.

**Prediction vs. outcome:** Matched, with a stronger positive outcome than the
VFB lower-bound path suggested. The conductor exact sequence supplies the
previously missing homomorphism invariant and canonical MAKEFORM instruction,
but it does so only after the known pairing has exposed the projective residue.

**Next:** Treat Q004 as closed. Keep SG-30 separate and unchecked; it asks for
a prescribed-order ordinary target from arbitrary \(r\), which A025 neither
needs nor supplies. Any future unrestricted-classification work must also keep
the pairing-derived A025 family distinct from a genuinely new mechanism.

## Session 8 - 2026-07-23

**Goal:** Reopen Q004 at the user's novelty standard, reject any result that
is only a repackaging or a known conductor exact sequence, and seek a theorem
that applies beyond A024's VFB evaluator model. Keep SG-30 untouched.

**Prediction:** The effective inverse from ordinary reduced forms to a
conductor residue might turn the kernel/maximal-order dichotomy into a broad
new factorization theorem. If that computation was already in the
nonmaximal-order cryptography literature, novelty would have to come from a
source-side restriction rather than the target exact sequence.

**Did:**

- Implemented the all-odd-conductor Gaussian inverse: random conductor-coprime
  shearing, Gaussian extension gcd, the conductor-\(p^2\) wild
  principal-unit forms, and exact scalar recovery.
- Tested every wild source scalar at \(p=101,211,401\), all 44 tame
  projective residues at conductor 43, small complete class-number fixtures,
  and the Hasse trace-two arithmetic implication.
- Audited Kopp--Lagarias, Hühnlein--Takagi, and
  Castagnos--Laguillaumie against the exact candidate theorem.
- Rejected A026's computational novelty claim after locating the general
  effective conductor-kernel isomorphism and finite-field DLP reduction in
  prior art.
- Proved A027's intrinsic-conductor source theorem for arbitrary evaluators,
  with no restriction on coordinate access, lifts, valuations, branches, or
  direct form synthesis.

**Found:**

- [CITED] Hühnlein--Takagi (ASIACRYPT 1999) already reduce DLP in totally
  nonmaximal class-number-one imaginary quadratic orders to DLP in
  \(\mathbb F_\ell^\times\) or \(\mathbb F_{\ell^2}^\times\).
- [CITED] Castagnos--Laguillaumie (EUROCRYPT 2009), Lemma 1, give the
  effective conductor-kernel isomorphism for general conductor and describe
  its inverse from a reduced kernel ideal. A026 is therefore a control.
- [PROVED] Let \(E/\mathbb F_p\) be ordinary, let \(P\) have prime order
  \(r\ne p\), let \(K=\operatorname{End}(E)\otimes\mathbb Q\), and assume
  \(r>h(\mathcal O_K)\) and \(r>2\sqrt p+2\). For any target order in \(K\)
  with conductor supported on \(\{p,r\}\), a nonzero transfer either has an
  \(r\)-local image with an explicit \(\mathbb F_r\) logarithm or a
  \(p\)-local image.
- [PROVED] In the second branch, ordinary splitting gives \(r\mid p-1\).
  Since \(r\mid p+1-t\), Hasse forces \(t=2\). Also
  \(r^2>\#E(\mathbb F_p)\), so Frey--Rück gives the known embedding-degree-one
  multiplicative reduction.
- [PROVED] A still-genuine same-CM-field counterexample needs an external
  conductor prime \(\ell\) with
  \(r\mid\ell-\chi_K(\ell)\): \(\ell\ge2r+1\) when split and
  \(\ell\ge2r-1\) when inert. A varying/unrelated maximal-order image is the
  other residual.
- [EMPIRICAL: final A026/A027 verification] All 25 P1.5 tests pass; the new
  driver has five dedicated tests and its smoke/full profiles recover every
  recorded scalar.

**Prediction vs. outcome:** The first prediction was falsified by direct
prior art, and the falsification was productive. The surviving theorem is not
the known target-kernel isomorphism but a source-side Hasse collapse that
applies to all evaluator implementations in the intrinsic-conductor scope.

**Next:** Do not claim unrestricted Q004 complete. Attack the exact A027
residual: either construct or exclude the external-prime
cross-characteristic character, or control the varying/unrelated
maximal-order component. Do not start SG-30.

## Session 9 - 2026-07-23

**Goal:** Complete novelty-grade Q004 with a genuinely broader theorem, not
another positive repackaging, while leaving SG-30 untouched.

**Prediction:** The external-conductor and maximal-order residuals might both
be characters of classical residue objects. The dangerous points were
whether maximal class torsion admits an efficiently evaluable separating
power-residue character, whether its principal generator can be retained
compactly, and whether a short separating prime can be found at the accepted
ERH/GRH complexity.

**Did:**

- Identified the maximal projection
  \([\mathfrak a]\mapsto\alpha K^{\times r}\),
  \(\mathfrak a^r=(\alpha)\), as the classical virtual-unit/Kummer map.
- Proved it is canonical for imaginary quadratic \(K\) and prime \(r\ge5\)
  because the unit group has order dividing six.
- Proved unconditional separation by a split-prime power-residue character
  using restriction/corestriction and Chebotarev.
- Combined binary ideal powering, relative-generator reduction, and a compact
  straight-line product to evaluate the character without expanding
  \(\alpha\).
- Bounded the normal Kummer closure and used effective Chebotarev to obtain
  expected-polynomial short-prime setup under GRH.
- Combined this maximal branch with the known effective conductor inverse to
  prove the evaluator-independent target factorization A028.4.
- Added five primary-source audit records, the A028 probe, four regression
  tests, and an infinite-family full CSV.

**Found:**

- [PROVED] Every exact order-\(r\) class in an explicit
  imaginary-quadratic order is exposed either in a conductor residue factor
  or by an injective maximal Kummer character
  \(\alpha^{(q-1)/r}\bmod\mathfrak q\).
- [PROVED] Once \(q\) is supplied, character evaluation is deterministic
  polynomial time for arbitrary reduced-form outputs.
- [CONDITIONAL: GRH] A separating \(q\) has
  \(O(\log r+\log(\log|D_K|+2))\) bits and is found by a Las Vegas
  expected-polynomial search.
- [PROVED] Thus an ordinary quadratic class target cannot be an independent
  third transfer endpoint: every source evaluator post-composes to a
  finite/local residue character. The theorem does not assert that the
  source evaluator cannot exist or that the resulting source character is
  MOV/Frey--Rück.
- [CITED] Virtual units, Kummer pairing, effective Chebotarev, and compact
  ideal arithmetic are prior art. The complete conductor/maximal
  computational dichotomy and Q004 application are the
  repository-original synthesis.
- [EMPIRICAL: \(r=3,\ldots,31\), ten primes] The A019 exact-order family
  produced a nontrivial character in every tested case and recovered every
  scalar.
- [CITED] Lim (2016) supplies the rigorous maximal-branch infinitude:
  infinitely many imaginary quadratic fields have an exact order-\(r\)
  maximal ideal class for every fixed odd prime \(r\). A019 is retained only
  as the explicit ten-case regression family because its order discriminant
  is not proved fundamental for every \(r\).
- [EMPIRICAL: final verification] All 99 library and P1.5 tests pass, the
  ten-row full Kummer probe regenerates deterministically, Python bytecode
  compilation succeeds, and the final 20-page paper compiles and passes
  rendered-page inspection.

**Prediction vs. outcome:** Matched. The decisive discovery is negative and
structural: the class-group layer always has a removable residue character.
The only analytic caveat is the same ERH/GRH convention already used for the
rigorous class-group target route.

**Next:** Preserve A028 and its explicit GRH boundary. Keep SG-30 unchecked;
it remains a stronger target-only prescribed-order construction problem and
is not needed for the Q004 factorization.

## Session 10 - 2026-07-23

**Goal:** Solve the separate SG-30 uniform succinct prescribed-order target
problem.

**Prediction:** The maximal-order prescribed-torsion literature might be
unnecessarily restrictive because SG-30 permits nonmaximal imaginary
quadratic orders. The conductor-\(r^2\) wild principal-unit line isolated in
A026 was the first candidate to test.

**Did:**

- Fixed the field \(K=\mathbb Q(i)\) and order
  \(\mathcal O_r=\mathbb Z+r^2\mathbb Z[i]\) for arbitrary odd prime \(r\).
- Proved that \(1+ri\bmod r^2\) has exact order \(r\) in the conductor
  quotient modulo rational and Gaussian units.
- Contracted its principal Gaussian ideal to obtain the primitive form
  \([1+r^2,2r^3,r^4]\).
- Found and proved the two-step closed reduction
  \[
  [1+r^2,2r^3,r^4]\sim[r^2,2r,r^2+1].
  \]
- Audited the discriminant \(-4r^4\) against SG-25 and obtained
  \(2+4\log_2r=\Theta(\log r)\) bits.
- Implemented the deterministic constructor, exact Gaussian residue
  certificate, and five dedicated regression tests.

**Found:**

- [PROVED] SG-30 has an unconditional positive solution for every odd prime
  \(r\).
- [PROVED] Construction and certification are deterministic polynomial time
  in \(\log r\); no auxiliary-prime search, class-number computation,
  factorization, or ERH/GRH assumption is used.
- [PROVED] The whole subgroup is
  \(a\mapsto[1+rai]\), and its target logarithm is the explicit additive map
  \(1+rai\mapsto a\bmod r\).
- [CITED] The conductor exact sequence, effective inverse, and wild
  principal-unit filtration are classical. The result is not a new Q004
  mechanism; the repository contribution is extracting their previously
  missed SG-30 consequence and giving the closed reduced form and complexity
  certificate.
- [EMPIRICAL: 15 primes \(3\le r\le10007\), discriminants at most 56 bits]
  Every target passes the exact-order, reduction, class-number, and SG-25
  checks. Complete class-group enumeration independently confirms
  \(r=3,5,7\).
- [EMPIRICAL: final verification] All 104 library and P1.5 tests pass, Python
  bytecode compilation succeeds, the 15-row A029 full CSV regenerates
  deterministically, and the final 21-page paper compiles and passes
  full rendered-page inspection.

**Prediction vs. outcome:** Matched. The hard-looking maximal prescribed
torsion problem was not the interface SG-30 actually stated. Once maximality
and source compatibility were removed, A026's wild conductor line gave a
uniform constructor immediately.

**Next:** Preserve the distinction: A029 closes target construction
unconditionally, while it supplies no source evaluator and therefore does
not alter A028's residue-factorization resolution of Q004.

## Session 11 - 2026-07-23

**Goal:** Stop treating SG-30 as the hard endpoint and attack the genuine
source-character problem left after A028.

**Prediction:** A029's explicit wild line should make its missing evaluator
equivalent to source DLP, while a faithful matrix representation might
classify same-characteristic affine endpoints without any rational-map
assumption. The dangerous residual would then be cross-characteristic
representation conversion.

**Did:**

- Proved A030: the A029 class group has a unique Sylow \(r\)-subgroup, and a
  polynomial-time nonzero evaluator into it exists if and only if source
  ECDLP is polynomial-time solvable.
- Proved A031 for an arbitrary evaluator into any affine algebraic group over
  \(\mathbb F_{p^e}\) with a faithful \(m\)-dimensional representation and
  \(em=(\log r)^{O(1)}\).
- In the \(r\ne p\) branch, used an exact-order eigenvalue, independently
  checked by the order formula for \(\operatorname{GL}_m\), to prove
  \(\operatorname{ord}_r(p)\le em\).
- In the \(r=p\) branch, constructed a dual functional on powers of
  \(N=M-I\) that extracts \(x\) from \(M^x\), while Hasse forces trace one.
- Combined A028 and A031 into A032's ordinary-class endpoint trichotomy.
- Added exact semisimple companion-matrix and conjugated-unipotent regression
  fixtures.
- Compiled the expanded 23-page paper and inspected every rendered page.

**Found:**

- [PROVED] SG-30 removes the target-order obstruction but cannot bypass
  source ECDLP; its evaluator is the hard problem itself.
- [PROVED] Every polynomial-dimensional same-characteristic affine endpoint,
  including disconnected and noncommutative targets and arbitrary evaluator
  implementations, is already anomalous or MOV/Frey--Rück.
- [PROVED] An ordinary class evaluator either solves ECDLP through an
  additive character, forces MOV through a same-characteristic multiplicative
  character, or yields
  \[
  \langle P\rangle\to\mu_r(\mathbb F_{\ell^d}),\qquad\ell\ne p.
  \]
- [OPEN] No construction or unconditional coordinate-aware lower bound
  closes the last cross-characteristic branch. This is SG-39 and the honest
  hard endpoint.
- [EMPIRICAL: final verification] All 107 library and P1.5 tests pass,
  Python bytecode compilation succeeds, and the 23-page paper passes full
  rendered-page inspection.

**Prediction vs. outcome:** Matched. The eigenvalue/nilpotent proof is
strictly broader than the rational evaluator package, but it does not justify
claiming the unrestricted problem solved.

**Next:** Attack SG-39 directly. Do not substitute another target-only
construction or a generic/rational lower bound already covered by A007--A013.

## Session 12 - 2026-07-23

**Goal:** Test the most plausible positive SG-39 shortcut: transport the
prime-order subgroup through a canonical, Hensel, CRT, Deuring, or global
torsion lift and specialize it in a different characteristic.

**Prediction:** Prime-to-\(p\) torsion should lift uniquely through a
same-prime nilpotent thickening, but that uniqueness should fail exactly when
the second fiber contains useful \(r\)-torsion. An exact global algebraic
bridge should then pay the known torsion field-of-definition degree.

**Did:**

- Proved A033.1: reduction gives an isomorphism on \(r\)-torsion through every
  nilpotent same-prime thickening when \(r\ne p\).
- Proved A033.2: homomorphic sections of
  \(C\times T\to C\), with \(C,T\simeq C_r\), are exactly the \(r\) graphs
  \(Q\mapsto(Q,\chi(Q))\); the \(r-1\) nonzero choices are the missing
  converters themselves.
- Proved A033.3 by applying Clark--Cook--Stankewicz and Lozano-Robledo:
  canonical/Deuring CM bridges and rational global torsion bridges require
  explicit number-field degree \(\Omega(r)=2^{\Omega(\log r)}\).
- Reconciled the result with Silverman's four lifting scenarios,
  Borger--Gurney canonical lifts, and Huang--Raskind signature calculus.
- Added a finite enumeration certificate for the unique coprime-kernel
  section, the \(r\) cross-prime sections, and their simply transitive shear
  action.

**Found:**

- [PROVED] Same-prime canonical lifting is easy precisely because the
  reduction kernel has no \(r\)-torsion; it only re-encodes the source group.
- [PROVED] A useful second characteristic destroys uniqueness. CRT does not
  construct a source character: choosing its nonzero section is equivalent
  to supplying that character.
- [PROVED] Dense explicit global torsion cannot repair the ambiguity within
  the polynomial input budget in the canonical/CM and rational-lift
  settings.
- [OPEN] A direct representation-dependent bit-level evaluator can avoid
  every global-lift hypothesis above. No construction or unconditional lower
  bound for that last case is proved.
- [EMPIRICAL: final verification] All 116 library and P1.5 tests pass,
  Python bytecode compilation succeeds, and the 24-page paper passes
  full rendered-page inspection, including the new theorem page.

**Prediction vs. outcome:** Matched. The standard lift-and-specialize route
is closed, but SG-39 remains open at a sharper computational boundary.

**Next:** Work only on the direct bit-level converter. Do not repackage a
canonical lift, CRT section, or global torsion point as a construction.

## Session 13 - 2026-07-23

**Goal:** Test the closest concrete bit-level SG-39 candidate after A033:
compute an EDS/division-polynomial or same-characteristic multiplicative
label, choose canonical integer representatives, and rebase them in a second
characteristic.

**Prediction:** Preserving the EDS recurrence should be incompatible with a
multiplicative character. Canonical residue rebasing should expose a
simultaneous-congruence obstruction not covered by the algebraic-lift theorem.

**Did:**

- Proved A034.1. If the least positive representatives of an order-\(r\)
  subgroup of \(\mathbb F_p^\times\) retained a nonzero labelled
  multiplication table modulo a distinct prime \(\ell\), their sum \(S\)
  would satisfy \(p\ell\mid S\), but
  \(0<S<rp<p\ell\).
- Proved A034.2. A character \(W_j=u^j\) violates the Ward EDS recurrence at
  \((m,n)=(2,3)\): its two right-hand monomials cancel while the left side is
  \(u^4\ne0\).
- Extended the subgroup-sum proof coordinatewise: canonical
  extension-field coefficient rebasing can be nonzero only when
  \(\ell<r\) and the coordinate dimension is at least
  \(\operatorname{ord}_r(\ell)\).
- Proved the exact scalar-label defect criterion:
  \(Q\mapsto L(Q)\bmod\ell\) is multiplicative exactly when \(\ell\) divides
  every integer defect \(L(Q+R)-L(Q)L(R)\).
- Reconciled the result with Lauter--Stange's point-computable perfectly
  periodic EDS label and Shipsey--Swart's same-characteristic MOV variant.
- Added the residue-rebasing probe, the Shipsey--Swart
  \((p,r,a)=(23,11,4)\) fixture, and exhaustive small-prime regression tests.

**Found:**

- [PROVED] A same-characteristic prime-field character cannot be turned into
  the missing converter by reducing its canonical scalar output modulo any
  distinct prime, even if the scalar is embedded into an extension field.
- [PROVED] An EDS/division-polynomial specialization that preserves the Ward
  recurrence cannot be a multiplicative character in the target.
- [OPEN] A program that emits several extension-field coordinates and uses
  nonlinear bit/carry mixing is outside both the subgroup-sum and recurrence
  arguments. SG-39 remains open exactly there.
- [EMPIRICAL: final verification] All 128 library and P1.5 tests pass,
  Python bytecode compilation succeeds, and the final 27-page paper compiles
  and passes full rendered-page inspection, including Theorems 22 and 23.

**Prediction vs. outcome:** Matched. The direct EDS/scalar-reduction route is
closed by an elementary exact theorem, but the unrestricted hard problem is
not claimed solved.

**Next:** Work only on extension-coordinate output with \(\ell<r\) and
nonlinear bit/carry mixing, or prove a lower bound in an explicitly fixed
model that includes it.

## Session 14 - 2026-07-23

**Goal:** Determine whether the surviving SG-39 converter can arise from any
common finite/local algebraic character construction natural under base
change, even when the two local residue degrees are small.

**Prediction:** The choice of a nonzero character
\(\underline C_r\to\mu_r\) should itself form the primitive-root torsor.
There should be no integral natural section, while every dense finite global
parameter should contain the degree-\(r-1\) cyclotomic field. Local
trivializations should leave the exponent-preserving representation
conversion unchanged.

**Did:**

- Proved A035.1. Over \(R=\mathbb Z[1/r]\), fiberwise nonzero maps
  \(\underline C_r\to\mu_r\) are represented by
  \(X_r=\operatorname{Spec}R[T]/(\Phi_r(T))\). This is a finite etale
  \((\mathbb Z/r\mathbb Z)^\times\)-torsor of degree \(r-1\).
- Proved the Yoneda no-go: \(X_r(R)=\varnothing\), so no parameter-free
  nonzero bridge can commute with arbitrary base change.
- Proved A035.3. If a nonzero finite locally free \(R\)-algebra \(A\)
  trivializes the torsor, then
  \(\mathbb Q(\zeta_r)\hookrightarrow A\otimes_R\mathbb Q\), giving
  \(\operatorname{rank}_R A\ge r-1=2^{\Omega(\log r)}\).
- Proved the exact local statement. The factors of \(\Phi_r\) over
  \(\mathbb F_q\) have degree \(\operatorname{ord}_r(q)\), and two chosen
  local roots yield only the rule
  \(\zeta_p^x\mapsto\zeta_\ell^x\), which is the missing converter.
- Reconciled the package with Milne's diagonalizable-group and cyclotomic
  theory, Ganz's standard/logarithmic finite-field representations, and the
  Verheul--Moody hard-problem-consequence line.
- Added `probe_character_torsor.py` and dedicated tests for the torsor action,
  global/local degrees, and oriented transport.

**Found:**

- [PROVED] Every parameter-free base-change-natural finite/local algebraic
  bridge is impossible; every dense finite locally free parameter bridge has
  exponential rank.
- [PROVED] Small local residue degrees do not glue source and target
  encodings. They only make the character torsor locally soluble.
- [CITED] The algebraic ingredients are classical. The
  repository-original content is the exact SG-39 synthesis and naturality
  boundary, not a claim of a new cyclotomic or diagonalizable-group fact.
- [OPEN] A sparse symbolic algebra or arbitrary polynomial-size Boolean
  circuit need not be natural under base change and is not excluded. No such
  converter is constructed here.
- [EMPIRICAL: final verification] All 151 library and P1.5 tests pass,
  Python bytecode compilation succeeds, and the final 28-page paper compiles
  and passes full rendered-page inspection, including Theorems 24 and 25.

**Prediction vs. outcome:** Matched. The natural finite/local algebraic
mechanism is now completely classified; unrestricted SG-39 survives only as
an encoding-dependent circuit problem.

**Next:** Do not retry global roots, local trivializations, or a common-base
algebraic character. Either construct the explicit non-natural Boolean
converter or prove a lower bound in a circuit model broad enough to contain
it.

## Session 15 - 2026-07-23

**Goal:** Determine whether the surviving SG-39 converter can be computed by
an arbitrary bit-level evaluator without supplying a full orientation of the
target extension field.

**Prediction:** A presentation-covariant evaluator should have its image in
the fixed field of the stabilizer of its public target data. The existence of
an element of order \(r\) should then force the public-data Frobenius orbit to
be divisible by \(\operatorname{ord}_r(\ell)\).

**Did:**

- Proved A036.1 without rationality, algebraicity, or circuit-shape
  assumptions. If \(D\) is all public target-orientation data and a
  \(D\)-canonical map \(C\to\mu_r(\mathbb F_{\ell^d})\) is a nonzero
  homomorphism, then
  \[
    \operatorname{ord}_r(\ell)\mid
    |\operatorname{Gal}(\mathbb F_{\ell^d}/\mathbb F_\ell)\cdot D|.
  \]
- Proved the norm collapse. When
  \(f=\operatorname{ord}_r(\ell)>1\), the norm of every
  \(r\)-th root of unity from \(\mathbb F_{\ell^f}\) to
  \(\mathbb F_\ell\) is one; every invariant algebraic character is
  therefore trivial on the \(r\)-torsion.
- Checked sharpness: a supplied primitive root has orbit exactly \(f\), so
  the theorem necessarily leaves a fully oriented polynomial-basis circuit.
- Reconciled the result with Lange--Winterhof's Boolean interpolation lower
  bounds, Satoh's interpolation of the reverse Verheul map, Ganz's
  representation framework, and Maurer--Raub's field-homomorphic inversion
  theorem.
- Added `probe_frobenius_orientation.py` and dedicated orbit, divisibility,
  sharp-exception, and norm tests.

**Found:**

- [PROVED] Every basis-free or insufficiently oriented Boolean/bit evaluator
  is impossible, even with arbitrary branching, nonlinear bit mixing, and
  carries, provided it is invariant under re-presentations fixing its
  declared data.
- [PROVED] Trace/norm or any symmetric multiplicative conjugate aggregation
  cannot retain the desired character.
- [CITED] The checked interpolation and black-box-field results do not state
  this forward group-only cross-characteristic conclusion. The
  repository-original content is the exact Frobenius-stabilizer synthesis,
  not its classical finite-field ingredients.
- [OPEN] A fully oriented circuit is not excluded and no such converter is
  constructed. This is the exact remaining SG-39 boundary.
- [EMPIRICAL: final verification] All 166 library and P1.5 tests pass,
  Python bytecode compilation succeeds, and the final 30-page paper compiles
  and passes full rendered-page inspection, including Theorems 26 and 27 and
  the four newly reconciled bibliography entries.

**Prediction vs. outcome:** Matched. Full Frobenius orientation is a necessary
and sharp representation resource; basis-free arbitrary circuits are closed,
but the hard problem is not yet solved in the fully oriented model.

**Next:** Work only in a fixed fully oriented target presentation. Either
construct \(xP\mapsto\zeta^x\) from source coordinates or prove a lower bound
that still applies when the primitive target orientation is public.

## Session 16 - 2026-07-23

**Goal:** Test whether the full Frobenius orientation required by A036 can
be compressed by taking a trace/Gaussian period and realizing that period in
a second polynomial-degree global field.

**Prediction:** The Frobenius subgroup should have order
\(f=\operatorname{ord}_r(\ell)\), while its cyclotomic fixed field should
have complementary degree \((r-1)/f\). The two explicit degrees should have
exact product \(r-1\).

**Did:**

- Proved that the prime Gaussian periods
  \(\eta_{aH}=\sum_{h\in H}\zeta_r^{ah}\) are distinct for distinct cosets.
  The proof uses only the irreducibility of
  \(\Phi_r=1+X+\cdots+X^{r-1}\).
- Proved
  \[
    \operatorname{Stab}(\eta_H)=H,\qquad
    [\mathbb Q(\eta_H):\mathbb Q]=\frac{r-1}{|H|}.
  \]
- Specialized to \(H=\langle\ell\rangle\), identified the finite-field
  Frobenius trace, and proved the exact local/global product
  \[
    \operatorname{ord}_r(\ell)\,
    [\mathbb Q(\eta_H):\mathbb Q]=r-1.
  \]
- Reconciled the statement with Feisel--von zur Gathen--Shokrollahi's
  finite-field Gauss-period normal-basis work and Bernstein's explicit
  prime-conductor period-field account.
- Added `probe_gauss_period_product.py` and dedicated subgroup, coset, and
  exact-product tests.

**Found:**

- [PROVED] A polynomial-degree local root field and a polynomial-degree
  global trace-period field cannot coexist. Trace compression only transfers
  the missing size to the complementary global degree.
- [CITED] The period and fixed-field facts are classical. The
  repository-original content is the exact SG-39 local/global product and
  no-go synthesis.
- [OPEN] A circuit supplied the primitive root and retaining its full
  orientation need not take a trace or introduce a global period field.
  A037 does not exclude it.
- [EMPIRICAL: final verification] All 177 library and P1.5 tests pass,
  Python bytecode compilation succeeds, and the final 31-page paper compiles
  and passes full rendered-page inspection, including Theorems 28 and 29 and
  both Gauss-period references.

**Prediction vs. outcome:** Matched exactly. The orientation cannot be hidden
in a polynomial-degree Gaussian-period bridge, but the final fully oriented
representation converter remains open.

**Next:** Do not retry trace, norm, or a cyclotomic subfield. Attack the
fully oriented source-coordinate-to-root circuit directly.

## Session 17 - 2026-07-23

**Goal:** Keep the primitive target root fully oriented and determine
whether a character can be extracted from translated evaluations of one
concrete source-coordinate, equality, valuation, or local feature by a
succinct linear filter.

**Prediction:** Cyclic Fourier deconvolution should force a delta-frequency
target to use a dense inverse filter when the source feature has full
spectrum. For one base-field target coordinate, Frobenius-orbit support plus
a consecutive-zero Vandermonde argument should still force exponentially
many translated probes.

**Did:**

- Proved A038.1. For any spectrally full
  \(u:\mathbb Z/r\mathbb Z\to\mathbb F_\ell\), the unique
  \(L=\mathbb F_{\ell^f}\)-coefficient filter satisfying
  \[
    \sum_k A_k u(j+k)=\zeta^{aj}
  \]
  is
  \(A_k=\widehat u(a)^{-1}\zeta^{-ak}\). Every one of its \(r\)
  coefficients is nonzero.
- Proved A038.2 in a stronger coefficient model. Even when every
  \(A_k\) may lie in the fully oriented target field \(L\), producing one
  nonzero base-field coordinate
  \(\operatorname{Tr}_{L/\mathbb F_\ell}(b\zeta^{aj})\) requires
  \[
    |\operatorname{supp}A|
      \ge g(\mathcal O_a)+1
      \ge\left\lceil\frac{r-f}{f}\right\rceil+1.
  \]
- Reconciled the spectral language with
  Kumallagov--Sizikov--Zarubin's 2026 characterization of
  Frobenius-consistent finite-field Fourier spectra and with the classical
  trace, irreducible cyclic-code, BCH, and Vandermonde ingredients.
- Added `probe_translation_filter.py` and dedicated tests for Frobenius
  orbits, cyclic gaps, the exact dense identity-indicator filter, and natural
  coordinate features.
- Checked the order-\(11\) subgroup of
  \(y^2=x^3+x/\mathbb F_{43}\): its \(x\)- and \(y\)-coordinate features
  reduced modulo \(23\) both have full cyclic spectrum.

**Found:**

- [PROVED] The first fully oriented SG-39 mechanism has an unconditional
  exponential lower bound. A single full-spectrum feature with linear
  translated postprocessing cannot be a polynomial-time converter.
- [PROVED] The coordinate lower bound is not an artifact of restricting
  coefficients to the base field: it holds for arbitrary coefficients in
  the full oriented target field.
- [CITED] The Fourier-descent and coding-theory ingredients are prior art.
  The repository-original claim is limited to the exact translated
  elliptic-source feature reduction and its SG-39 probe bounds.
- [OPEN] Several features combined nonlinearly, branching, or a deliberately
  spectrally sparse tailored feature are outside A038. The unrestricted
  Q004/SG-39 converter is not yet constructed or excluded.
- [EMPIRICAL: final verification] All 188 library and P1.5 tests pass,
  Python bytecode compilation succeeds, and the final 33-page paper compiles
  and passes full rendered-page inspection, including Theorems 30 and 31 and
  the Kumallagov--Sizikov--Zarubin reference.

**Prediction vs. outcome:** Matched, and the coordinate theorem is stronger
than predicted because it permits full target-field coefficients.

**Next:** Study the translation-stable algebra generated by polynomially
many concrete source features. Prove that its cyclotomic isotypic component
cannot contain the target character without exponential dimension, or
identify an explicit nonlinear construction that does.

## Session 18 - 2026-07-23

**Goal:** Remove A038's full-spectrum hypothesis and determine exactly what
a spectrally sparse single-feature escape would require.

**Prediction:** Deconvolution should confine the coefficient-filter spectrum
to the union of the source zero set and target support. A finite-field-safe
uncertainty bound should then force a tap/defect product. For canonical
integer-lifted features, spectral holes should be controlled by a
cyclotomic resultant.

**Did:**

- Proved A039.1. If one source feature has \(z\) Fourier zeros, the target
  has Fourier-support size \(h\), and a translated filter has \(t\) nonzero
  taps, then
  \[
    t(z+h)\ge r.
  \]
  Thus a polynomial-tap character filter requires at least
  \(\lceil r/t\rceil-1\) source spectral zeros.
- Proved A039.2. For a nonconstant integer-lifted feature
  \(w=(w_0,\ldots,w_{r-1})\),
  \[
    R_w=\operatorname{Res}\!\left(
      \Phi_r,\sum_jw_jX^j
    \right)\ne0.
  \]
  Its reduction has a nonzero-frequency Fourier zero in characteristic
  \(\ell\ne r\) exactly when \(\ell\mid R_w\), and its zero-frequency
  coefficient vanishes exactly when \(\ell\mid\sum_jw_j\).
- Reconciled the proof with Tao's sharp characteristic-zero uncertainty
  theorem and Emmrich--Kunis's corrected finite-field Chebotarev analysis.
  The proof deliberately uses only consecutive Fourier zeros and a
  Vandermonde matrix, which remain valid in every characteristic
  \(\ell\ne r\).
- Added `probe_spectral_defect.py`. The order-\(11\) lifted \(x\)-coordinate
  fixture has sum \(78\), a nonzero 35-bit resultant, and zero defect modulo
  \(23\). The feature \(u(j)=1+\zeta^j\) has nine zeros and attains the
  two-tap lower bound exactly.

**Found:**

- [PROVED] Every single-feature translation-linear converter with
  subexponential spectral defect has exponential tap complexity.
- [PROVED] For a canonical integer-lifted feature, a sparse-spectrum escape
  is arithmetically exceptional: the target characteristic must divide one
  explicit nonzero resultant, and polynomial taps require exponentially many
  zeros there.
- [CITED] Product uncertainty, consecutive-zero BCH bounds, and the
  cyclotomic minimal-polynomial lemma are classical. The
  repository-original claim is the exact SG-39 deconvolution/resultant
  synthesis.
- [OPEN] A target may deliberately use an exceptional prime, several
  feature channels may cancel spectra, and a nonlinear or branching circuit
  is still outside the theorem.
- [EMPIRICAL: final verification] All 193 library and P1.5 tests pass,
  Python bytecode compilation succeeds, and the final 35-page paper compiles
  and passes full rendered-page inspection, including Theorems 32 and 33 and
  both uncertainty/Chebotarev references.

**Prediction vs. outcome:** Matched. The resultant criterion makes the
formerly vague "tailored sparse feature" escape an exact finite exceptional
set rather than a generic loophole.

**Next:** Analyze several feature channels. The next useful invariant is the
minimum support of a representation in the block-circulant module generated
by their spectra; after that, address nonlinear multiplication.

## Session 19 - 2026-07-23

**Goal:** Determine whether several fixed feature channels can evade the
single-feature spectral barriers through arbitrary linear cancellation.

**Prediction:** In characteristic zero, Galois closure of one primitive
character should force the full \(r-1\)-dimensional rational constituent.
After modular reduction, every smaller fixed integral span should escape only
at prime divisors of an explicit cyclotomic resultant.

**Did:**

- Proved A040.1. If the primitive character vector
  \(c_a=(\zeta^{aj})_j\) lies in the
  \(\mathbb Q(\zeta)\)-span of rational probes, then their rational span has
  dimension at least \(r-1\). Galois stability supplies all \(r-1\)
  primitive Fourier vectors.
- Proved A040.2. For a fixed integral probe span of rational rank
  \(d<r-1\), signed cofactors give a primitive integral annihilator supported
  on at most \(d+1\) coordinates. A primitive character can enter the
  reduced span in characteristic \(\ell\ne r\) only if \(\ell\) divides the
  annihilator's explicit nonzero cyclotomic resultant.
- Took the product of these resultants over every subset of size at most
  \(t\le r-2\). Outside the resulting finite prime set, no \(t\) probes from
  any fixed finite integer-valued dictionary span a primitive character,
  even with arbitrary extension-field coefficients and cross-channel
  cancellation.
- Added `probe_multifeature_galois_span.py` and dedicated tests for rational
  rank, cofactor annihilation, resultant obstruction, and exact modular span
  recovery.
- Found a necessary counterweight to the generic theorem. On the
  order-\(11\) subgroup of \(y^2=x^3+x/\mathbb F_{43}\), eight translated
  \(x/y\) probes span \(j\mapsto\zeta^j\) modulo \(23\), with coefficients
  \((17,8,10,17,12,20,2,21)\). The probes have rational rank eight and their
  cofactor resultant is a nonzero 317-bit integer divisible by \(23\).

**Found:**

- [PROVED] Arbitrary linear cancellation among several fixed
  integer-valued feature channels cannot give a sub-\(r-1\)-probe converter
  in characteristic zero or outside an explicit finite set of target
  characteristics.
- [PROVED] The exceptional-prime qualification is mathematically necessary:
  the order-\(11\), characteristic-\(23\) fixture uses only eight probes.
- [CITED] The \(r-1\)-dimensional nontrivial rational constituent of
  \(\mathbb Q[C_r]\) is classical representation theory; Serre is the
  checked reference. The repository-original claim is the exact SG-39
  multi-probe/resultant synthesis.
- [OPEN] A target can deliberately choose an exceptional prime, construct
  its dictionary as a function of that prime, or combine probes nonlinearly
  or with branching. The unrestricted Q004/SG-39 converter remains open.
- [EMPIRICAL: final verification] All 470 repository tests and 3 subtests
  pass, Python bytecode compilation succeeds, and the final 37-page paper
  compiles and passes full rendered-page inspection, including Theorems
  34--36, the exact characteristic-\(23\) exception, and the Serre reference.

**Prediction vs. outcome:** Matched, with an explicit eight-probe modular
exception that sharply identifies why the theorem cannot be made
characteristic-uniform.

**Next:** Lift the Galois-span argument through polynomial feature
composition. Bound the dimension by the number of evaluated monomials and
identify exactly which nonlinear circuits remain outside that expansion.

## Session 20 - 2026-07-23

**Goal:** Extend A040 through nonlinear polynomial feature composition and
separate dense interpolation existence from succinct evaluator complexity.

**Prediction:** The degree-bounded monomial evaluation space is unital.
Therefore one primitive character should force not merely the \(r-1\)
nontrivial rational constituent, but the entire \(r\)-dimensional Fourier
basis. A lower-rank degree should again survive modular reduction only at
divisors of an explicit resultant.

**Did:**

- Proved A041.1. For fixed integer features \(U=(u_1,\ldots,u_m)\), let
  \(H_U(D)\) be the rational rank of all monomial-evaluation vectors of total
  degree at most \(D\). A degree-\(D\) polynomial producing one primitive
  character forces
  \[
    H_U(D)=r.
  \]
  Galois supplies the \(r-1\) nontrivial Fourier vectors, and the constant
  monomial supplies the final basis vector.
- Derived the exact dimension consequences
  \[
    \binom{m+D}{m}\ge r
  \]
  and \(s\ge r-1\) for an explicitly expanded \(s\)-monomial polynomial. For
  two raw features,
  \(D\ge\lceil(\sqrt{8r+1}-3)/2\rceil\). A fan-in-two division-free
  multiplicative-depth-\(\delta\) circuit must satisfy
  \(\binom{m+2^\delta}{m}\ge r\).
- Proved A041.3. Whenever \(H_U(D)<r\), an integral annihilator kills the
  constant vector, so its coordinates sum to zero and it is nonconstant. Its
  cyclotomic resultant \(R_{U,D}\) is nonzero, and a degree-\(D\) modular
  character in target characteristic \(\ell\ne r\) forces
  \(\ell\mid R_{U,D}\).
- Proved the exact unlimited-degree criterion. The pointwise polynomial
  algebra generated by \(U\) has dimension equal to the number of distinct
  joint feature tuples, and it contains a primitive character exactly when
  that tuple is injective on the subgroup. Dense polynomial interpolation
  from uniquely encoded raw points is therefore automatic.
- Added `probe_polynomial_feature_algebra.py` and dedicated tests for
  monomial counts, rational Hilbert ranks, joint injectivity, annihilator
  resultants, and modular character degree.
- Checked the lifted order-\(11\) \(x/y\) fixture. Its Hilbert profile is
  \((1,3,6,10,11)\). The degree-three rank-ten space has a sum-zero
  annihilator with a nonzero 204-bit resultant divisible by \(23\). The
  character appears in degree three modulo \(23\), but first in degree four
  modulo \(67\).
- Reconciled the result with Lopez--Soprunov--Villarreal's standard
  evaluation-code/Hilbert-function framework and the inverse discrete-log
  interpolation line already audited in A023.

**Found:**

- [PROVED] Fixed-feature nonlinear polynomial postprocessing has the same
  generic-prime rigidity as A040, with the stronger full-rank conclusion
  supplied by the constant monomial.
- [PROVED] Unrestricted polynomial existence is not the hard part: it is
  equivalent to joint feature injectivity. The hard part is whether the
  dense interpolant has a succinct factored, branching, or Boolean
  realization.
- [PROVED] The exceptional modular drop is real even nonlinearly: degree
  three works at \(23\) one step before rational full interpolation.
- [CITED] Evaluation-code rank and affine Hilbert functions are standard.
  The repository-original claim is limited to the forward-character Galois
  saturation, resultant reduction, and SG-39 degree/sparsity synthesis.
- [OPEN] Exponential formal degree and monomial support do not imply
  exponential gate count. Exceptional-prime/adaptive features, factored
  arithmetic circuits, divisions, branches, bit extraction, and carries
  remain outside A041.
- [EMPIRICAL: final verification] All 474 repository tests and 3 subtests
  pass, Python bytecode compilation succeeds, and the final 39-page paper
  compiles and passes full rendered-page inspection, including Theorems
  37--39, the degree-three characteristic-\(23\) drop, and the
  Lopez--Soprunov--Villarreal reference.

**Prediction vs. outcome:** Matched, with a stronger exact algebra criterion:
all-degree polynomial containment is equivalent to joint injectivity.

**Next:** Attack succinct factorization rather than expanded polynomial
degree. The decisive missing theorem must lower-bound gate count, branching,
or adaptive exceptional-prime structure; another dense interpolation bound
will not suffice.

## Session 21 - 2026-07-23

**Goal:** Determine whether polynomial branching can trade against degree
more efficiently than A041's single-leaf bound, and revisit the open
\(B^2\)-versus-\(B\) exponent in the forward-character model.

**Prediction:** On one branch, Galois conjugation should produce all
nontrivial character columns. Prime-order Fourier-minor nonvanishing should
then force the restricted evaluation code to have full branch rank, yielding
a linear rather than quadratic branch tradeoff. In finite characteristic,
the obstruction should be recoverable by multiplying resultants over all
oversized subsets.

**Did:**

- Proved A042.1. If a rational degree-\(D\) monomial evaluation space on a
  branch \(S\) contains one primitive character restriction after adjoining
  \(\zeta_r\), it contains all nontrivial character restrictions. Every
  \(|S|\)-row prime Fourier minor is nonzero, so the restricted evaluation
  space has full dimension \(|S|\). On the full branch, the constant monomial
  supplies the missing Fourier direction.
- Derived the piecewise tradeoff
  \[
    B\binom{m+D}{m}\ge r.
  \]
  For \(B\ge2\), explicitly expanded monomial counts across all leaves sum to
  at least \(r\). A depth-\(b\) binary predicate tree with
  multiplicative-depth-\(\delta\) division-free leaves satisfies
  \[
    2^b\binom{m+2^\delta}{m}\ge r,
    \qquad b+m\delta\ge\log_2r-m.
  \]
- Proved A042.3 uniformly over every branch partition. Put
  \(M=\binom{m+D}{m}<r\). For each \((M+1)\)-point subset, a sum-zero
  integral annihilator has a nonzero cyclotomic resultant. The product
  \(\Delta_{U,D}\) of all these resultants is nonzero. Outside its prime
  divisors, no degree-\(D\) polynomial leaf can match the primitive character
  on more than \(M\) points, with arbitrary extension-field coefficients and
  any partition.
- Added `probe_piecewise_polynomial_character.py` and dedicated tests for
  branch capacity, exact maximum-agreement profiles, and oversized-subset
  resultants.
- For the order-\(11\) lifted \(x/y\) fixture, found profile
  \((1,3,6,10)\) in degrees zero through three at characteristic \(331\),
  exactly the monomial counts. At exceptional characteristic \(23\), the
  profile is \((1,4,8,11)\). A degree-one four-point branch has a sum-zero
  annihilator with a nonzero 74-bit resultant divisible by \(23\) but not
  \(331\).
- Ran a bounded prior-art search and reconciled the theorem with Tao's
  complex prime Fourier-minor result, Emmrich--Kunis's finite-characteristic
  caveat, and the A023 inverse discrete-log interpolation line.

**Found:**

- [PROVED] The branch exponent improves from \(B^2\) to \(B\) in the
  fixed-feature forward-character polynomial model. This is strictly
  stronger than applying arbitrary-subset overlap branch by branch.
- [PROVED] The modular theorem is partition-uniform: the exceptional integer
  depends on the features and degree, not on a chosen decision-tree
  partition.
- [PROVED] The improvement does not extend the general Theorem 4.1 as
  written. Arbitrary affine-target piecewise rational maps do not supply the
  full Galois orbit of one primitive forward character.
- [CITED] Chebotarev/Tao Fourier-minor nonvanishing is the central
  characteristic-zero ingredient. Emmrich--Kunis explains the need for
  modular resultants. The repository-original claim is their exact SG-39
  branch synthesis.
- [EMPIRICAL] The characteristic-\(23\) oversized branches and resultant
  divisibility verify that the finite exceptional set is essential.
- [OPEN] Factored leaves can satisfy the required exponential expanded
  degree and support with polynomially many gates. Target-prime-dependent
  features, divisors of \(\Delta_{U,D}\), divisions, comparisons, bit
  extraction, carries, and arbitrary Boolean leaves remain.
- [EMPIRICAL: final verification] All 478 repository tests and 3 subtests
  pass, Python bytecode compilation succeeds, and the final 41-page paper
  compiles and passes full rendered-page inspection, including Theorems
  40--42, both agreement profiles, and the oversized-branch resultant.

**Prediction vs. outcome:** Matched. The partition-uniform resultant is
stronger than the fixed-partition version initially sought.

**Next:** The remaining arithmetic case is no longer low-degree or sparse
branching. Analyze succinct factorizations or prove that doing so would
require a genuinely new arithmetic-circuit lower-bound invariant.

## Session 22 - 2026-07-24

**Goal:** Cut after arbitrary preprocessing, extend the forward-character
barrier through one final quotient, and determine whether simultaneous
Galois rank can close the fully target-mixed denominator case.

**Prediction:** A rational preprocessing interface should be controlled by
its Schur powers independently of how its features were computed. A
projective denominator stabilizer should provide an exact quotient invariant.
It was initially plausible that the numerator and denominator orbit ranks
would then satisfy a linear joint lower bound.

**Did:**

- Proved A043.1: any unital rational interface \(V\subseteq\mathbb Q^S\) of
  width \(w\), followed by target-oriented Schur degree \(D\), lies in a code
  of dimension at most \(\binom{w+D-1}{w-1}\). If that code contains one
  primitive forward character, Galois saturation and prime Fourier minors
  force full branch rank. A multiplication-depth-\(\delta\) suffix is covered
  with \(D=2^\delta\), regardless of preprocessing complexity.
- Proved A043.2: if \(p=c_aq\) and the denominator shape has projective
  cyclotomic orbit \(e(q)\), every rational code containing \(p,q\) has
  dimension at least
  \[
    \min\{|S|,1+(r-1)/e(q)\}.
  \]
  Hence orientation-free denominators give no escape, and a uniform
  \(B\)-leaf model obeys \(M\max\{B,e\}\ge r-1\).
- Proved A043.3: for a fixed full-support integral denominator, weighted
  subset annihilators have nonzero cyclotomic resultants. Their product
  makes the rational branch obstruction uniform over every partition outside
  an explicit finite prime set.
- Found the order-\(11\) certificate \(q=1+x\): maximum quotient agreement is
  five modulo exceptional characteristic \(23\), but three modulo \(353\).
  Its 91-bit weighted resultant is divisible by \(23\) and not \(353\).
- Reconciled A043 with Randriambololona's standard Schur-power framework.
- Tested the proposed rank--rank continuation and found it false. Proved
  A044's mixed-radix construction
  \[
    q_j=\zeta_r^{-a(j)},\qquad p_j=\zeta_r^{tk(j)},\qquad
    j=tk(j)+a(j),
  \]
  whose quotient is \(\zeta_r^j\), whose denominator orbit is maximal, and
  whose exact common rational-envelope dimension is
  \(t+\lceil r/t\rceil-1=O(\sqrt r)\).
- Proved the matching monomial-code lower bound
  \[
    s\le\left\lfloor\frac{(M+1)^2}{4}\right\rfloor
  \]
  by identifying the minimal common code with the vertex-indicator span of a
  simple bipartite exponent graph.
- Reconciled the square-root device with Banakh--Gavrylkiv's cyclic
  difference-basis literature. The difference-cover method is prior art; the
  target-mixed denominator-code translation is the repository synthesis.
- Added dedicated A043 and A044 certificate programs and tests.
- Rebuilt the 44-page paper, rendered and visually inspected every page
  (including the A044 theorem pages at full resolution), ran all 148 tests,
  compiled the Python certificate tree, and reran both new probes. The final
  PDF SHA-256 is
  `02650668A3D4382DEBFFA2FC9DB15086728D8FE56D2E776D3BD336A50B62D0CD`.

**Found:**

- [PROVED] A043 is the first preprocessing-independent circuit cut in the
  repository and closes every projectively orientation-free final
  denominator.
- [PROVED] A044 decisively falsifies the hoped-for linear simultaneous-rank
  proof. The correct pure-root algebraic scale is square root, and the
  order-\(11\) ranks \((3,4,6)\) meet the exact common-envelope lower bound.
- [CITED] Componentwise Schur powers and cyclic difference bases are existing
  frameworks. The repository-original claim is their precise
  forward-character and target-mixed-denominator synthesis.
- [OPEN] A044 is not a source evaluator: it explicitly reads
  \(j\bmod t\) and \(\lfloor j/t\rfloor\). The unresolved theorem must charge
  computation of those labels from \(jP\), allow arbitrary algebraic
  denominators, or construct a coordinate-computable replacement.

**Prediction vs. outcome:** The Schur-cut and projective-stabilizer
predictions matched. The linear rank--rank prediction failed; the failure
produced the sharper square-root construction and exact monomial lower bound.

**Next:** Fix a source-coordinate instruction model that can express the
mixed-radix labels, and attack their computational cost. Do not return to
SG-30: its target-only theorem is already complete and does not supply the
source labels.

## Session 23 - 2026-07-24

**Goal:** Determine whether A044's square-root target-mixed escape iterates,
compute the exact algebraic cost of the iteration, and decide whether the
resulting factors can be a genuinely new source evaluator.

**Prediction:** Repeated mixed-radix splitting should reduce each factor's
Galois rank, but it was unclear whether dependencies among several digit
partitions would keep the common rational envelope large.

**Did:**

- Proved A045.1 for arbitrary mixed radices. If \(d_i\) values occur in digit
  position \(i\), the factors
  \[
    f_i(j)=\zeta_r^{R_ia_i(j)},\qquad
    \prod_i f_i(j)=\zeta_r^j
  \]
  have individual ranks \(d_i\), maximal projective orbit when nonconstant,
  and exact common rational-envelope dimension
  \[
    1+\sum_i(d_i-1).
  \]
- Proved exactness by identifying the coefficient code with all digit-class
  indicators. Their common partition sums give the upper bound; evaluation
  at \(0\) and \(aR_i\) proves that there are no further dependencies.
- Specialized to binary digits. The full primitive character is a product of
  \(n=\lceil\log_2r\rceil\) rank-two vectors in one exact
  \((n+1)\)-dimensional rational code, and the product can be balanced to
  depth \(\lceil\log_2n\rceil\). Thus the A044 square-root escape iterates to
  logarithmic dimension.
- Proved A045.2: evaluating the exposed binary factors from \(jP\) is
  deterministically polynomial-time equivalent to ECDLP. Each returned
  factor is either \(1\) or \(\zeta_r^{2^i}\), so equality reveals the
  \(i\)-th bit of \(j\).
- Proved A046.1: for arbitrary exposed factors in public exponent alphabets
  \(U_i\) with signed product \(\zeta^{aj+b}\), table lookup recovers each
  selected exponent and
  \[
    j=a^{-1}\left(\sum_i\varepsilon_i u_i-b\right)\pmod r.
  \]
  The cost is \(O(\sum_i|U_i|)\), with no rationality, degree, branching,
  source-coordinate, target-characteristic, denominator, or Boolean
  restriction on the factor subroutines.
- Reconciled the digit decomposition with de Bruijn's classical number-system
  work and the generic corollary with Shoup. The repository claim is the
  exact cyclotomic coefficient-code formula and source-completeness
  synthesis, not mixed-radix notation.
- Added an exact order-\(101\) certificate: seven rank-two factors have common
  rank eight and multiply to the primitive character. The A046 decoder
  recovers all 101 scalars from total alphabet size fourteen; its A044
  order-\(11\) control recovers all scalars from total size seven.
- Updated the attempt, review, state, notes, handoff, open-question register,
  bibliography, code documentation, and manuscript.
- Ran all 260 tests, compiled the Python tree, and reran the A045 and A046
  certificates. Rebuilt the 48-page paper and visually inspected every
  rendered page, including the new theorem pages at full resolution. The
  final PDF SHA-256
  is
  `FA77D575DF65AF1F24E55EE42DBB4937775166BA37EE221D2FBB392823FA9DAF`.

**Found:**

- [PROVED] Final algebraic compression is not the obstruction: a primitive
  character admits a logarithmic-dimensional, logarithmic-factor,
  \(O(\log\log r)\)-depth target-mixed representation.
- [PROVED] The explicit compression stores the entire hard problem in its
  rational preprocessing interface. Exposing the rank-two factors exposes
  the scalar bits and is exactly ECDLP-complete.
- [PROVED] This is not digit-specific. Every exposed public cyclotomic factor
  tuple of polynomial total alphabet size is ECDLP-complete, regardless of
  its coordinate-aware implementation.
- [CITED] Mixed-radix number systems and generic DLP lower bounds are prior
  art. The precise evaluation-code/source-completeness bridge is the
  repository-original synthesis.
- [OPEN] A circuit that never exposes factors, a superpolynomial or
  unlabelled exponent alphabet, values outside public cyclotomic torsors,
  arbitrary algebraic or nested divisions, exceptional-prime adaptive
  features, and unrestricted coordinate Boolean/carry programs remain.

**Prediction vs. outcome:** The common envelope is far smaller than the
square-root prediction: binary iteration makes it logarithmic. The exact
dimension proof identifies why the explicit construction does not yield an
evaluator, and A046 shows that every public-small-alphabet variant has the
same source-completeness defect.

**Next:** Search for a direct/hidden factorization with no public-small
cyclotomic alphabet, or prove a lower bound for superpolynomial/unlabelled
alphabets and final-only circuits. Another Galois-rank, target-depth, or
public-table argument cannot finish SG-39.

## Session 24 - 2026-07-24

**Goal:** Determine whether hidden exponent labels and multi-coset factor
images give a genuine escape from A046, while stopping short of any false
claim that the unrestricted SG-39 problem is solved.

**Prediction:** Unknown cyclotomic labels might still be learnable from
known source multiples, but a factor spanning several target-subgroup cosets
appeared to require a target projection and might survive when the subgroup
was not a direct summand.

**Did:**

- Proved A047. For factor images
  \(V_i\subseteq\gamma_i\langle h\rangle\), signed one-hot incidence rows
  admit a hidden linear functional \(z(j)\cdot\theta=j\). The decoder does
  not compute \(\theta\): it calibrates the functional on the span of rows
  observed at known multiples \(T_sP\).
- Imported Shamir's distribution-free span lemma with exact attribution.
  With total alphabet \(A\), \(m\) calibrations decode an independent uniform
  challenge with success at least \(1-(A+1)/(m+1)\). Random self-reduction
  makes every polynomial-\(A\) instance a randomized polynomial-time ECDLP
  solver.
- Proved A048 as an intermediate result. In a cyclic target of order \(rs\),
  the identity-preserving order-\(r\) projector exists exactly when
  \(\gcd(r,s)=1\), with exponent \(s(s^{-1}\bmod r)\). This removes
  multi-coset factors in the direct-summand case.
- Proved the stronger A049, which makes A048's restriction unnecessary. For
  any finite abelian target annihilated by public \(N\), signed factor rows
  live over \(R=\mathbb Z/N\mathbb Z\). Mapping every formal symbol to its
  actual target value is an \(R\)-module homomorphism, so a calibration-row
  relation directly yields the corresponding relation among
  \(h^{aT_s+b}\) and \(h^{aJ+b}\), recovering \(J\bmod r\) without a target
  DLP.
- Proved the distribution-free finite-module bound
  \[
    \Pr[X_{m+1}\notin
      \langle X_1,\ldots,X_m\rangle_R]
    \le\frac{\log_2|M|}{m+1}.
  \]
  Every strict generated-submodule inclusion at least doubles size, and the
  increment probabilities are nonincreasing. Thus A049 failure is at most
  \[
    \frac{(A+1)\lceil\log_2N\rceil}{m+1}.
  \]
- Reconciled the ingredients with primary sources. Shamir supplies the
  vector-space sampling predecessor; Kannan--Bachem supply polynomial-bit
  Smith/Hermite normal-form algorithms for the composite-modulus systems;
  RFC 9380 records standard cofactor clearing. The finite-module chain lemma,
  formal factor homomorphism, and DLP calibration application are recorded
  only as a repository-original synthesis, not a publication-level priority
  claim.
- Added three certificates. A047's order-\(101\) unlabelled binary tuple
  decodes all scalars from eight fixed rows and succeeded in all \(1000\)
  seeded trials with \(m=30\). A048 projects and decodes an order-\(11\)
  two-coset fixture in \(\mathbb F_{23}^{\times}\), with an order-\(18\)
  negative retraction control. A049 decodes the same raw, unprojected
  multi-coset values over \(\mathbb Z/22\mathbb Z\) from five calibration
  rows.
- Synchronized the attempts, references, problem statement, subgoals,
  notes, state, handoff, open-question register, bibliography, code
  documentation, rational review, and manuscript.
- Ran all \(275\) tests, compiled the Python tree, reran all three new
  probes, and passed `git diff --check`. Rebuilt the \(51\)-page paper,
  rendered every page, visually inspected all pages and the new theorem
  pages at full resolution, and found no layout defect. The final PDF
  SHA-256 is
  `5754C0BF56E65B6A7157AAAC019B02EF9199C98608F9309C68A013BD3945FF40`.

**Found:**

- [PROVED] Hidden exponent labels are not an escape. Known source multiples
  calibrate the scalar functional without computing any target logarithm.
- [PROVED] Multiple cyclotomic cosets, target noncyclicity, and repeated
  \(r\)-torsion are not escapes either. Formal finite-module calibration
  closes every exposed signed factorization with polynomial total finite
  alphabet and polynomial target encoding length.
- [PROVED] The decisive complexity measure for this route is not Galois
  rank, target depth, or coset orientation. It is the finite symbol alphabet
  visible at a multiplicatively separable interface, multiplied only by the
  bit length of a target annihilator.
- [CITED] The sampling, normal-form, and cofactor components are prior art.
  The exact factor-incidence finite-module synthesis is the repository
  contribution.
- [OPEN] This is still not an unrestricted SG-39 solution. A
  superpolynomial-alphabet factorization, a final-only circuit, or
  nonseparable additive/algebraic/Boolean intermediates with no exposed
  polynomial-alphabet signed-product interface remain.

**Prediction vs. outcome:** The single-coset prediction was too weak. The
direct-summand projector appeared to leave a repeated-\(r\) obstruction, but
the formal \(\mathbb Z/N\mathbb Z\)-module map bypasses projection entirely
and removes all coset structure. The surviving boundary is now genuinely a
circuit-interface problem, not a target-subgroup orientation problem.

**Next:** Pause construction after consolidation. When work resumes, attack
the final-only/nonseparable circuit boundary or prove that every
polynomial-size ordinary-class evaluator exposes a polynomial-total-alphabet
signed-product cut. Do not revisit exponent tables, hidden labels,
multi-coset projection, or repeated-\(r\) cofactor cases; A049 closes them.
