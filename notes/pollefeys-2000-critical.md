# Critical motion sequences (tutorial page)

Marc Pollefeys. Web page of an ECCV tutorial, dated 12 July 2000. Not a peer-reviewed paper. Id:
`pollefeys-2000-critical`.
Source: <https://cmp.felk.cvut.cz/cmp/courses/dzo/resources/tutorial-pollefeys-eccv/node91.html>

## What it does

- Tabulates the motions for which self-calibration has more than one solution.
- Covers constant intrinsics (Table 6.1) and varying focal length with the rest known (Table 6.2).
- States that the critical class depends on which constraints are enforced, and credits Sturm with
  the complete catalogue for constant intrinsics.

## Results

- Constant intrinsics (Table 6.1):

| Motion | Remaining ambiguity |
|---|---|
| Pure translation | affine, 5 DOF |
| Pure rotation | arbitrary plane at infinity, 3 DOF |
| Orbital | projective distortion along the rotation axis, 2 DOF |
| Planar | scaling of the axis perpendicular to the plane, 1 DOF |

- Varying focal length (Table 6.2): pure rotation leaves 3 DOF, forward motion 2 DOF along the
  optical axis, and translation with rotation about the optical axis 1 DOF. Hyperbolic or elliptic
  motion leaves one extra solution.

## Code

None found.

## Read for

22 Dec 2026. General problem: what planar motion hides from a self-calibrating camera. The table is
a compact statement that one scale, perpendicular to the plane of motion, stays free under constant
intrinsics. It gives no proof, no distortion model and no accuracy figures. Use
[kahl-2000-critical](kahl-2000-critical.md) for the argument. Whole page read. The rest of the
tutorial was not opened.
