function yint = lagrange_interpolacion(x, y, n, xint)
    sum_val = 0;
    n_puntos = n + 1;

    for i = 1:n_puntos
        product = y(i);
        for j = 1:n_puntos
            if i ~= j
                product = product * (xint - x(j)) / (x(i) - x(j));
            end
        end
        sum_val = sum_val + product;
    end

    yint = sum_val;
end
