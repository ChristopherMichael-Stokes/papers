# Degenerate Motion Analysis for Aided INS with Spatial and Temporal Calibration

Yulin Yang, Patrick Geneva, Kevin Eckenhoff and Guoquan Huang. University of Delaware technical
report RPNG-2018-CALIB, 14 January 2018. The 2019 RA-L version was not opened. Id:
`yang-2018-degenerate`.
Source: <https://udel.edu/~pgeneva/downloads/papers/r05.pdf>

## What it does

- Analyses when an aided inertial system can observe its sensor mount and time offset.
- Tests an online-calibrating filter in simulation and on a MYNT EYE rig.

## Results

- Unobservable calibration parameters (Table 1; with no motion, all are lost):

| Motion | Lost |
|---|---|
| Pure translation | whole lever arm |
| One-axis rotation | lever arm along that axis |
| Constant local ω and v | time offset, lever arm along the axis |
| Constant local ω and global a | time offset, lever arm along the axis |

- Global pose measurements do not remove these cases (§5.2, Lemma 5).
- The minimum is translation along one global axis and rotation about two axes. Online camera-IMU
  calibration is not recommended under planar motion (§4.5).
- Rig pushed on a cart: with general planar motion, rotation and time offset converged and the lever
  arm did not. In a circle, lever arm and time offset failed and rotation drifted (§8).
- A square path with abrupt speed changes gave good rotation and time offset. Semicircles did not.

## Code

None found.

## Read for

22 Dec 2026. General problem: which mount parameters a wheeled platform can recover from its own
motion. The report rules out the lever arm along the yaw axis under one-axis rotation, with or
without global poses. Its claim that rotation stays observable in pure translation is disputed by
[2503.00027](2503.00027.md). Read: abstract, §1, §4, §5.2, §7 opening, §§8–9.
