%% Sustentación del ala volante: cálculo sencillo
% Asier Álvarez González. Anexo B del trabajo "Design and Construction of a Flying-Wing UAV".
% Calcula la sustentación con la ecuación clásica L = 1/2 * rho * V^2 * S * CL.
clear; clc; close all;

%% 1. Datos
rho  = 1.225;        % densidad del aire a nivel del mar (kg/m^3)
S    = 0.206;        % superficie alar medida en el modelo STL (m^2)
b    = 1.387;        % envergadura sin winglets (m)
AR   = b^2/S;        % alargamiento
a0   = 2*pi;         % pendiente de sustentación del perfil (1/rad), teoría del perfil delgado
aL0  = -0.85;        % ángulo de sustentación nula del perfil V13009 (grados)
V     = 8:2:20;      % velocidades de vuelo (m/s)
alpha = [2 4 6 8];   % ángulos de ataque (grados)

%% 2. Del perfil al ala
% Un ala finita sustenta menos que el perfil, porque el aire se escapa por las puntas.
% Fórmula del ala finita (Prandtl):
a  = a0/(1 + a0/(pi*AR));                 % pendiente del ala (1/rad)
CL = a*deg2rad(alpha - aL0);              % coeficiente de sustentación del ala

fprintf('Alargamiento AR = %.2f\n', AR);
fprintf('Pendiente del perfil = %.2f /rad, pendiente del ala = %.2f /rad\n', a0, a);

%% 3. Sustentación
L = 0.5*rho*(V').^2*S*CL;                 % filas: velocidades, columnas: ángulos (N)
disp(array2table(round(L,2), 'VariableNames', compose('alpha_%d', alpha), ...
     'RowNames', compose('V_%d', V)));

CL4 = a*deg2rad(4 - aL0);
L12 = 0.5*rho*12^2*S*CL4;
fprintf('A 12 m/s y 4 grados: CL = %.3f, L = %.2f N (unos %.0f g)\n', CL4, L12, 1000*L12/9.81);

%% 4. Gráfica
figure;
plot(V, L, 'o-', 'LineWidth', 1.5); grid on;
xlabel('Velocidad de vuelo V (m/s)'); ylabel('Sustentación L (N)');
legend(compose('\\alpha = %d°', alpha), 'Location', 'northwest');
title('Sustentación del ala');
