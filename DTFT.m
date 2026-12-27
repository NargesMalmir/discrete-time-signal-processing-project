function [X, w] = DTFT(x, n)
    w = linspace(-2*pi, 2*pi, 1000);
    X = x * exp(-1j * (n' * w));
end