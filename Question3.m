clc; clear; close all;

Fs = 10;
Ts = 1 / Fs;
n = -50:50;
t = n * Ts;
xd = (0.2 .^ abs(t)) .* (sin(2.4 * pi * t) + cos(3.8 * pi * t));


L = 4;
[xe, ne] = expander(xd, n, L);

y_ideal  = interpolate(xe, ne, L, 1); % Mode 1: Ideal
y_linear = interpolate(xe, ne, L, 2); % Mode 2: Linear
y_spline = interpolate(xe, ne, L, 3); % Mode 3: Custom cubicSpline

y_matlab_spline = spline(n, xd, ne / L);
max_error = max(abs(y_spline - y_matlab_spline));
fprintf('Maximum absolute difference between cubicSpline and MATLAB spline: %e\n', max_error);

figure;
plot(ne, y_spline, 'b-', 'LineWidth', 2); hold on;
plot(ne, y_matlab_spline, 'r--', 'LineWidth', 1.5);
stem(n * L, xd, 'k', 'filled', 'MarkerSize', 4);
hold off;
xlim([-40 40]); 
title('Comparison: Custom cubicSpline vs. MATLAB Built-in spline (L = 4)');
xlabel('Sample index n');
ylabel('Amplitude');
legend('Custom cubicSpline', 'MATLAB built-in spline', 'Original samples');
grid on;


figure;
stem(n * L, xd, 'k', 'filled', 'MarkerSize', 4); hold on;
plot(ne, y_ideal,  'g', 'LineWidth', 1.5);
plot(ne, y_linear, 'b', 'LineWidth', 1.5);
plot(ne, y_spline, 'r--', 'LineWidth', 1.5);
hold off;
xlim([-30 30]);
title('Time-Domain Comparison of Interpolation Modes (L = 4)');
xlabel('Sample index n');
ylabel('Amplitude');
legend('Original samples', 'Ideal (Mode 1)', 'Linear (Mode 2)', 'Cubic Spline (Mode 3)');
grid on;

[Xe, w]  = DTFT(xe, ne);
[Y1, ~]  = DTFT(y_ideal, ne);
[Y2, ~]  = DTFT(y_linear, ne);
[Y3, ~]  = DTFT(y_spline, ne);

figure;
plot(w, abs(Xe), 'k:', 'LineWidth', 1.2); hold on;
plot(w, abs(Y1), 'g',  'LineWidth', 1.5);
plot(w, abs(Y2), 'b',  'LineWidth', 1.5);
plot(w, abs(Y3), 'r--', 'LineWidth', 1.5);
hold off;
title('Magnitude Spectrum Comparison of Interpolation Modes (L = 4)');
xlabel('\omega (rad/sample)');
ylabel('Magnitude');
legend('Expanded x_e[n] (before filter)', 'Ideal (Mode 1)', 'Linear (Mode 2)', 'Cubic Spline (Mode 3)');
grid on;