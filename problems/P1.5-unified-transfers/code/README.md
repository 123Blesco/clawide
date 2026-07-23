# Experiment code

`run_transfers.py` constructs exact toy instances for both known elementary
transfer mechanisms, recovers a seeded logarithm, records operation counts and
median timings, and fits power laws against the algorithms' explicit work
predictors.

Run the under-ten-second validation path from the repository root:

```text
python problems/P1.5-unified-transfers/code/run_transfers.py --smoke
```

Reproduce the recorded seven-size experiment for each transfer:

```text
python problems/P1.5-unified-transfers/code/run_transfers.py --repeats 50 --seed 15072026
```

The raw CSV contains the exact curve, generator, secret, recovered logarithm,
target image, construction attempts, core-step counts, work predictors, and
timings. The pairing predictor multiplies Miller-line count by field bit length
because the auditable affine implementation retains denominator inversions. The scaling
CSV contains every fitted value and log-residual rather than only a fitted
exponent.

`probe_cm_class_targets.py` exhausts the natural CM annihilator, cyclic-kernel,
canonical Velu-quotient, and ray-class candidates on ordinary $j=1728$ toy
curves. It also validates the explicit class-number threshold and principal-unit
linearization.

Run the under-ten-second validation path:

```text
python problems/P1.5-unified-transfers/code/probe_cm_class_targets.py --smoke
```

Reproduce the eight-curve complete enumeration:

```text
python problems/P1.5-unified-transfers/code/probe_cm_class_targets.py
```

The full CSV checks every nonzero point in prime subgroups of order 5 through
113. On Python 3.13.4 the recorded full run completed in under one second.

`probe_buell_reduction.py` tests the explicit Buell point-to-quadratic-form
formula after replacing a number-field point by canonical integer
representatives of a finite-field point. It exhausts every nonzero point of ten
toy prime-order subgroups and records whether the resulting forms retain one
fixed discriminant.

Run the short validation path:

```text
python problems/P1.5-unified-transfers/code/probe_buell_reduction.py --smoke
```

Run the complete ten-case matrix:

```text
python problems/P1.5-unified-transfers/code/probe_buell_reduction.py
```

`probe_exact_order_targets.py` batch-enumerates every primitive reduced
positive form through a toy discriminant bound and records the least
discriminant whose class number is divisible by each tested prime.  This is an
existence census, not a uniform exact-order class constructor.

Run the known-answer and short-range path:

```text
python problems/P1.5-unified-transfers/code/probe_exact_order_targets.py --smoke
```

Run the complete census through discriminant magnitude 200,000:

```text
python problems/P1.5-unified-transfers/code/probe_exact_order_targets.py
```

`audit_rational_tradeoffs.py` exhausts small subsets of cyclic prime-order
groups and checks the ordered-difference identity and integer constants used
in the strengthened piecewise-rational $B^2$ theorem. It is a finite
falsification certificate, not a proof of the algebraic-geometric result.

```text
python problems/P1.5-unified-transfers/code/audit_rational_tradeoffs.py
```

`probe_ring_class_transfer.py` validates A025's pairing-to-ordinary-ring-class
transfer. It maps every projective residue in
$\mathbb F_{p^2}^{\times}/\mathbb F_p^\times$ to a reduced primitive form of
discriminant $-4p^2$, verifies the conductor-unit quotient, and checks that
the pairing images of source orders $11$, $53$, and $83$ remain injective.
It also converts reduced forms back to the finite-field torus through a
Gaussian gcd and recovers the seeded logarithms.

```text
python problems/P1.5-unified-transfers/code/probe_ring_class_transfer.py --smoke
python problems/P1.5-unified-transfers/code/probe_ring_class_transfer.py
```

`probe_conductor_universality.py` is the A026/A027 falsification driver. It
checks the conductor-torus order formula against complete reduced-form
enumeration, inverts arbitrary Gaussian reduced forms through conductor-
coprime shearing and a Gaussian gcd, realizes the wild principal-unit line in
the ordinary class group of conductor \(p^2\), and checks the intrinsic
source-characteristic implication \(r\mid p-1\Rightarrow t=2\) under the
stated Hasse threshold.

```text
python problems/P1.5-unified-transfers/code/probe_conductor_universality.py --smoke
python problems/P1.5-unified-transfers/code/probe_conductor_universality.py
```

The full profile checks all source scalars for \(p=101,211,401\), all 44
projective tame residues at conductor 43, and three exact trace-two
divisibility fixtures. These are regression checks for the proofs, not
evidence that A026's effective conductor inverse is new: the prior-art audit
locates that general inverse in Castagnos--Laguillaumie (2009).

`probe_kummer_class_character.py` validates A028's maximal-order residue
character on the explicit A019 family
\(\Delta_r=1-4\cdot2^r\), \(\mathfrak a=(2,\omega)\),
\(\mathfrak a^r=(\omega)\). It finds a split
\(q\equiv1\pmod r\), verifies that
\(\omega^{(q-1)/r}\) has exact order \(r\), and recovers every scalar in the
target subgroup.

```text
python problems/P1.5-unified-transfers/code/probe_kummer_class_character.py --smoke
python problems/P1.5-unified-transfers/code/probe_kummer_class_character.py
```

The full profile covers ten primes \(3\le r\le31\). It is a finite
falsification certificate for the algebraic character, not a verification of
Chebotarev or of the GRH-conditional expected-polynomial auxiliary-prime
bound.

`construct_sg30_ring_class_target.py` implements A029's unconditional
target-only constructor. On every odd prime \(r\), it outputs the order of
discriminant \(-4r^4\), the contracted form
\([1+r^2,2r^3,r^4]\), and its canonical reduced representative
\([r^2,2r,r^2+1]\). Exact Gaussian residue arithmetic certifies class order
\(r\) without a class-group search.

```text
python problems/P1.5-unified-transfers/code/construct_sg30_ring_class_target.py --smoke
python problems/P1.5-unified-transfers/code/construct_sg30_ring_class_target.py
python problems/P1.5-unified-transfers/code/construct_sg30_ring_class_target.py --prime 101
```

The full profile contains 15 primes through \(10007\), keeps every target
discriminant within the repository's 60-bit ceiling, and independently checks
small complete class groups in the regression suite.

`probe_affine_endpoint_collapse.py` is the finite-matrix falsification driver
for A031. Prime-to-characteristic companion matrices exercise the exact-order
eigenvalue/embedding-degree bound. A conjugated unipotent Jordan fixture
constructs the dual functional on powers of \(N=M-I\) and recovers every
scalar from \(M^x\).

```text
python -m pytest problems/P1.5-unified-transfers/code/tests/test_probe_affine_endpoint_collapse.py -q
```

These fixtures verify the constructive linear algebra. They do not replace
the general eigenvalue, \(\operatorname{GL}_m\)-order, or Hasse proofs.

`probe_lift_section_ambiguity.py` is the finite group certificate for A033.
For coprime \(r\) and a \(p\)-primary reduction kernel it confirms that
\(\operatorname{Hom}(C_r,C_{p^a})\) is trivial, matching the unique
same-prime torsion lift. For an order-\(r\) second fiber it enumerates all
\(r\) graph sections \(x\mapsto(x,ax)\) and checks that the shears
\((x,t)\mapsto(x,t+bx)\) act simply transitively.

```text
python problems/P1.5-unified-transfers/code/probe_lift_section_ambiguity.py
python -m pytest problems/P1.5-unified-transfers/code/tests/test_probe_lift_section_ambiguity.py -q
```

The enumeration checks the finite section theorem. The number-field degree
barrier in A033 uses the cited CM and rational torsion-degree theorems rather
than experimental evidence.

`probe_residue_rebasing.py` is the finite certificate for A034. It enumerates
least-positive representatives of small multiplicative subgroups, confirms
their sum certificate, and checks that no distinct target prime retains a
nontrivial labelled multiplication table. It also computes the exact
multiplicative-defect gcd for a scalar label and verifies the
\((m,n)=(2,3)\) Ward-recurrence contradiction for a character.

```text
python problems/P1.5-unified-transfers/code/probe_residue_rebasing.py
python -m pytest problems/P1.5-unified-transfers/code/tests/test_probe_residue_rebasing.py -q
```

The exhaustive checks are regression fixtures, not the proof. The general
least-residue theorem is the subgroup-sum argument in A034.1.

`probe_character_torsor.py` is the finite cyclic certificate for A035. It
enumerates the \(r-1\) nonzero character slopes, verifies the simply
transitive unit action, computes the global prime cyclotomic degree \(r-1\),
computes each local factor degree \(\operatorname{ord}_r(q)\), and checks the
unique exponent-preserving table between two oriented cyclic encodings.

```text
python problems/P1.5-unified-transfers/code/probe_character_torsor.py
python -m pytest problems/P1.5-unified-transfers/code/tests/test_probe_character_torsor.py -q
```

The enumeration is not the proof of the naturality theorem. A035 proves that
the nonzero-character functor is the primitive-root torsor, applies Yoneda to
exclude a global natural section, and embeds the degree-\(r-1\) cyclotomic
field in every finite locally free parameter algebra that trivializes it.

`probe_frobenius_orientation.py` is the finite-field certificate for A036.
It enumerates the Frobenius orbit of a primitive \(r\)-th root in exponent
notation, verifies that its size is
\(\operatorname{ord}_r(\ell)\), tests the necessary public-data orbit
divisibility, and checks that the norm exponent is zero modulo \(r\) whenever
the orbit is nontrivial.

```text
python problems/P1.5-unified-transfers/code/probe_frobenius_orientation.py
python -m pytest problems/P1.5-unified-transfers/code/tests/test_probe_frobenius_orientation.py -q
```

These checks do not prove a circuit lower bound. A036's proof is the fixed
field and orbit--stabilizer argument; its exact remaining case is a circuit
supplied with a full Frobenius orientation of the target representation.

`probe_gauss_period_product.py` is the finite combinatorial certificate for
A037. It enumerates the Frobenius subgroup
\(\langle\ell\rangle\subset(\mathbb Z/r\mathbb Z)^\times\), partitions the
nonzero exponents into its cosets, and verifies the exact product between
local root-field degree and global Gaussian-period degree.

```text
python problems/P1.5-unified-transfers/code/probe_gauss_period_product.py
python -m pytest problems/P1.5-unified-transfers/code/tests/test_probe_gauss_period_product.py -q
```

The distinctness of the complex periods is proved in A037 from the
irreducibility of \(\Phi_r\); the enumeration is only a regression fixture.

`probe_translation_filter.py` is the Fourier certificate for A038. It
computes the target frequency's Frobenius orbit, the longest consecutive run
outside that orbit, and the resulting Vandermonde probe lower bound. In the
prime-field case it constructs the unique dense inverse-Fourier filter for
the identity indicator. It also checks full spectrum for the toy
order-\(11\) elliptic \(x\)- and \(y\)-coordinate features.

```text
python problems/P1.5-unified-transfers/code/probe_translation_filter.py
python -m pytest problems/P1.5-unified-transfers/code/tests/test_probe_translation_filter.py -q
```

`probe_spectral_defect.py` is the generalized Fourier certificate for A039.
It computes the exact defect/tap product bound, the necessary spectral defect
for a proposed tap budget, and the cyclotomic resultant of a nonconstant
integer-lifted feature through its circulant determinant. It verifies that
the order-\(11\) lifted \(x\)-coordinate feature is full modulo \(23\), and
it supplies a sharp two-tap example with nine spectral zeros.

```text
python problems/P1.5-unified-transfers/code/probe_spectral_defect.py
python -m pytest problems/P1.5-unified-transfers/code/tests/test_probe_spectral_defect.py -q
```

`probe_multifeature_galois_span.py` is the finite certificate for A040. It
constructs sparse primitive integer annihilators by cofactor minors,
computes their cyclotomic obstruction resultants, and checks modular spans.
On the order-\(11\) \(x/y\) dictionary it verifies an eight-probe character
representation modulo \(23\), together with a nonzero 317-bit obstruction
resultant divisible by \(23\).

```text
python problems/P1.5-unified-transfers/code/probe_multifeature_galois_span.py
python -m pytest problems/P1.5-unified-transfers/code/tests/test_probe_multifeature_galois_span.py -q
```

`probe_polynomial_feature_algebra.py` is the nonlinear certificate for A041.
It enumerates total-degree monomials, computes the rational Hilbert-rank
profile of their evaluation code, constructs the unital sum-zero annihilator
and its cyclotomic obstruction resultant, and finds the first modular degree
containing a primitive character. For the order-\(11\) lifted \(x/y\)
features, the ranks through degree four are \((1,3,6,10,11)\); degree three
works only at the exceptional prime \(23\), whose 204-bit obstruction
resultant it divides, while the nonexceptional prime \(67\) first works in
degree four.

```text
python problems/P1.5-unified-transfers/code/probe_polynomial_feature_algebra.py
python -m pytest problems/P1.5-unified-transfers/code/tests/test_probe_polynomial_feature_algebra.py -q
```

`probe_piecewise_polynomial_character.py` is the branch certificate for A042.
It computes the exact monomial capacity
\(B\binom{m+D}{m}\), constructs a full-length sum-zero annihilator for an
oversized branch subset, and brute-forces the largest subset on which a
degree-bounded polynomial can match the primitive character. For the
order-\(11\) lifted \(x/y\) fixture, characteristic \(331\) has agreement
profile \((1,3,6,10)\) through degree three, exactly the monomial counts.
Characteristic \(23\) has the exceptional profile \((1,4,8,11)\); its
degree-one four-point witness has a nonzero 74-bit obstruction resultant
divisible by \(23\) but not \(331\).

```text
python problems/P1.5-unified-transfers/code/probe_piecewise_polynomial_character.py
python -m pytest problems/P1.5-unified-transfers/code/tests/test_probe_piecewise_polynomial_character.py -q
```

`probe_galois_schur_denominator.py` is the A043 certificate. It evaluates the
universal symmetric-power capacity of an arbitrary rational preprocessing
interface, the projective-denominator orbit rank bound, and the weighted
subset resultant for one fixed full-support denominator. On the order-\(11\)
degree-one \(x/y\) fixture with \(q=1+x\), the largest rational-function
character branch has size five modulo the exceptional prime \(23\), but only
the predicted capacity three modulo \(353\). The five-point witness has a
nonzero 91-bit weighted resultant divisible by \(23\) but not \(353\).

```text
python problems/P1.5-unified-transfers/code/probe_galois_schur_denominator.py
python -m pytest problems/P1.5-unified-transfers/code/tests/test_probe_galois_schur_denominator.py -q
```

`probe_mixed_denominator_grid.py` is the A044 escape certificate. It builds
the mixed-radix pure-root numerator and denominator, computes their separate
and common rational coefficient ranks, verifies the denominator's maximal
projective Galois orbit, and evaluates the exact bipartite-incidence lower
bound. At order \(11\) with block size three, the ranks are \((3,4,6)\), the
projective orbit has size ten, and the monomial lower bound is exactly six.

```text
python problems/P1.5-unified-transfers/code/probe_mixed_denominator_grid.py
python -m pytest problems/P1.5-unified-transfers/code/tests/test_probe_mixed_denominator_grid.py -q
```

`probe_multidigit_character_factorization.py` is the A045 certificate. It
constructs arbitrary mixed-radix cyclotomic digit factors, verifies that
their exponents sum to the primitive character exponent, and computes their
individual and exact common rational coefficient ranks. At order \(101\),
the seven binary factors all have rank two and lie in a common code of exact
dimension eight; their returned two-valued coordinates reconstruct every
source scalar bit.

```text
python problems/P1.5-unified-transfers/code/probe_multidigit_character_factorization.py
python -m pytest problems/P1.5-unified-transfers/code/tests/test_probe_multidigit_character_factorization.py -q
```

`probe_public_exponent_factor_decoder.py` is the A046 certificate. It
constructs public tables for exposed cyclotomic factor alphabets and decodes
the source scalar from the signed sum of their exponent labels. It recovers
all order-\(11\) A044 scalars from total alphabet size seven and all
order-\(101\) A045 scalars from total alphabet size fourteen.

```text
python problems/P1.5-unified-transfers/code/probe_public_exponent_factor_decoder.py
python -m pytest problems/P1.5-unified-transfers/code/tests/test_probe_public_exponent_factor_decoder.py -q
```

`probe_calibration_span_decoder.py` is the A047 certificate. It forgets all
cyclotomic exponent labels and represents each observed factor value only by
a formal one-hot symbol. Known source multiples calibrate the hidden scalar
functional on the incidence-row span. For the order-\(101\) binary tuple,
eight fixed calibration scalars decode all \(101\) inputs; \(1000\) seeded
trials with \(30\) random calibrations decode all \(1000\) challenges.

```text
python problems/P1.5-unified-transfers/code/probe_calibration_span_decoder.py
python -m pytest problems/P1.5-unified-transfers/code/tests/test_probe_calibration_span_decoder.py -q
```

`probe_direct_summand_factor_projection.py` is the A048 intermediate
certificate. In \(\mathbb F_{23}^{\times}\), it checks the
identity-preserving projector \(x\mapsto x^{12}\) onto the order-\(11\)
subgroup, projects a factor image meeting two subgroup cosets, and decodes
all eleven source scalars. A cyclic order-\(18\), order-\(3\) control confirms
that repeated \(r\)-torsion prevents a group retraction.

```text
python problems/P1.5-unified-transfers/code/probe_direct_summand_factor_projection.py
python -m pytest problems/P1.5-unified-transfers/code/tests/test_probe_direct_summand_factor_projection.py -q
```

`probe_finite_module_factor_decoder.py` is the stronger A049 certificate.
It uses the raw, unprojected two-coset factor values as formal symbols over
\(\mathbb Z/22\mathbb Z\), solves their calibration-span relations modulo
the composite annihilator, and decodes every order-\(11\) scalar from five
known calibration multiples. No target exponent or subgroup projection is
computed.

```text
python problems/P1.5-unified-transfers/code/probe_finite_module_factor_decoder.py
python -m pytest problems/P1.5-unified-transfers/code/tests/test_probe_finite_module_factor_decoder.py -q
```
