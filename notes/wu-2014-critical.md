# Critical Configurations For Radial Distortion Self-Calibration

Changchang Wu, Google. CVPR 2014, pages 25–32. Id: `wu-2014-critical`.
Source: <https://openaccess.thecvf.com/content_cvpr_2014/papers/Wu_Critical_Configurations_For_2014_CVPR_paper.pdf>

## What it does

- Finds motions and surfaces for which radial distortion cannot be separated from structure.
- Uses the differential motion field and a parameter-free radial function f(r²), so the result is
  not tied to one distortion polynomial.
- Assumes both views share the same linear intrinsics. Freeing the focal length would enlarge the
  ambiguity (§3).
- Derives the critical surfaces in Eqs. 3–6.

## Results

- Critical motion for every scene: translation along and rotation about the optical axis (Eq. 9).
- Pure rotation other than about the optical axis, and pure translation other than along it, are not
  ambiguous (§5.1).
- Critical surfaces can exist even when rotation and translation are known.
- Orbiting while pointing at the centre, or moving on a plane perpendicular to the view, gives
  rotationally symmetric critical surfaces that can be near-planar (§6, Eq. 12).
- Noise-free planar grid: true λ 0.2 recovered as 0.02 (Fig. 3). Noise-free sphere: true λ −0.2
  recovered as 0.025, with a concave reconstruction (Fig. 4).
- Reconstruction that starts at zero distortion tends to under-estimate it near a critical case.
  More distortion parameters give more ambiguity.
- No study of numerical stability near the critical cases. The paper leaves it as future work.

## Code

None found for the paper. Its experiments run in VisualSFM.

## Read for

22 Dec 2026. General problem: when video from a forward-moving or downward-looking camera can
determine lens distortion. The paper separates two cases that are easily confused: motion along the
optical axis fails for any scene, while perpendicular motion fails only for particular surfaces. It
does not say how much departure from a critical case is enough. Whole paper read.
