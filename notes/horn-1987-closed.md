# Closed-form solution of absolute orientation using unit quaternions

B. K. P. Horn, JOSA A 4(4), 629–642, April 1987.
[Full paper](https://people.csail.mit.edu/bkph/papers/Absolute_Orientation.pdf)

Three non-collinear corresponding points suffice to recover a similarity
in 3D. Center the clouds, maximize the rotated inner product with the
principal eigenvector of a symmetric 4 × 4 matrix and recover the translation
from the two centroids. This paper derives the optimum analytically.

Sections 2C–E derive the scale for centered source and target points X and Y.
Let A and B denote their respective sums of squared lengths, and C the sum
of dot products between rotated X and Y. One-sided least squares gives
C/A forward and C/B backward. Their product C²/(AB) can be less than one.
When both sets have similar uncertainty, the symmetric objective gives
√(B/A) forward and its reciprocal backward, with the same optimal rotation.

## Code

[transformations](https://github.com/cgohlke/transformations/tree/d7a8b6a55c5b2b2a68a358f8511c7c049953a816),
`transformations/transformations.py:1407–1474,1477–1544`.
The Python superimposition routine defaults to a singular value decomposition
with reflection correction. The alternative uses Horn's quaternion eigenproblem.
Enabling scaling uses the centered RMS ratio in either case. The final
matrix translates both coordinate systems back from their centroids.

## Read for · 21 December 2026

Investigate why chaining relative scale estimates across more camera
views can degrade reconstructed geometry. Assessment on 21 December 2026
is that the one-sided formula compounds an attenuation factor at every
imperfect registration. Symmetry removes that factor. Mismatches, unequal
depth errors and rotation drift still require independent checks.

## Read for · using persistent landmarks, 21 December 2026

For a comparison between the last sample and a landmark's prior mean,
§2E applies the same centered RMS scale ratio to either target set.
Assessment on 21 December 2026. Use one target per landmark so observation
count does not also change its weight. Averaging may alter the target
cloud's dispersion, which enters the scale estimate directly.
