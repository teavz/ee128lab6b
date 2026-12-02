clc;
clear;

Ts = 0.01;

volt_limit = 6;
theta_limit = pi/2;

motorResistance = 0.22;
dampingArm = 0.25;
dampingPendulum = 0.0007;
armCoulomb = 1e-6;
armBreakaway = armCoulomb;
velTau = 0.05;

theta0 = 0;
phi0 = 0;
dtheta0 = 0;
dphi0 = 0;

amp = deg2rad(30);
freq = 0.2;
omega = 2*pi*freq;

open_system('rotpen_lqr');
load('plantLin.mat');

% Transform to physical coordinates
T = [plantLin.C;
    0 0 0 0 1];

A = T*plantLin.A/T;
B = T*plantLin.B;

% Discretize
sys = c2d(ss(A,B,eye(5),zeros(5,1)),Ts);

Ad = sys.A;
Bd = sys.B;

% LQR weights
Q = diag([10 100 1 2 0.01]);
R = 1;

K = dlqr(Ad,Bd,Q,R);

% Sinusoidal feedforward
C = [1 0 0 0 0];
z = exp(1i*omega*Ts);

sol = [z*eye(5)-Ad, -Bd;
    C,           0] \ [zeros(5,1); amp];

X = sol(1:5);
U = sol(6);

ffSin = real(U + K*X);
ffCos = imag(U + K*X);

% Motor current estimator
Ai = Ad(5,:);
Bi = Bd(5);

% Verify stability
disp(K)
disp(eig(Ad-Bd*K))
disp(Ai(5))