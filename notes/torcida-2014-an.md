# An Integrated Approach for Landmark-Based Resistant Shape Analysis in 3D

Sebastián Torcida, S. Ivan Perez and Paula N. Gonzalez, Evolutionary
Biology 41, 2014. [Article](https://doi.org/10.1007/s11692-013-9264-1).

Generalized resistant Procrustes alignment divides each configuration
by its median interpoint distance. For paired shapes, Eqs. 8–9 take a
median of distance ratios about each landmark and then a median over
landmarks. In the reported simulations the changing landmarks accounted
for over 85% of the variation under resistant alignment.

## Code

RPS at `541449420baa0f52c8ef3a9406ef5c5ee4caf698`.
`R/robgit_RPS.R:195–201,414–445` initializes scale. Lines 280–296,
402–412 and 460–484 implement repeated medians. Lines 596–604 take
coordinatewise translations. Lines 63–64 and 97–147 stop after 20
iterations or total residual change ≤1e−9, whereas the paper monitors
median consensus motion.

## Read for 2026-12-21

Assessment, 2026-12-21 — For two depth clouds with uncertain scale, the
ratio of their median distances inverts with argument order. Computing
all distances costs quadratic time and ignores permutations of matches.
The paired method can lose reciprocity with arithmetic even medians.
