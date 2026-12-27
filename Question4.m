clc; clear; close all;

w = linspace(-5*pi, 5*pi, 3000);

%% 1. Sampling above Nyquist rate (fs = 25 Hz > 22 Hz)
fs_nyq = 25;
t_nyq = -5 : (1/fs_nyq) : 5;
x_nyq = 2 * (sinc(t_nyq).^2) .* cos(20 * pi * t_nyq);

n_nyq = round(t_nyq * fs_nyq);
X_nyq = x_nyq * exp(-1j * (n_nyq' * w));

figure;
plot(w, abs(X_nyq), 'k', 'LineWidth', 1.5);
title('DTFT Magnitude Above Nyquist Rate (f_s = 25 Hz)');
xlabel('\omega (rad/sample)');
ylabel('|X(e^{j\omega})|');
xlim([-5*pi, 5*pi]);
grid on;

%% 2. Bandpass Sampling for fs = {7, 8, 10, 12} Hz
fs_list = [7, 8, 10, 12];

figure;
for idx = 1:length(fs_list)
    fs = fs_list(idx);
    t = -5 : (1/fs) : 5;
    n = round(t * fs);
    
    x = 2 * (sinc(t).^2) .* cos(20 * pi * t);
    X = x * exp(-1j * (n' * w));
    
    subplot(2, 2, idx);
    plot(w, abs(X), 'b', 'LineWidth', 1.4);
    title(['DTFT Magnitude for f_s = ', num2str(fs), ' Hz']);
    xlabel('\omega (rad/sample)');
    ylabel('|X(e^{j\omega})|');
    xlim([-5*pi, 5*pi]);
    grid on;
end