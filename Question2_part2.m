clc; clear; close all;

Fs = 10;
Ts = 1 / Fs;
n = -50:50;
t = n * Ts;
xd = (0.2 .^ abs(t)) .* (sin(2.4 * pi * t) + cos(3.8 * pi * t));

[Xd, w] = DTFT(xd, n);
[y2, ny2] = expander(xd, n, 2);
[Y2, ~]   = DTFT(y2, ny2);

[y4, ny4] = expander(xd, n, 4);
[Y4, ~]   = DTFT(y4, ny4);

figure;
plot(w, abs(Xd), 'k', 'LineWidth', 1.4); hold on;
plot(w, abs(Y2), 'b', 'LineWidth', 1.4);
plot(w, abs(Y4), 'r', 'LineWidth', 1.4);
hold off;
title('Magnitude Spectrum Comparison for Different Expansion Factors L');
xlabel('\omega (rad/sample)');
ylabel('Magnitude');
legend('Original x_d[n] (L=1)', 'L = 2', 'L = 4');
grid on;


figure;
plot(w, angle(Xd), 'k', 'LineWidth', 1.2); hold on;
plot(w, angle(Y2), 'b', 'LineWidth', 1.2);
plot(w, angle(Y4), 'r', 'LineWidth', 1.2);
hold off;
title('Phase Spectrum Comparison for Different Expansion Factors L');
xlabel('\omega (rad/sample)');
ylabel('Phase (rad)');
legend('Original x_d[n] (L=1)', 'L = 2', 'L = 4');
grid on;