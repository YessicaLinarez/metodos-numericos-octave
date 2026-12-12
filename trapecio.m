function resultado = Trapecio(tipo, h, var1, var2)

    if strcmpi(tipo, 'simple')
        f0 = var1;
        f1 = var2;
        resultado = TrapSimple(h, f0, f1);
    elseif strcmpi(tipo, 'multiple')
        n = var1;
        f = var2;
        resultado = TrapMultiple(h, n, f);
    else
        error('Tipo de trapecio no válido. Use ''simple'' o ''multiple''.');
    end
end

function resultado = TrapSimple(h, f0, f1)
    resultado = h * (f0 + f1) / 2;
end

function resultado = TrapMultiple(h, n, f)
    sum_val = f(1);
    for i = 2:n
        sum_val = sum_val + 2 * f(i);
    end
    sum_val = sum_val + f(n + 1);
    resultado = h * sum_val / 2;
end
