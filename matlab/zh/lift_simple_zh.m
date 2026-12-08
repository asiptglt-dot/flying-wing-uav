%% 飞翼升力：简单计算
% Asier Álvarez González。报告《Design and Construction of a Flying-Wing UAV》附录 B。
% 用经典公式 L = 1/2 * rho * V^2 * S * CL 计算升力。
clear; clc; close all;

%% 1. 数据
rho  = 1.225;        % 海平面空气密度 (kg/m^3)
S    = 0.206;        % 在 STL 模型上测得的机翼面积 (m^2)
b    = 1.387;        % 不含翼梢小翼的翼展 (m)
AR   = b^2/S;        % 展弦比
a0   = 2*pi;         % 翼型升力线斜率 (1/rad)，薄翼型理论
aL0  = -0.85;        % V13009 翼型的零升迎角（度）
V     = 8:2:20;      % 飞行速度 (m/s)
alpha = [2 4 6 8];   % 迎角（度）

%% 2. 从翼型到机翼
% 有限翼展机翼的升力比翼型小，因为空气会从翼尖绕过。
% 有限翼展公式（Prandtl）：
a  = a0/(1 + a0/(pi*AR));                 % 机翼升力线斜率 (1/rad)
CL = a*deg2rad(alpha - aL0);              % 机翼升力系数

fprintf('展弦比 AR = %.2f\n', AR);
fprintf('翼型斜率 = %.2f /rad，机翼斜率 = %.2f /rad\n', a0, a);

%% 3. 升力
L = 0.5*rho*(V').^2*S*CL;                 % 行：速度，列：迎角 (N)
disp(array2table(round(L,2), 'VariableNames', compose('alpha_%d', alpha), ...
     'RowNames', compose('V_%d', V)));

CL4 = a*deg2rad(4 - aL0);
L12 = 0.5*rho*12^2*S*CL4;
fprintf('12 m/s、4 度时：CL = %.3f，L = %.2f N（约 %.0f g）\n', CL4, L12, 1000*L12/9.81);

%% 4. 图表
figure;
plot(V, L, 'o-', 'LineWidth', 1.5); grid on;
xlabel('飞行速度 V (m/s)'); ylabel('升力 L (N)');
legend(compose('\\alpha = %d°', alpha), 'Location', 'northwest');
title('机翼升力');
