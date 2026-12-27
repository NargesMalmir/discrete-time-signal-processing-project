clc; clear; close all;

% 1. Sampling parameters
Fs = 10;               
Ts = 1 / Fs;           
n = -50:50;             
t = n * Ts;            

% 2. Generate discrete signal xd[n]
xd = (0.2 .^ abs(t)) .* (sin(2.4 * pi * t) + cos(3.8 * pi * t));

% 3. Compute DTFT of original discrete signal xd[n]
[Xd, w] = DTFT(xd, n);

% 4. Compress signal for M = 2, 6, 12 and compute their DTFTs
[y2, ny2]   = compressor(xd, n, 2);
[Y2, ~]     = DTFT(y2, ny2);

[y6, ny6]   = compressor(xd, n, 6);
[Y6, ~]     = DTFT(y6, ny6);

[y12, ny12] = compressor(xd, n, 12);
[Y12, ~]    = DTFT(y12, ny12);

% 5. Plot Magnitude 
figure;
plot(w, abs(Xd), 'k', 'LineWidth', 1.5); hold on;
plot(w, abs(Y2), 'b', 'LineWidth', 1.5);
plot(w, abs(Y6), 'r', 'LineWidth', 1.5);
plot(w, abs(Y12), 'g', 'LineWidth', 1.5);
hold off;
title('Magnitude Spectrum Comparison for Different Compression Factors M');
xlabel('\omega (rad/sample)');
ylabel('Magnitude');
legend('Original x_d[n] (M=1)', 'M = 2', 'M = 6', 'M = 12');
grid on;

% 6. Plot Phase 
figure;
plot(w, angle(Xd), 'k', 'LineWidth', 1.2); hold on;
plot(w, angle(Y2), 'b', 'LineWidth', 1.2);
plot(w, angle(Y6), 'r', 'LineWidth', 1.2);
plot(w, angle(Y12), 'g', 'LineWidth', 1.2);
hold off;
title('Phase Spectrum Comparison for Different Compression Factors M');
xlabel('\omega (rad/sample)');
ylabel('Phase (rad)');
legend('Original x_d[n] (M=1)', 'M = 2', 'M = 6', 'M = 12');
grid on;