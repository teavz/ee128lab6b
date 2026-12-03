
# EE128 Lab 6b: Rotary Inverted Pendulum Control

UC Berkeley | Fall 2026

## Objective

Implement and compare three controllers for the rotary inverted pendulum:

- Linear Quadratic Regulator (LQR)
- Reinforcement Learning (RL)
- Model Predictive Control (MPC)

## LQR Controller

The objective is to track a sinusoidal arm position while maintaining the pendulum upright.

The controller uses discrete-time LQR feedback with sinusoidal feedforward. The plant is linearized around the upright equilibrium, and an estimator reconstructs the unmeasured motor current.

### Files

- `setuplqr.m`: Initializes system parameters, LQR gains, feedforward coefficients, and current estimator.
- `rotpen_lqr.slx`: LQR simulation model.
- `plantLin.mat`: Linearized state-space model.
- `evaluate_lqr.m`: Runs the simulation, calculates performance metrics, and saves plots.
- `QuanserQube.slx`: Plant model library.
- `results/`: Simulation plots, metrics, and recording.

### Running the Simulation

Open MATLAB in the repository directory and run:

```matlab
addpath(pwd)
evaluate_lqr
```

To change the reference trajectory, modify the following parameters in `setuplqr.m`:

```matlab
amp = deg2rad(15);
freq = 0.1;
```

Results are automatically saved in `results/A<amplitude>_f<frequency>/`.

### Simulation Results

All experiments use the same LQR feedback gain and a 30-second simulation duration.

| Amplitude (deg) | Frequency (Hz) | RMSE (deg) | Max Pendulum Deviation (deg) | Peak Voltage (V) |
|---:|---:|---:|---:|---:|
| 15 | 0.1 | 0.435 | 0.636 | 0.277 |
| 30 | 0.1 | 0.838 | 1.271 | 0.553 |
| 15 | 0.2 | 0.732 | 1.167 | 0.525 |
| 30 | 0.2 | 1.364 | 2.334 | 1.050 |
| 30 | 0.3 | 1.968 | 3.040 | 1.443 |
| 45 | 0.3 | 2.940 | 4.555 | 2.165 |
| 45 | 0.5 | 4.374 | 7.049 | 2.721 |

### Representative Results

Amplitude: 30 degrees

Frequency: 0.2 Hz

![Trajectory Tracking](results/A30_f0.2/tracking.png)

![Pendulum Angle](results/A30_f0.2/pendulum.png)

![Motor Voltage](results/A30_f0.2/voltage.png)

[Simulation Recording](results/A30_f0.2/simulation.mp4)

### Limitations

- The pendulum is initialized upright.
- Swing-up is not implemented.
- Feedback currently uses ideal simulated state measurements.
- Hardware performance has not yet been evaluated.

## RL Controller

To be documented.

## MPC Controller

To be documented.

## Hardware Testing

Pending GSI approval and hardware validation.

The existing voltage limit of 6 V and arm angle limit of pi/2 radians must be preserved.

## Requirements

- MATLAB
- Simulink
- Simscape
- Simscape Multibody
- Simulink Control Design
- Control System Toolbox
- Reinforcement Learning Toolbox (RL implementation)
