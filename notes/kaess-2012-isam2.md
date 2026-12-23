# iSAM2: Incremental Smoothing and Mapping Using the Bayes Tree

Michael Kaess, Hordur Johannsson, Richard Roberts, Viorela Ila, John Leonard, Frank Dellaert.
International Journal of Robotics Research (IJRR), 2012. Id `kaess-2012-isam2`. Source:
<https://www.cs.cmu.edu/~kaess/pub/Kaess12ijrr.pdf>, the author's copy: the draft manuscript dated
6 April 2011, "Submitted to IJRR", not the typeset journal version.

## What it does

- Solves the nonlinear least-squares problem argmin sum_i 0.5 ||h_i(Theta_i) - z_i||^2_Sigma_i
  (h_i: measurement function, z_i: measurement, Sigma_i: its covariance, Theta: the variables) over
  a factor graph that grows over time, and keeps the solution current after every batch of new
  measurements.
- Linearizing at Theta gives min_Delta ||A Delta - b||^2 (A: sparse measurement Jacobian, Delta:
  update to the variables). Eliminating the factor graph variable by variable (Alg. 2) yields a
  chordal Bayes net, which is the square root information matrix R. Grouping its conditionals into
  cliques gives the Bayes tree, a directed tree of conditionals P(F_k | S_k) (F_k: frontal
  variables, S_k: separator shared with the parent clique).
- Incremental update (Alg. 4): a new factor only changes the cliques containing its variables and
  their ancestors up to the root. That top is cut off, turned back into a factor graph, joined with
  the new factors, re-ordered, re-eliminated, and the untouched sub-trees ("orphans") are
  reattached.
- Incremental ordering (sec. 3.4): constrained COLAMD (CCOLAMD, a fill-reducing ordering with
  constraint groups) forces the most recently touched variables to the end of the ordering, so they
  sit near the root and the next update is cheap.
- Fluid relinearization (Alg. 5, 6): each variable keeps its own linearization point Theta_j. It is
  relinearized only when ||Delta_j|| >= beta (relinearization threshold). The Bayes tree stores
  cached marginal factors so elimination restarts mid-tree.
- Partial state update (Alg. 7): back-substitution starts at the root and descends into a sub-tree
  only if some variable in the clique changed by more than alpha (the wildfire threshold). The
  threshold is on the change of Delta, not on Delta itself.
- One iSAM2 step (Alg. 8): add factors, initialize new variables, mark variables by beta, redo the
  top of the tree, solve for Delta with the alpha rule, estimate = Theta (+) Delta.
- Complexity (sec. 4.3): O(1) per step for exploration with a constant number of constraints per
  pose; O(n^3) worst case with loop closures; O(n^1.5) for batch factorization of typical SLAM
  graphs (n: number of variables).

## Results

- Paper settings: alpha = 0.001, beta = 0.1, relinearization every 10 steps, CCOLAMD,
  single-threaded C++, incomplete Cholesky within each clique instead of QR, Intel 1.6 GHz i7-720
  laptop.
- Table 1, iSAM2 time per step, average / standard deviation / maximum in ms: City20000
  (2D pose graph) 16.1 / 65.6 / 1125; W10000 22.4 / 64.6 / 901; Manhattan 2.44 / 7.71 / 133;
  Intel 1.74 / 1.76 / 9.13; Killian Court 0.59 / 0.80 / 12.5; Victoria Park (landmarks)
  2.34 / 7.75 / 316; Trees10000 4.24 / 6.52 / 124; Sphere2500 (3D) 30.4 / 25.5 / 158; Torus10000
  35.2 / 45.7 / 487. The text states iSAM2 is consistently faster than SPA and similar to iSAM1.
  Read from text extracted with columns misaligned: only the first (iSAM2) value per row is taken.
- Fig. 9 / 10 (Manhattan, 3,500 steps): beta = 0.1 and alpha = 0.005 leave the normalized
  chi-square nearly unchanged against full relinearization and full back-substitution while cutting
  affected matrix entries and variables.
- Fig. 8: constrained ordering sharply cuts the number of variables affected per step against
  naive local COLAMD, at a small increase in fill-in.
- Fig. 15 (W10000): time split 46 % eliminate, 21 % relinearize, 20 % solve, 8 % reorder, 5 % other.
- Fig. 16: iSAM2's normalized chi-square error stays near the iterate-to-convergence least-squares
  solution, with small spikes from relinearizing only every 10 steps; iSAM1 (every 100 steps) has
  larger spikes.

## Code: GTSAM at 71a25ca

<https://github.com/borglab/gtsam> 4.3.0, commit 71a25ca36c084cbad1f872e812d6d97fbadfdb05. Paths are
under `gtsam/nonlinear/`.

Defaults:

- `ISAM2Params.h:313-316`: `ISAM2Params()` defaults are Gauss-Newton, relinearizeThreshold 0.1
  (`:235`, one double for all variables, or a per-variable-type vector), relinearizeSkip 10
  (`:237`), relinearization enabled, factorization CHOLESKY (`:249-260`), cacheLinearizedFactors
  true (`:267`). These equal the paper's beta = 0.1 and "every 10 steps".
- `ISAM2Params.h:36-47`: `ISAM2GaussNewtonParams` wildfireThreshold 0.001, the paper's alpha.
- `ISAM2Params.h:68-92`: `ISAM2DoglegParams` defaults: initialDelta (initial trust-region radius)
  1.0, wildfireThreshold 1e-5 (not the Gauss-Newton 0.001), adaptationMode SEARCH_EACH_ITERATION.
- `ISAM2Params.h:136-148`: `ISAM2DoglegLineSearchParams` (not in the paper): minDelta 0.02,
  maxDelta 0.5, wildfireThreshold 1e-4.
- `ISAM2Params.h:292, :306, :324-330`: findUnusedFactorSlots default false; enableAdaptiveReorder
  default false with adaptiveReorderThreshold 2.0.
- `IncrementalFixedLagSmoother.h:152-156`: its default `ISAM2Params` is `ISAM2Params()` with
  findUnusedFactorSlots = true.

Departures from the paper and details it leaves out:

- `ISAM2.cpp:477-478, 498-511`, `ISAM2-impl.h:134-138`: relinearization is checked only when
  `update_count % relinearizeSkip == 0`; the delta is brought up to date first (`updateDelta`)
  because the check needs it.
- `ISAM2-impl.h:343-351`, `:281-297`: the beta test uses the infinity norm (largest absolute
  component) of each variable's delta (`lpNorm<Infinity>() >= threshold`), where the paper writes
  ||Delta_j|| >= beta. Per-type threshold vectors are supported (`:352-365`).
- `ISAM2-impl.h:370-398`: `enablePartialRelinearizationCheck` (default off) checks in tree order
  and stops below a clique with no marked variable; the paper checks all variables. Keys in
  `fixedVariables` or `noRelinKeys` are removed from the set.
- `ISAM2Clique.cpp:172-180`, `:228-257`: the wildfire alpha test is also the infinity norm of the
  change in a clique's frontal deltas against the previous delta; a clique whose frontals are
  "replaced" always counts as changed; a clique that did not change has its old delta restored.
  The production traversal is non-recursive (`:261`).
- `ISAM2.cpp:129-176`: if the affected variables are at least 65 % of all variables
  (`kBatchThreshold = 0.65`, `:168`) the update does a full batch reorder and relinearization
  (`recalculateBatch`, `:191`). The paper has no such switch. `ISAM2.cpp:519-532` adds an optional
  adaptive batch reorder when the tree's nonzero count exceeds `adaptiveReorderThreshold` times the
  count after the last reorder.
- `ISAM2.cpp:341-378`: ordering is `Ordering::ColamdConstrained` with two groups: variables
  observed by new factors last, the rest first. The paper does not specify the group rule. A
  caller can override the groups through `constrainedKeys`.
- `ISAM2.cpp:810-901` (`updateDelta`): the paper has only a Gauss-Newton step; GTSAM adds a dogleg
  path (`:824-864`). It wildfire-updates a Newton step, computes the steepest-descent step from
  `gradientAtZero()` and the cached R times gradient (`ISAM2-impl.cpp:79-110`), then calls
  `DoglegOptimizerImpl::Iterate` with the stored trust-region radius and the error of the whole
  nonlinear graph at theta (`:853-856`). Each update takes one dogleg iteration. With
  SEARCH_EACH_ITERATION the radius grows to max(delta, 3 |dx_d|) when rho >= 0.75, stays for
  0.25 <= rho < 0.75, and halves below (`DoglegOptimizerImpl.h:180-215`; rho: actual over
  predicted error reduction). `forceFullSolve` sets the wildfire threshold to 0.
- `ISAM2.cpp:959-962`, `:904-911`: `getDelta()` and `calculateEstimate()` run `updateDelta`
  lazily, so back-substitution happens at the first read after an update, not inside `update`.
- `ISAM2Params.h:412-416`: elimination is `EliminatePreferCholesky` (Cholesky, QR for
  constrained noise models) or `EliminateQR`. The paper reports incomplete Cholesky per clique.
- `ISAM2.cpp:77-126`: relinearization reuses cached linear factors unless one of their keys is in
  the relinearized set.
- `ISAM2.cpp:556-796` (`marginalizeLeaves`): marginalizing leaf variables out of the Bayes tree
  into marginal factors is not in the paper; it is what makes a fixed-lag smoother possible.

`IncrementalFixedLagSmoother.{h,cpp}` (the copy under `gtsam_unstable/nonlinear/` is a forwarding
header with a deprecation warning):

- `IncrementalFixedLagSmoother.cpp:47-255`: each update validates removal indices and timestamps
  (`:61-89`), updates the key-timestamp map, finds variables older than
  `current_timestamp - smootherLag` (`:95-101`), forces them first in the elimination ordering
  (`createOrderingConstraints`, `:268-286`), calls one `isam_.update` (`:178-179`), then
  `isam_.marginalizeLeaves` (`:227`). The result reports `iterations = 1` (`:242`): one iSAM2 step
  per update.
- `IncrementalFixedLagSmoother.cpp:104-142, :210-213`: values with no factor that age out are
  removed directly from iSAM2 instead of marginalized.
- `IncrementalFixedLagSmoother.cpp:172-179`:
  `BayesTreeMarginalizationHelper::gatherAdditionalKeysToReEliminate` adds keys to re-eliminate so
  the marginalized variables are leaves of the tree.

## Read for: monocular visual-inertial odometry on a ground rover, 2026-12-16

The purpose: a monocular visual-inertial odometry for a small ground rover with its camera 0.2-1 m
above ground, running in real time, built on a GTSAM fixed-lag smoother; ground truth and GPS used
only for evaluation. This paper was read for an incremental solver fast enough to update the
smoother once per keyframe within the frame budget.

Agent judgement (2026-12-16).

- Meant to supply: iSAM2 through GTSAM's `IncrementalFixedLagSmoother`, with its relinearization
  threshold, relinearize skip, wildfire threshold and the dogleg trust-region variant.
- Kimera-VIO's values (relinearize threshold 0.01, skip 1, wildfire 0.001, a 0.1 deg first-pose yaw
  prior) differ from the paper's and GTSAM's defaults (0.1, 10); the paper tuned alpha, beta and
  skip on pose-graph SLAM datasets, not on a visual-inertial window.
- A visual-inertial window has a yaw gauge freedom: without a yaw prior it is singular in yaw, and
  Gauss-Newton has no step acceptance, so the dogleg variant suits it better.
- For a camera 0.2-1 m above ground: the paper's gains come from sparse pose graphs with local
  updates; a fixed lag of keyframes with features anchored in it is a different structure, where
  one update per keyframe is the expected use.
