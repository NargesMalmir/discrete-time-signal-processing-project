clc; clear; close all;

fs = 250e6;       
Ts = 1 / fs;
N  = 256;         
n  = 0 : N - 1;    

f_axis = (-N/2 : N/2 - 1) * (fs / N) / 1e6;

%% 1. Given frequencies: f0 = {250*51/256, 250*51.5/256} MHz
f1 = (250e6 * 51)   / 256;   % Integer bin (No leakage)
f2 = (250e6 * 51.5) / 256;   % Non-integer bin (Leakage)

x1 = exp(1j * 2 * pi * f1 * n * Ts);
x2 = exp(1j * 2 * pi * f2 * n * Ts);

X1_dB = 20 * log10(abs(fftshift(fft(x1, N))));
X2_dB = 20 * log10(abs(fftshift(fft(x2, N))));

figure;
plot(f_axis, X1_dB, 'LineWidth', 1.2); hold on;
plot(f_axis, X2_dB, 'LineWidth', 1.2);
hold off;
title('Spectral Leakage Comparison (Given Frequencies)');
xlabel('Frequency [MHz]');
ylabel('|X(f)|^2 [dB]');
legend('No Leakage (k = 51)', 'Leakage (k = 51.5)');
xlim([-125, 125]);
grid on;

%% 2. Two Custom Examples: k = 80 (No Leakage) vs. k = -30.5 (Leakage)
f3 = (250e6 * 80)    / 256;  % 78.125 MHz (No leakage)
f4 = (250e6 * -30.5) / 256;  % -29.785 MHz (Leakage)

x3 = exp(1j * 2 * pi * f3 * n * Ts);
x4 = exp(1j * 2 * pi * f4 * n * Ts);

X3_dB = 20 * log10(abs(fftshift(fft(x3, N))));
X4_dB = 20 * log10(abs(fftshift(fft(x4, N))));

figure;
plot(f_axis, X3_dB, 'LineWidth', 1.2); hold on;
plot(f_axis, X4_dB, 'LineWidth', 1.2);
hold off;
title('Spectral Leakage Comparison (Custom Examples)');
xlabel('Frequency [MHz]');
ylabel('|X(f)|^2 [dB]');
legend('No Leakage (k = 80, f_0 = 78.125 MHz)', 'Leakage (k = -30.5, f_0 = -29.785 MHz)');
xlim([-125, 125]);
grid on;