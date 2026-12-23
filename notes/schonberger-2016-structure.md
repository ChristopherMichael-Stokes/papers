# Structure-from-Motion Revisited

Johannes L. Schönberger, Jan-Michael Frahm. CVPR, 2016. Id `schonberger-2016-structure`. Source:
<https://openaccess.thecvf.com/content_cvpr_2016/papers/Schonberger_Structure-From-Motion_Revisited_CVPR_2016_paper.pdf>.

## What it does

Incremental structure from motion (SfM) from unordered photos: feature extraction, matching,
geometric verification, then a loop that seeds a two-view model, registers one image at a time
(PnP, Perspective-n-Point), triangulates and refines by bundle adjustment (BA). Five additions:

- Scene-graph augmentation (sec. 4.1): each verified pair is labelled general, panoramic or planar
  from fundamental, essential and homography inlier counts; watermark pairs are dropped. Seeding
  and triangulation skip panoramic pairs.
- Next best view (sec. 4.2): a pyramid of grids with K_l = 2^l cells per side, l = 1..L; a cell is
  full once a triangulated point falls in it and adds w_l = K_l^2 to the image score S. The image
  with the highest S registers next.
- Triangulation (sec. 4.3): RANSAC over a feature track with two-view DLT (direct linear transform)
  minimal sets, a triangulation-angle test, a positive-depth test and a reprojection threshold t;
  the consensus set is removed and the search recurses until fewer than 3 observations remain.
- BA (sec. 4.4): local BA on the most-connected images after each registration, global BA after the
  model grows by a percentage; Cauchy loss in local BA; sparse direct solver up to a few hundred
  cameras, preconditioned conjugate gradients above. E = sum_j rho_j(|pi(P_c, X_k) - x_j|^2)
  (pi: projection, P_c: camera pose, X_k: point, x_j: keypoint, rho_j: robust loss). Focal and
  distortion free; principal point fixed at the image centre. Re-triangulation before and after
  global BA; BA, re-triangulation and filtering iterate until the changes diminish.
- Redundant view mining (sec. 4.5): unaffected cameras are grouped by visibility overlap
  V_ab = |v_a AND v_b| / |v_a OR v_b| into groups parameterised as one camera in BA.

## Results

- 17 Internet-photo datasets, 144,953 images, RootSIFT features, 100 nearest neighbours per image by
  vocabulary tree.
- Rome (74,394 images): 20,918 registered (Bundler 13,455, VisualSFM 14,797); 10,912 s against
  6,012 s for VisualSFM. Quad (6,514 images): 5,860 registered; median camera-position error DISCO
  1.16 m, Bundler 1.01 m, VisualSFM 0.89 m, this method 0.85 m.
- Run time slightly worse than VisualSFM, more than 50x faster than Bundler; Theia (global SfM) is
  fastest but registers fewer images.
- Triangulation on Dubrovnik (2.9 M tracks): the RANSAC variant gives marginally shorter tracks than
  exhaustive sampling at 10-40x lower cost (angle 2 deg, t = 8 px, epsilon_0 = 0.03).
- Redundant view mining: run-time speed-up 5 / 14 / 32 % at V = 0.6 / 0.3 / 0.1; mean reprojection
  error 0.26 px (standard BA) to 0.27 / 0.28 / 0.29 px.
- Next best view (Quad, L = 6): the pyramid score gives the lowest median error.

## Code: colmap at 4.2.1 (bd1fcf6)

<https://github.com/colmap/colmap> tag 4.2.1, bd1fcf654d2dd8fefa1466999c190a246f83f4b9
(2026-09-29). Paths under `src/colmap/`.

Matching (`pycolmap.match_sequential` is
`src/pycolmap/pipeline/match_features.cc:324-340`):

- `controllers/pairing.h:87-92, 128`: sequential `overlap = 10`, `quadratic_overlap = true`, loop
  detection off.
- `controllers/pairing.cc:580-604`: with `quadratic_overlap` image i pairs only with i + 2^k,
  k = 0..9 (offsets 1, 2, 4, ..., 512); the linear neighbours i + 1..i + 10 are in the `else` branch.
- `controllers/pairing.cc:611-625`: order is the sort by image name.
- `feature/sift.h`: `max_ratio = 0.8`, `max_distance = 0.7`, `cross_check = true`;
  `:43-98` SIFT `max_num_features = 8192`, `num_octaves = 4`, `peak_threshold = 0.02/3`,
  `edge_threshold = 10`, RootSIFT normalisation.
- `estimators/two_view_geometry.h:47-58`: `min_num_inliers = 15`, `min_E_F_inlier_ratio = 0.95`,
  `max_H_inlier_ratio = 0.8`, watermark detection on (0.7, border 0.1): values the paper omits.
- `controllers/image_reader.h:63, 83`: `SIMPLE_RADIAL`, default focal 1.2 x long side;
  `image_reader.cc:85-90`: given `camera_params` set `has_prior_focal_length`.

Initial pair:

- `sfm/incremental_mapper_impl.cc:104-188`: first images sorted by prior-focal flag then
  correspondence count, each tried at most 2 times; second images share at least 100
  correspondences.
- `sfm/incremental_mapper_impl.cc:655-712`, `sfm/incremental_mapper.h:70-83`: `init_max_error = 4.0`
  px; rejected if inliers < 100, forward motion |t_z| >= 0.95 or angle <= `init_min_tri_angle = 16`
  deg. The paper's panoramic and planar labels appear only through this angle test.
  `controllers/incremental_pipeline.h:49`: `init_num_trials = 200`.

Next view:

- `sfm/incremental_mapper.h:165-168`: default `MIN_UNCERTAINTY`, the pyramid score.
- `scene/visibility_pyramid.cc:36-71`: six levels (2..64 cells per side), weight K_l^2, updated
  online.
- `sfm/incremental_mapper_impl.cc:294-362`: candidates need at least 30 visible points and fewer
  than 3 failed tries. Not in the paper.
- `controllers/incremental_pipeline.cc:600-665`: structure-less registration fallback (2D-2D),
  `structure_less_registration_fallback = true` (`incremental_pipeline.h:57`). Not in the paper.
- `sfm/incremental_mapper.cc:357-440`, `incremental_mapper.h:86-98`: absolute pose
  `abs_pose_max_error = 12.0` px, `abs_pose_min_inlier_ratio = 0.25`.

Triangulation:

- `sfm/incremental_triangulator.h:45-88`: `create_max_angle_error = 2.0` deg,
  `merge_max_reproj_error = 4.0` px, `complete_max_reproj_error = 4.0` px, `min_angle = 1.5` deg,
  `ignore_two_view_tracks = true`.
- `sfm/incremental_triangulator.cc:495-540`: the paper's recursive RANSAC, recursing while at least
  3 observations remain.
- Departure: the RANSAC residual is angular error, 2 deg (`estimators/triangulation.h:124-141`),
  not the paper's 8 px; confidence 0.9999, LO-RANSAC (`estimators/triangulation.cc:187`); tracks of
  at most 15 observations are sampled exhaustively (`incremental_triangulator.cc:59-62`).

Bundle adjustment:

- `sfm/incremental_mapper_impl.cc:366-538`, `incremental_mapper.h:101-104`: local BA over the new
  image and its 5 most-connected images, `ba_local_min_tri_angle = 6` deg relaxed over 8 steps.
- `sfm/incremental_mapper.cc:1039-1056`: intrinsics are held constant in local BA unless the local
  images are all of the camera's images; with one shared camera intrinsics move in local BA only
  while the model is small.
- `controllers/incremental_pipeline.h:88-105`: global BA when frames grow by 1.1x or 500 frames, or
  points by 1.1x or 250,000; `controllers/incremental_pipeline.cc:47-48`: Ceres caps 25 (local) and
  50 (global) iterations.
- `sfm/incremental_mapper.cc:1255-1337`: the paper's iterated BA, re-triangulation and filtering.
- Departure, loss: soft-L1 (scale 1.0) only in the first local refinement
  (`incremental_pipeline.cc:222-224`), then squared loss (`incremental_mapper.cc:1288-1291`); global
  BA squared (`incremental_pipeline.cc:272-273`). The paper says Cauchy in local BA.
- Departure, solver: dense Schur up to 50 images, sparse Schur up to 1,000, iterative Schur with
  Schur-Jacobi above (`estimators/bundle_adjustment_ceres.cc:204-211`).
- Departure: redundant view mining is not implemented as camera grouping; the option
  `ba_global_ignore_redundant_points3D` (default false, `incremental_mapper.cc:1180-1245`) drops
  low-gain points from BA instead.
- `incremental_mapper.h:121-129`: filter 4.0 px and 1.5 deg; bogus camera if focal ratio outside
  [0.1, 10] or any distortion parameter |value| > 1 (`sensor/models.h:1071-1120`).
- `controllers/incremental_pipeline.h:100-103`: `ba_refine_principal_point = false`, as the paper.
- Beyond the paper: multiple sub-models, rigs, pose priors, a global mapper (`sfm/global_mapper.cc`,
  not read).

Camera models:

- `sensor/models.h:551-556, 1625-1680`: `OPENCV_FISHEYE` (fx, fy, cx, cy, k1..k4),
  theta_d = theta (1 + k1 theta^2 + k2 theta^4 + k3 theta^6 + k4 theta^8); projection requires
  positive depth (`:278-285`), so rays at or beyond 90 deg do not project.
- `sensor/models.h:1139-1190`: `IterativeUndistortion` is Newton's method, at most 100 iterations,
  step stop 1e-10, trust radius max(0.1 |x|, 0.1); non-convergence makes the point unusable
  (`:1649-1658`).
- `sensor/models.h:520-535`: `OPENCV` = fx, fy, cx, cy, k1, k2, p1, p2.

## Read for: target-free camera calibration, 2026-12-16

The purpose: target-free offline calibration of a monocular camera and IMU from a short recording
of a small ground rover or a hand-carried rig, with no board. COLMAP was read as the SfM engine
for two steps: self-calibrating the camera intrinsics, and reconstructing the camera trajectory
with the intrinsics fixed for the camera-IMU solve.

Agent judgement (2026-12-16).

- Meant to supply: SIFT features, sequential matching and the incremental mapper through pycolmap;
  a final global bundle adjustment that also refines the principal point, which COLMAP holds fixed
  (`ba_refine_principal_point = false`).
- Sequential matching with `quadratic_overlap = true` pairs only offsets 1, 2, 4, ..., 512, not the
  next 10 frames; pairs follow the sorted image name, so names must sort in time order.
- `OPENCV_FISHEYE` cannot project rays at 90 deg or beyond and flags distortion coefficients above
  1 as bogus, which bounds usable lenses.
- For a camera 0.2-1 m above ground: the paper's setting is unordered wide-baseline photos; rover
  frames are ordered, small-baseline, mostly planar forward motion over repetitive ground. The
  16 deg initial-pair angle, the 0.95 forward-motion limit and the 1.5 deg triangulation angle are
  the thresholds forward motion stresses.
- The global mapper (GLOMAP) is outside this paper.

## Owner's judgement

- 2026-12-13: prefers target-free structure from motion to an AprilGrid, for its simpler setup.
- 2026-12-14: favours the global mapper over the incremental one.

## Read for · registration against persistent points, 21 December 2026

Section 3 and `src/colmap/sfm/incremental_mapper.cc:296–334,431–440`
at the recorded revision use explicit feature correspondences to retrieve
existing triangulated points from registered images. Assessment on
21 December 2026. This fits the current camera from 2D–3D correspondences.
Registering two sets of predicted 3D samples introduces a relative scale
estimate absent from this pose step.

## Read for · adjustment of assembled maps, 22 December 2026

COLMAP 4.2.1 at bd1fcf654d2dd8fefa1466999c190a246f83f4b9
recommends global adjustment of a merged model in `doc/faq.rst:390–407`.
`src/colmap/controllers/hierarchical_pipeline.cc:266–282` ends with
merging and an error update. The separate global adjustment controller
in `src/colmap/controllers/bundle_adjustment.cc:58–79` filters observations
behind cameras and solves using all registered images. The paper's
incremental refinement in §4.4 also includes retriangulation.
