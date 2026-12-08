%% Lift of the flying wing: simple calculation
% Asier Álvarez González. Annex B of the report "Design and Construction of a Flying-Wing UAV".
% Calculates the lift with the classic equation L = 1/2 * rho * V^2 * S * CL.
clear; clc; close all;

%% 1. Data
rho  = 1.225;        % air density at sea level (kg/m^3)
S    = 0.206;        % wing area measured on the STL model (m^2)
b    = 1.387;        % wingspan without winglets (m)
AR   = b^2/S;        % aspect ratio
a0   = 2*pi;         % lift-curve slope of the airfoil (1/rad), thin-airfoil theory
aL0  = -0.85;        % zero-lift angle of the V13009 airfoil (deg)
V     = 8:2:20;      % flight speeds (m/s)
alpha = [2 4 6 8];   % angles of attack (deg)

%% 2. From the airfoil to the wing
% A finite wing lifts less than its airfoil, because air escapes around the wingtips.
% Finite-wing formula (Prandtl):
a  = a0/(1 + a0/(pi*AR));                 % lift-curve slope of the wing (1/rad)
CL = a*deg2rad(alpha - aL0);              % lift coefficient of the wing

fprintf('Aspect ratio AR = %.2f\n', AR);
fprintf('Airfoil slope = %.2f /rad, wing slope = %.2f /rad\n', a0, a);

%% 3. Lift
L = 0.5*rho*(V').^2*S*CL;                 % rows: speeds, columns: angles (N)
disp(array2table(round(L,2), 'VariableNames', compose('alpha_%d', alpha), ...
     'RowNames', compose('V_%d', V)));

CL4 = a*deg2rad(4 - aL0);
L12 = 0.5*rho*12^2*S*CL4;
fprintf('At 12 m/s and 4 deg: CL = %.3f, L = %.2f N (about %.0f g)\n', CL4, L12, 1000*L12/9.81);

%% 4. Plot
figure;
plot(V, L, 'o-', 'LineWidth', 1.5); grid on;
xlabel('Flight speed V (m/s)'); ylabel('Lift L (N)');
legend(compose('\\alpha = %d°', alpha), 'Location', 'northwest');
title('Wing lift');
