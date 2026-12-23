# Vision-aided inertial navigation system for ground vehicle localization (US11940277B2)

Stergios I. Roumeliotis, Kejian J. Wu, Chao Guo and Georgios Georgiou, University of Minnesota. US
patent, filed 29 May 2019 with priority 29 May 2018, granted 26 March 2024. Id: `wu-2024-vision`.
Source: <https://patents.google.com/patent/US11940277B2/en>

## What it does

- Analyses what a camera-IMU system on a ground vehicle cannot observe, then adds wheel odometry and
  approximate planar-motion constraints.
- Separates two restricted motions: constant local acceleration, and no rotation.
- Works on the null space of the linearised observability matrix. The derivation is shown for one
  feature.

## Results

- Scale is unobservable if and only if local linear acceleration is constant (Eqs. 5–6). The text
  names motion on a circle as an example.
- A change of scale is absorbed by the accelerometer bias, b′a = ba − (α−1)·Ia (Eq. 27).
- Without rotation, all three DoF of global orientation are unobservable, not only yaw (Eqs. 31–32).
- Wheel-encoder velocities make the scale direction observable. The measurements may be
  low-frequency, noisy or intermittent.
- No accuracy figures were found in the sections read.

## Code

None found.

## Read for

22 Dec 2026. General problem: when a camera and IMU on wheels can recover metric scale. The
derivation shows that straight driving at constant speed or acceleration, and an arc at constant
speed, give no scale when accelerometer bias is unknown. Real motion only approximates these cases,
so the result predicts poor conditioning, not a specific error.

Search results tie this patent to "VINS on Wheels" (ICRA 2017). That paper returned HTTP 403 and was
not read, Read: bibliographic data and the observability passages, Eqs. 5–37 and the wheel-encoder
text near Eq. 56. Claims and figures not read. The page's extracted equations lose some symbols.
