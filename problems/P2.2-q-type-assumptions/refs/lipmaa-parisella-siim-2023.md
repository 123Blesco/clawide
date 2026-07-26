# Lipmaa--Parisella--Siim -- AGM with oblivious sampling

Helger Lipmaa, Roberto Parisella, and Janno Siim, “Algebraic Group Model with
Oblivious Sampling,” TCC 2023; IACR ePrint 2023/1504.

Primary text: <https://eprint.iacr.org/2023/1504.pdf>

## Model checked

[CITED] AGMOS augments AGM with an oracle that returns raw group elements
sampled obliviously from an admissible distribution. Definition 1 requires an
extractor to represent later algebraic outputs relative to the original inputs
and the raw oracle answers.

[CITED] More precisely, the standard-model sampling oracle returns the encoded
group element together with the encoding seed, and extracted coefficient
matrices may depend on group elements and oracle answers seen so far, but not
future information. Thus AGMOS algebraicity alone supplies no statistical
conditional-min-entropy guarantee for the complete raw view.

[CITED] The paper distinguishes standard AGM, its group-valued-random-oracle
extension (RO-AGM), and oblivious sampling initiated by the adversary. It uses
this distinction to show why standard AGM can validate spurious
knowledge-of-exponent assumptions.

## Relevance to P2.2

[PROVED] A010 now works directly in AGMOS rather than claiming that CAT is a
new model. At a $q$-SDH solver call, normalize the extractor's explanations
of $H,X_1,\ldots,X_q$ to the original inputs and all earlier oblivious-
sampling answers. Earlier deterministic solver replies can be substituted by
their known explanation rows and do not remain independent columns.

[PROVED] If the fixed game contributes at most $n$ non-base source elements
and the sampling coefficient block has rank $\sigma<q-n$, the complete query
matrix has rank at most $q$. The Lu--Zhandry root-list simulation then turns
the reduction into an attack on the fixed game. Consequently, a valid
fully-black-box AGMOS reduction must encounter one call with
$\sigma\ge q-n$ with nonnegligible probability. This conclusion needs no FPR
or TOFR assumption; those notions serve different purposes in the source
paper.

[PROVED] This is a necessary resource condition, not an AGMOS impossibility:
rank $\sigma\ge q-n$ may occur and is not sufficient to build a reduction.
[EMPIRICAL] A bounded search found no identical threshold theorem in the
primary source or the checked AGMOS+$q$-SDH follow-up; this does not establish
priority.

## A011 boundary

[CITED] Definition 2 TOFR prohibits a nonzero linear relation in the vector
formed by \(1\), the two source-group oracle-log vectors, and their cross
tensor. Definition 3 FPR prohibits finding a nonzero bounded-degree polynomial
that vanishes at uniformly sampled fixed input trapdoors.

[PROVED] These assumptions do not mechanically imply A011's adaptive target.
A source-group power ladder needs same-source relations beginning with
\(Y_0Y_2-Y_1^2=0\), while standard type-3 TOFR exposes cross-source tensors.
After a valid low-rank solver call, substituting the returned group element can
also make later normalized coefficients depend on earlier sample logs. A011
therefore proves its incidence bound only under explicit coefficient/log
independence and records solver feedback as the open obstruction.

## A012 boundary

[PROVED] A012 replaces A011's global cardinality bound by the exact affine
section maximum and proves an adaptive theorem under a conditional
coefficient-view leakage factor. This is aligned with the source's emphasis on
well-spread distributions and min-entropy in its GGMOS proof, but it is not a
consequence of AGMOS Definition 1. The source controls generic polynomial
collisions using min-entropy of the sampling distributions; A012 still needs a
separate argument that coefficient extraction and solver feedback preserve an
appropriate computational or coarsened statistical incidence property.
