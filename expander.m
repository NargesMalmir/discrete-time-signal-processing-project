function [y, ny] = expander(x, n, L)
    ny = (n(1) * L) : (n(end) * L);
    y = zeros(1, length(ny));
    y(1 : L : end) = x;
end