# Non-Parametric Extrinsic and Intrinsic Calibration of Visual-Inertial Sensor Systems

Nikolic, Burri, Gilitschenski, Nieto and Siegwart, IEEE Sensors Journal 16(13), 2016,
[article](https://doi.org/10.1109/JSEN.2016.2556662). Source: <https://tisl.cs.utoronto.ca/publication/201607-sensors-calibration/sensors16-calibration.pdf>

## What it does

- Maximum-likelihood fit of a camera-IMU rig in front of a checkerboard. The state is kept at the
  image times and the IMU is integrated between them, with no spline.
- Also fits, as fixed unknowns: gyro scale and misalignment, gyro sensitivity to acceleration,
  accelerometer scale and six small misalignment angles (so gyro and accelerometer axes may differ),
  and one delay between the camera and the IMU (eq. 10).
- Puts the IMU delay down to the sensors' internal low-pass filters, typically below 1 ms to 30 ms or
  more, and lumps gyro and accelerometer into one constant delay (§III-C2).
- Measures the IMU noise beforehand from a recording at rest, with no tuning. Image noise is set to
  1/5 px. The camera lens is calibrated beforehand and held fixed.

## Results

- 50 recordings of 20 s with an MPU9150 (consumer IMU, 800 Hz) and global-shutter cameras: spread
  below 1 mm and 1 mrad in the mount, and about 10 µs in the delay, with IMU scale and misalignment
  fitted (§V-C, V-D).
- Without them the mount carries a significant bias and spreads more (Fig. 6, §V-C). Against the
  board's drawing a mean 1.87 mm remains on one axis.
- MPU9150 gyros: up to 1% scale error and 1.5° misalignment. Accelerometers slightly less (§V-E).
- A spline-based method (extended Kalibr) reaches comparable accuracy, with a few outliers.

## Code

None linked in the paper.

## Read for 2026-12-22

Whether a gyro that runs late against its accelerometer is known and can be fitted, for a camera-IMU
fit without a checkerboard on a ground vehicle. The paper supports filter delays of the size in
question, but fits one delay for the whole IMU, not one per sensor. Its precision comes from
excited hand-held motion in front of a target, and says nothing about near-planar driving. Read in
full, except the reference list and the tables, whose numbers the text extraction drops.
