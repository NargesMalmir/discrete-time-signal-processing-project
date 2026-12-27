clc; clear; close all;

%% Part A: Analysis for fs = 15 Hz
fs = 15;
Ts = 1 / fs;
n = 0 : fs - 1;          
t = n * Ts;


t_fine = 0 : 0.001 : 1 - 0.001;
u_fine = (0.99 .^ t_fine) .* (sin(4.4 * pi * t_fine) - cos(1.4 * pi * t_fine));

ud = (0.99 .^ t) .* (sin(4.4 * pi * t) - cos(1.4 * pi * t));

figure;
plot(t_fine, u_fine, 'k-', 'LineWidth', 1.2); hold on;
stem(t, ud, 'r', 'filled', 'LineWidth', 1.2);
hold off;
title('Continuous Signal u(t) and Sampled Signal u_d[n] (f_s = 15 Hz)');
xlabel('Time t (sec)');
ylabel('Amplitude');
legend('u(t)', 'Samples u_d[n]');
grid on;

[Ud, w] = DTFT(ud, n);
figure;
plot(w, abs(Ud), 'b', 'LineWidth', 1.5);
title('Magnitude Spectrum |U_d(e^{j\omega})| for f_s = 15 Hz');
xlabel('\omega (rad/sample)');
ylabel('Magnitude');
grid on;

[uc, nc] = compressor(ud, n, 2);
[ue, ne] = expander(uc, nc, 2);

u_hat_ideal  = interpolate(ue, ne, 2, 1); % Mode 1: Ideal
u_hat_linear = interpolate(ue, ne, 2, 2); % Mode 2: Linear
u_hat_spline = interpolate(ue, ne, 2, 3); % Mode 3: Cubic Spline


figure;
plot(n, ud, 'ko-', 'LineWidth', 1.5); hold on;
plot(ne, u_hat_ideal,  'g--', 'LineWidth', 1.4);
plot(ne, u_hat_linear, 'b-.', 'LineWidth', 1.4);
plot(ne, u_hat_spline, 'r:',  'LineWidth', 1.6);
hold off;
title('Original u_d[n] vs. Reconstructed Signals (f_s = 15 Hz)');
xlabel('Sample index n');
ylabel('Amplitude');
legend('Original u_d[n]', 'Ideal (Mode 1)', 'Linear (Mode 2)', 'Cubic Spline (Mode 3)');
grid on;


rmse_ideal_15  = sqrt(mean((ud - u_hat_ideal).^2));
rmse_linear_15 = sqrt(mean((ud - u_hat_linear).^2));
rmse_spline_15 = sqrt(mean((ud - u_hat_spline).^2));

fprintf('--- RMSE Results for fs = 15 Hz ---\n');
fprintf('Ideal Interpolation:        %.4f\n', rmse_ideal_15);
fprintf('Linear Interpolation:       %.4f\n', rmse_linear_15);
fprintf('Cubic Spline Interpolation: %.4f\n\n', rmse_spline_15);

%% Part B: Repeat for fs = {21, 33, 45} Hz
fs_list = [15, 21, 33, 45];
fprintf('fs (Hz) | Ideal RMSE | Linear RMSE | Cubic Spline RMSE\n');
fprintf('------------------------------------------------------\n');

for fs_val = fs_list
    n_temp = 0 : fs_val - 1;
    t_temp = n_temp / fs_val;
    ud_temp = (0.99 .^ t_temp) .* (sin(4.4 * pi * t_temp) - cos(1.4 * pi * t_temp));
 
    [uc_temp, nc_temp] = compressor(ud_temp, n_temp, 2);
    [ue_temp, ne_temp] = expander(uc_temp, nc_temp, 2);
    
  
    u1 = interpolate(ue_temp, ne_temp, 2, 1);
    u2 = interpolate(ue_temp, ne_temp, 2, 2);
    u3 = interpolate(ue_temp, ne_temp, 2, 3);
    
  
    err1 = sqrt(mean((ud_temp - u1).^2));
    err2 = sqrt(mean((ud_temp - u2).^2));
    err3 = sqrt(mean((ud_temp - u3).^2));
    
    fprintf('%7d | %10.4f | %11.4f | %17.4f\n', fs_val, err1, err2, err3);
end