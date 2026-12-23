# Pyramidal Implementation of the Lucas Kanade Feature Tracker

Jean-Yves Bouguet, Intel, 2000. Sections 2.2–2.7 solve for the
remaining displacement of a grayscale patch at each pyramid level.
The gradients of the reference patch give a constant two-by-two
normal matrix. The target image is sampled at fractional locations.
The report gives five iterations as a typical convergence count and
twenty as an example upper bound. It gives no reconstruction benchmark.

## Code · OpenCV e4f78fbc, 6 November 2026

`modules/video/src/lkpyramid.cpp:131–145` accepts a supplied target
position with OPTFLOW_USE_INITIAL_FLOW. Equation 8 in the report
starts the coarsest level at zero displacement. Lines 522–534 reject
ill-conditioned windows. Lines 778–794 update the position and check
for convergence. A successful status cannot establish correspondence
identity under occlusion or repeated texture.

## Read for · refining learned matches, 22 December 2026

Judgment on 22 December 2026. With a predicted displacement, the
native-resolution iteration can test local precision without chaining
errors across images. Large perspective or illumination changes
violate the local translation and brightness assumptions.
