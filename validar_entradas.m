function [es_valido, datos, msg_error] = validar_entradas(tipo_metodo, varargin)
    es_valido = true;
    msg_error = '';
    datos = struct();

    try
        switch tipo_metodo
            case 'integracion'
                str_func = varargin{1};
                str_lim = varargin{2};

                str_func_corr = autocorregir_sintaxis(str_func);

                try
                    f_inline = inline(str_func_corr, 'x');
                    test_val = f_inline(1.0);
                catch
                    es_valido = false;
                    msg_error = 'La sintaxis de la función f(x) no es válida. Revisa los paréntesis y operadores.';
                    return;
                end

                lim = str2num(str_lim);
                if isempty(lim) || length(lim) ~= 2
                    es_valido = false;
                    msg_error = 'Los límites deben ingresar como un vector de dos elementos, ej: [0, 0.8]';
                    return;
                end
                if lim(1) == lim(2)
                    es_valido = false;
                    msg_error = 'El límite inferior (a) y superior (b) no pueden ser iguales.';
                    return;
                end

                n = [];
                if length(varargin) >= 3 && ~isempty(varargin{3})
                    n = str2num(varargin{3});
                    if isempty(n) || n <= 0 || mod(n, 1) ~= 0
                        es_valido = false;
                        msg_error = 'El número de segmentos (n) debe ser un número entero mayor a cero.';
                        return;
                    end
                end

                if length(varargin) >= 4 && strcmp(varargin{4}, '13m')
                    if mod(n, 2) ~= 0
                        es_valido = false;
                        msg_error = 'Para la Regla de Simpson 1/3 Múltiple, el número de segmentos (n) debe ser PAR.';
                        return;
                    end
                end

                datos.f_inline = f_inline;
                datos.a = lim(1);
                datos.b = lim(2);
                datos.n = n;

            case 'interpolacion'
                X = str2num(varargin{1});
                Y = str2num(varargin{2});
                xint = str2num(varargin{3});

                if isempty(X) || isempty(Y) || isempty(xint)
                    es_valido = false;
                    msg_error = 'Los vectores de datos X, Y y el punto xint no pueden estar vacíos.';
                    return;
                end

                if length(X) ~= length(Y)
                    es_valido = false;
                    msg_error = sprintf('Los vectores X e Y deben tener la misma cantidad de puntos (X tiene %d e Y tiene %d).', length(X), length(Y));
                    return;
                end

                if length(X) < 2
                    es_valido = false;
                    msg_error = 'Se necesitan al menos 2 puntos para realizar una interpolación.';
                    return;
                end

                if length(X) ~= length(unique(X))
                    es_valido = false;
                    msg_error = 'Los nodos del vector X contienen valores duplicados, lo cual genera división por cero.';
                    return;
                end

                datos.X = X;
                datos.Y = Y;
                datos.xint = xint;

            case 'sistemas'
                A = str2num(varargin{1});
                b = str2num(varargin{2});
                x0 = str2num(varargin{3});
                tol = str2num(varargin{4});
                max_iter = str2num(varargin{5});

                [filas, cols] = size(A);
                if filas ~= cols
                    es_valido = false;
                    msg_error = 'La matriz A debe ser cuadrada (número de filas igual a columnas).';
                    return;
                end

                if length(b) ~= filas
                    es_valido = false;
                    msg_error = sprintf('El vector b debe tener la misma dimensión que la matriz A (%d elementos).', filas);
                    return;
                end

                datos.A = A;
                datos.b = b;
                datos.x0 = x0;
                datos.tol = tol;
                datos.max_iter = max_iter;
            case 'raices_newton'
                str_func = varargin{1};
                str_lim = varargin{2};
                str_x0 = varargin{3};
                str_tol = varargin{4};

                str_func_corr = autocorregir_sintaxis(str_func);
                try
                    f_inline = inline(str_func_corr, 'x');
                    test = f_inline(1.0);
                catch
                    es_valido = false;
                    msg_error = 'La sintaxis de la función f(x) no es válida.';
                    return;
                end

                lim = str2num(str_lim);
                if isempty(lim) || length(lim) ~= 2
                    es_valido = false;
                    msg_error = 'Los límites de gráfica deben ser un vector [Xmin, Xmax].';
                    return;
                end

                x0 = str2num(str_x0);
                tol = str2num(str_tol);
                if isempty(x0) || isempty(tol) || tol <= 0
                    es_valido = false;
                    msg_error = 'El valor inicial x0 debe ser numérico y la tolerancia debe ser mayor a cero.';
                    return;
                end

                datos.f_inline = f_inline;
                datos.Xmin = lim(1);
                datos.Xmax = lim(2);
                datos.x0 = x0;
                datos.tol = tol;
            case 'raices_secante'
                str_func = varargin{1};
                str_lim = varargin{2};
                str_pts = varargin{3};
                str_tol = varargin{4};

                str_func_corr = autocorregir_sintaxis(str_func);
                try
                    f_inline = inline(str_func_corr, 'x');
                    test = f_inline(1.0);
                catch
                    es_valido = false;
                    msg_error = 'La sintaxis de la función f(x) no es válida.';
                    return;
                end

                lim = str2num(str_lim);
                if isempty(lim) || length(lim) ~= 2
                    es_valido = false;
                    msg_error = 'Los límites de gráfica deben ser un vector de dos elementos [Xmin, Xmax].';
                    return;
                end

                pts = str2num(str_pts);
                if isempty(pts) || length(pts) ~= 2
                    es_valido = false;
                    msg_error = 'Debe ingresar exactamente dos puntos iniciales en el formato [x0, x1].';
                    return;
                end

                tol = str2num(str_tol);
                if isempty(tol) || tol <= 0
                    es_valido = false;
                    msg_error = 'La tolerancia debe ser un número positivo mayor a cero.';
                    return;
                end

                datos.f_inline = f_inline;
                datos.Xmin = lim(1);
                datos.Xmax = lim(2);
                datos.x0 = pts(1);
                datos.x1 = pts(2);
                datos.tol = tol;
           case 'raices_biseccion'
                str_func = varargin{1};
                str_int  = varargin{2};
                str_tol  = varargin{end};

                str_func_corr = autocorregir_sintaxis(str_func);
                try
                    f_inline = str2func(['@(x) ' str_func_corr]);
                    test = f_inline(1.0);
                catch
                    es_valido = false;
                    msg_error = 'La sintaxis de la función f(x) no es válida.';
                    return;
                end

                intervalo = str2num(str_int);
                if isempty(intervalo) || length(intervalo) ~= 2
                    es_valido = false;
                    msg_error = 'El intervalo debe ser un vector de dos elementos [a, b].';
                    return;
                end

                if intervalo(1) >= intervalo(2)
                    es_valido = false;
                    msg_error = 'El límite inferior "a" debe ser menor que el límite superior "b".';
                    return;
                end

                tol = str2num(str_tol);
                if isempty(tol) || tol <= 0
                    es_valido = false;
                    msg_error = 'La tolerancia debe ser un número positivo mayor a cero.';
                    return;
                end

                if f_inline(intervalo(1)) * f_inline(intervalo(2)) >= 0
                    es_valido = false;
                    msg_error = 'El intervalo no es válido: f(a) y f(b) deben tener signos opuestos.';
                    return;
                end

                datos.f_inline = f_inline;
                datos.a = intervalo(1);
                datos.b = intervalo(2);
                datos.tol = tol;
        end

    catch err
        es_valido = false;
        msg_error = sprintf('Error inesperado al validar datos: %s', err.message);
    end
end

function str_corregida = autocorregir_sintaxis(str_func)
    str_corregida = str_func;
    str_corregida = regexprep(str_corregida, '(?<!\.)\^', '.^');
    str_corregida = regexprep(str_corregida, '(?<!\.)\*', '.*');
    str_corregida = regexprep(str_corregida, '(?<!\.)\/', './');
end
