function resultado = Simpson(tipo, h, var1, var2, var3, var4)

    switch lower(tipo)
        case '13'
            resultado = Simp13(h, var1, var2, var3);
        case '38'
            resultado = Simp38(h, var1, var2, var3, var4);
        case '13m'
            resultado = Simp13m(h, var1, var2);
        case 'int'
            resultado = SimpInt(h, var1, var2, var3);
        otherwise
            error('Tipo de Simpson no válido.');
    end
end

function res = Simp13(h, f0, f1, f2)
    res = 2 * h * (f0 + 4*f1 + f2) / 6;
end

function res = Simp38(h, f0, f1, f2, f3)
    res = 3 * h * (f0 + 3*(f1 + f2) + f3) / 8;
end

function res = Simp13m(h, n, f)
    sum_val = f(1);
    for i = 1:2:(n - 2)
        sum_val = sum_val + 4 * f(i + 1) + 2 * f(i + 2);
    end
    sum_val = sum_val + 4 * f(n) + f(n + 1);
    res = h * sum_val / 3;
end

function res = SimpInt(a, b, n, f)
    h = (b - a) / n;
    sum_val = 0;

    if n == 1
        sum_val = Trapecio('simple', h, f(1), f(2));
    else
        m = n;
        odd = (n / 2) - floor(n / 2);

        if odd > 0 && n > 1
            sum_val = sum_val + Simp38(h, f(n-2), f(n-1), f(n), f(n+1));
            m = n - 3;
        end

        if m > 1
            sum_val = sum_val + Simp13m(h, m, f);
        end
    end

    res = sum_val;
end
