# Critical Motions for Auto-Calibration When Some Intrinsic Parameters Can Vary

Fredrik Kahl, Bill Triggs and Kalle Åström. Journal of Mathematical Imaging and Vision
13(2):131–146, 2000 (volume and pages taken from another paper's reference list). Id:
`kahl-2000-critical`.
Source: <https://lear.inrialpes.fr/people/triggs/pubs/Kahl-jmiv00.pdf>

## What it does

- Asks which camera motions leave self-calibration ambiguous when some of focal length, aspect
  ratio, skew and principal point are unknown or vary (Eq. 2).
- Calls a motion critical when a false absolute conic also satisfies the calibration constraints.
- Lemmas 3.1 and 3.2 make criticality depend on the motion, not on the intrinsic values.
- Assumes the projective structure is known, so critical surfaces are outside its scope. Lens
  distortion is not modelled.

## Results

- Known calibration: three or more centres give a unique reconstruction (Prop. 5.1).
- Plane at infinity, skew, aspect and principal point known, focal length unknown: critical if and
  only if all optical axes are parallel or anti-parallel (Prop. 5.2).
- Plane at infinity known, zero skew and unit aspect: critical if and only if there are at most two
  viewing directions (Prop. 5.5).
- Rotations about parallel axes with constant intrinsics are always critical, with false conics `I +
  µqqᵀ` for axis q (§6.3, Eq. 12, citing Sturm).
- For those rotations, with the plane at infinity given, zero skew leaves axes (0,∗,∗) and (∗,0,∗)
  critical. Zero skew with unit aspect leaves only the optical axis (0,0,1) (Cor. 6.1).
- Synthetic test: two cameras, 25 points, 1 px noise, 100 trials. Beyond about 5–10° from a critical
  pose, focal lengths are recovered "quite accurately" (§7, Fig. 7).

## Code

None found.

## Read for

22 Dec 2026. General problem: which intrinsics a target-free method can recover from planar or
near-planar motion. The paper gives the proof for the undistorted camera: rotation about one
image-parallel axis leaves the scale along that axis free unless the aspect ratio is fixed. It gives
directions of ambiguity, not error sizes. Whole paper read.
