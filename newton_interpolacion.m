function [yint, tabla_dif] = newton_interpolacion(x, y, xint)
    n = length(x);
    f = zeros(n, n);

    for i = 1:n
        f(i,1) = y(i);
    end

    for j = 2:n
        for i = 1:(n - j + 1)
            f(i,j) = (f(i+1, j-1) - f(i, j-1)) / (x(i+j-1) - x(i));
        end
    end

    xterm = 1;
    yint = f(1,1);

    for order = 2:n
        xterm = xterm * (xint - x(order-1));
        yint = yint + f(1,order) * xterm;
    end

    tabla_dif = f;
end
