%% experiment_2xy.m
% 数值实验：初值问题 y' = 2xy, y(0) = 1，精确解 y = exp(x^2)
% 步长 h = 0.1，区间 [0, 0.5]
% 对比方法：显式 Euler（一阶）、二阶 Heun（预估-校正）、四阶经典 Runge-Kutta

clear; clc; close all;

f     = @(x, y) 2*x*y;      % 方程右端函数
exact = @(x) exp(x.^2);     % 精确解

a = 0; b = 0.5; y0 = 1; h = 0.1;
n = round((b - a)/h);
x = a + (0:n)*h;

% 依次调用三个单步格式迭代
yEuler = solve_ivp(@euler_step, f, x, y0, h);
yHeun  = solve_ivp(@heun_step,  f, x, y0, h);
yRK4   = solve_ivp(@rk4_step,   f, x, y0, h);

ye = exact(x);

% 数值解对照表
fprintf('初值问题 y'' = 2xy, y(0) = 1, h = 0.1\n\n');
fprintf('%6s  %13s  %13s  %13s  %13s\n', 'x', 'Euler', 'Heun', 'RK4', 'exact');
for i = 1:n+1
    fprintf('%6.1f  %13.9f  %13.9f  %13.9f  %13.9f\n', ...
        x(i), yEuler(i), yHeun(i), yRK4(i), ye(i));
end

% 误差表
fprintf('\n各节点绝对误差\n');
fprintf('%6s  %11s  %11s  %11s\n', 'x', '|E-Euler|', '|E-Heun|', '|E-RK4|');
for i = 1:n+1
    fprintf('%6.1f  %11.3e  %11.3e  %11.3e\n', x(i), ...
        abs(yEuler(i) - ye(i)), abs(yHeun(i) - ye(i)), abs(yRK4(i) - ye(i)));
end

fprintf('\n最大误差：Euler = %.3e, Heun = %.3e, RK4 = %.3e\n', ...
    max(abs(yEuler - ye)), max(abs(yHeun - ye)), max(abs(yRK4 - ye)));

% 绘图
xx = linspace(a, b, 200);
figure;
plot(xx, exact(xx), 'k-', 'LineWidth', 1.2); hold on;
plot(x, yEuler, 'go--', 'LineWidth', 1);
plot(x, yHeun,  'bo--', 'LineWidth', 1);
plot(x, yRK4,   'rs--', 'LineWidth', 1);
legend('精确解', '显式 Euler', '二阶 Heun', '四阶 R-K', 'Location', 'northwest');
xlabel('x'); ylabel('y');
title('y'' = 2xy, y(0) = 1, h = 0.1');
grid on;

%% ---- 局部函数 ----

function y = solve_ivp(stepper, f, x, y0, h)
% 从 x(1) 出发，用给定单步格式逐步推进到 x(end)
y = zeros(size(x));
y(1) = y0;
for i = 1:numel(x) - 1
    y(i+1) = stepper(f, x(i), y(i), h);
end
end

function y1 = euler_step(f, x, y, h)
% 显式 Euler
y1 = y + h*f(x, y);
end

function y1 = heun_step(f, x, y, h)
% 二阶 Heun 公式（Euler-梯形预估校正）
k1 = f(x, y);
k2 = f(x + h, y + h*k1);
y1 = y + h/2*(k1 + k2);
end

function y1 = rk4_step(f, x, y, h)
% 四阶经典 Runge-Kutta 公式
k1 = f(x, y);
k2 = f(x + h/2, y + h/2*k1);
k3 = f(x + h/2, y + h/2*k2);
k4 = f(x + h,   y + h*k3);
y1 = y + h/6*(k1 + 2*k2 + 2*k3 + k4);
end
