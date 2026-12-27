function [y, ny] = compressor(x, n, M)
    idx = (mod(n, M) == 0);
    y = x(idx);
    ny = n(idx) / M;
end