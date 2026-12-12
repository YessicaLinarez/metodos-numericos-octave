function [x, iter, historial] = gauss_seidel(A, b, x0, tol, max_iter)
    [n, m] = size(A);
    if n ~= m
        error('La matriz A debe ser cuadrada.');
    end
    if length(b) ~= n || length(x0) ~= n
        error('Las dimensiones de b y x0 deben coincidir con las de A.');
    end

    % Inicializamos las variables
    x = x0(:);
    x_prev = x;
    iter = 0;
    error_aprox = 100;

    % Inicializamos la matriz de historial (Iteración 0)
    % Formato de fila: [Iteración, x1, x2, ..., xn, Error]
    historial = [iter, x', NaN];

    % Bucle principal iterativo
    while error_aprox > tol && iter < max_iter
        iter = iter + 1;

        % Aplicamos la fórmula de Gauss-Seidel fila por fila
        for i = 1:n
            suma = 0;
            for j = 1:n
                if j ~= i
                    suma = suma + A(i, j) * x(j);
                end
            end
            x(i) = (b(i) - suma) / A(i, i);
        end

        % Cálculo del error relativo aproximado (Norma infinita)
        error_aprox = max(abs(x - x_prev)) / max(abs(x));

        % Guardamos los datos de la iteración actual en el historial
        historial = [historial; iter, x', error_aprox];

        x_prev = x;
    end

    if error_aprox > tol
        warning('El método de Gauss-Seidel no convergió en el máximo de iteraciones.');
    end
end
