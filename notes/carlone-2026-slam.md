# SLAM Handbook. From Localization and Mapping to Spatial Intelligence

<https://raw.githubusercontent.com/SLAM-Handbook-contributors/slam-handbook-public-release/main/main.pdf>

Edited by Luca Carlone, Ayoung Kim, Timothy Barfoot, Daniel Cremers and Frank Dellaert.
The [public release](https://github.com/SLAM-Handbook-contributors/slam-handbook-public-release)
compiled 21 April 2026 has 669 PDF pages. SHA-256
`c3ace0523451ff40c91f89c56758b3bd9b240160d4470f07ce0648aaa5e14f2e`.
Full text searched, selected chapters studied. Printed pages below.

- Equation 1.7 p. 26 assumes conditional independence. Section 6.3 p. 180 ties
  covariance to the noise model. Section 7.3.1.1 p. 198 gives a pinhole ray with last
  coordinate one. Its multiplier is optical-axis depth.
- Part II.1.3 [145] leads to [GVINS](2103.07899.md). Compare
  [position fixes](2003.04159.md) with raw satellite range and Doppler.
- Huang, Le Gentil, Vidal-Calleja, Scaramuzza, Dellaert and Carlone, chapter 11.
  Table 11.1 pp. 325–326 concerns navigation states in Eq. 11.37. Pure translation
  couples tilt and accelerometer bias. Sections 11.4.2–3 pp. 329–330 lead to
  [Yang et al.](2201.09170.md) [1237] for calibration. One fixed rotation axis leaves
  one translation component free. See also [segment selection](1901.07242.md).
- Teed, Deng, Chidlovskii, Revaud, Wimbauer and Cremers, chapter 13 pp. 366–396.
  Figures 13.4–5 distinguish virtual stereo [1228] from photometric uncertainty [1229].
  Equations 13.10–12 distinguish flow confidence from measured depth. Page 387
  defines pointmap depth along camera Z. Sections 13.5–6 distinguish
  [matching](2406.09756.md) [642], [structure from motion](2409.19152.md) [289]
  and online reconstruction [789].

## Code

The public release at `c9d50ef410bf1a280b33a70854592fb4c8deaedb` distributes a book.
Implementations and paper-specific measurements are indexed separately above.

## Read for 2026-12-20

Owner's judgement: a strong starting point for further references.

Distinguish navigation scale, recoverable calibration directions and learned geometric
priors. [Depth initialization](2204.09171.md) and [ongoing fusion](2602.11323.md)
extend the chapter with different evaluation endpoints.

## Read for 2026-12-20 — multi-view memory

Section 13.6.2 p. 394 [135] describes [MUSt3R](2503.01661.md). Its keyframe features
condition the 3D prediction itself. Appendix A.3 of the primary paper varies memory size.
