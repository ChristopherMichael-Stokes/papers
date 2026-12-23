# Deep geometry-aware camera self-calibration from video

Annika Hagemann, Moritz Knorr and Christoph Stiller, Bosch Research and KIT. ICCV 2023. The method
is called DroidCalib. Id: `hagemann-2023-deep`.
Source: <https://openaccess.thecvf.com/content/ICCV2023/papers/Hagemann_Deep_Geometry-Aware_Camera_Self-Calibration_from_Video_ICCV_2023_paper.pdf>

## What it does

- Adds intrinsics to the dense bundle adjustment inside DROID-SLAM, trained end to end (§3.2).
- Supports a pinhole model (fx, fy, cx, cy) and the unified model, which adds one distortion
  parameter α. Switching model needs no re-training (§4.4).

## Results

- Median mapping error, the pixel difference between two camera models (Table 1):

| Data | DroidCalib | COLMAP + SuperPoint + SuperGlue |
|---|---|---|
| TartanAir | 0.23 | 0.45 |
| EuRoC, rectified | 0.42 | 0.71 |
| TUM, rolling shutter | 3.09 | 4.10 |
| EuRoC, raw | 0.40 | 3.48 |

- Raw EuRoC with unknown intrinsics gives 0.014 m median trajectory error, against 0.018 m for
  DROID-SLAM on rectified images with reference intrinsics (Table 3).
- Orbital motion, pure translation and planar motion leave intrinsics unobservable for any method
  that uses only multi-view constraints (§4.5).

## Code

<https://github.com/boschresearch/DroidCalib> at `9a7174ae66c4dc4be4abdb5f6a819f1c0586a90d`, the
remote HEAD on 22 Dec 2026. Cloned at that commit, not read.

## Read for

22 Dec 2026. General problem: accurate intrinsics from video without a target. The method does well
with hand-held and drone motion. Its learned matching does not remove the planar-motion ambiguity,
and the authors say so. No ground-vehicle data. Read: abstract, introduction, related work,
§3.1–3.2, the training text, §4 and §5. Supplement not read.
