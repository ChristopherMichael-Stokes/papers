# Scale Drift-Aware Large Scale Monocular SLAM

Strasdat, Montiel and Davison (Imperial College London, Universidad de Zaragoza), Robotics: Science
and Systems 2010. Source: <http://www.roboticsproceedings.org/rss06/p10.pdf>

## What it does

- Treats scale as a quantity that drifts, like rotation and translation.
- Tracks with bundle adjustment over a sliding window of keyframes.
- At a loop closure, optimizes a graph of seven-parameter similarities (Sim(3)) between keyframes,
  then refines the points alone.

## Results

- Outdoor loop with a hand-held, sideways-facing camera: 5952 images at 320×240, 766 keyframes,
  11,885 points and a 10-keyframe window (experiments).
- Relative scale changed by 1:0.37 around the loop. A six-parameter graph (SE(3)) closes the loop
  but leaves the scale error; the similarity graph removes it.
- The similarity graph took 0.57 s and the point refinement 0.25 s. Full bundle adjustment
  afterwards brought no notable further gain.
- The authors blame part of the drift on rough intrinsics and on points seen only briefly.
- In simulation (720 poses on a 10 m circle) scale drift grows with image noise. Sim(3) beats SE(3)
  even when scale changes by only 1–4%.

## Code

None recorded. The paper says source code is available online (text line 942); not opened.

## Read for 2026-12-22

Why does relative scale change along a monocular video, and can a local window prevent it, before
camera-IMU calibration? The paper is the primary source for scale as a drifting state, and shows
that sliding-window bundle adjustment alone does not hold it. The correction needs a loop closure.
Abstract and experiments read; other sections searched only.
