function y = interpolate(xe, ne, L, mode)
    switch mode
        case 1
            % Ideal bandlimited interpolation (sinc filter)
            M_win = 25 * L;
            nh = -M_win : M_win;
            h_ideal = sinc(nh / L);
            y = conv(xe, h_ideal, 'same');

        case 2
            % Linear interpolation (triangular filter)
            nh = -L : L;
            h_lin = 1 - abs(nh) / L;
            y = conv(xe, h_lin, 'same');

        case 3
            % Cubic spline interpolation using custom cubicSpline function
            n_nodes = ne(1 : L : end);
            x_nodes = xe(1 : L : end);
            y = cubicSpline(n_nodes, x_nodes, ne);

        otherwise
            error('Invalid mode. Choose 1 (Ideal), 2 (Linear), or 3 (Cubic Spline).');
    end
end