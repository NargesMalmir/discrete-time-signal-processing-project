clc; clear; close all;

% First Signal 
n1 = 0:49;
x1 = 1 + exp(1j * 3.5 * (n1 - 1.2));
[X1, w] = DTFT(x1, n1);

figure;
subplot(2,1,1);
plot(w, abs(X1), 'LineWidth', 1.5);
title('Magnitude of the first signal');
xlabel('\omega (rad/sample)');
ylabel('|X_1(e^{j\omega})|');
grid on;

subplot(2,1,2);
plot(w, angle(X1), 'LineWidth', 1.5);
title('Phase of the first signal');
xlabel('\omega (rad/sample)');
ylabel('\angle X_1(e^{j\omega}) (rad)');
grid on;

% Second Signal 
n2 = -50:50;
x2 = (0.8j) .^ abs(n2);
[X2, w] = DTFT(x2, n2);

figure;
subplot(2,1,1);
plot(w, abs(X2), 'LineWidth', 1.5);
title('Magnitude of the second signal');
xlabel('\omega (rad/sample)');
ylabel('|X_2(e^{j\omega})|');
grid on;

subplot(2,1,2);
plot(w, angle(X2), 'LineWidth', 1.5);
ylim([-pi, pi]);
title('Phase of the second signal');
xlabel('\omega (rad/sample)');
ylabel('\angle X_2(e^{j\omega}) (rad)');
grid on;


% Third Signal
n3 = -2:60;
x3 = (n3 .^ 2) .* (0.67 .^ n3);
[X3, w] = DTFT(x3, n3);

figure;
subplot(2,1,1);
plot(w, abs(X3), 'LineWidth', 1.5);
title('Magnitude of the third signal');
xlabel('\omega (rad/sample)');
ylabel('|X_3(e^{j\omega})|');
grid on;

subplot(2,1,2);
plot(w, angle(X3), 'LineWidth', 1.5);
title('Phase of the third signal');
xlabel('\omega (rad/sample)');
ylabel('\angle X_3(e^{j\omega}) (rad)');
grid on;

% Forth Signal 
n4 = 0:60;
x4 = (0.8 .^ n4) .* (sin(0.67 * pi * n4) + cos(0.1 * pi * n4));
[X4, w] = DTFT(x4, n4);

figure;
subplot(2,1,1);
plot(w, abs(X4), 'LineWidth', 1.5);
title('Magnitude of the forth signal');
xlabel('\omega (rad/sample)');
ylabel('|X_4(e^{j\omega})|');
grid on;

subplot(2,1,2);
plot(w, angle(X4), 'LineWidth', 1.5);
title('Phase of the forth signal');
xlabel('\omega (rad/sample)');
ylabel('\angle X_4(e^{j\omega}) (rad)');
grid on;