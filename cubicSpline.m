function yq = cubicSpline(x, y, xq)
    x = x(:);
    y = y(:);
    n = length(x);
    h = diff(x); 

    A = zeros(n, n);
    rhs = zeros(n, 1);

    for i = 2:n-1
        A(i, i-1) = h(i-1);
        A(i, i)   = 2 * (h(i-1) + h(i));
        A(i, i+1) = h(i);
        rhs(i)    = 3 * ((y(i+1) - y(i)) / h(i) - (y(i) - y(i-1)) / h(i-1));
    end

    A(1, 1) = h(2);
    A(1, 2) = -(h(1) + h(2));
    A(1, 3) = h(1);

    A(n, n-2) = h(n-1);
    A(n, n-1) = -(h(n-2) + h(n-1));
    A(n, n)   = h(n-2);

  
    c = A \ rhs;
    b = zeros(n-1, 1);
    d = zeros(n-1, 1);
    for i = 1:n-1
        b(i) = (y(i+1) - y(i)) / h(i) - h(i) * (2*c(i) + c(i+1)) / 3;
        d(i) = (c(i+1) - c(i)) / (3 * h(i));
    end

    yq = zeros(size(xq));
    for k = 1:numel(xq)
        val = xq(k);
        idx = find(x <= val, 1, 'last');
        if isempty(idx)
            idx = 1;
        elseif idx >= n
            idx = n - 1;
        end
        dx = val - x(idx);
        yq(k) = y(idx) + b(idx)*dx + c(idx)*(dx^2) + d(idx)*(dx^3);
    end
end