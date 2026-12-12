
% ========================================================================
% MÉTODO DE NEWTON-RAPHSON EN GNU OCTAVE
% Descripción: Calcula raíces, grafica la evolución y muestra tabla de datos.
% ========================================================================

% Cargar el paquete symbolic (Necesario para derivar en Octave)
clear all; clc;
pkg load symbolic;

% Solicitar datos de entrada al usuario
disp('=== MÉTODO DE NEWTON-RAPHSON ===');
func_str = input('Ingrese la función f(x) (ejemplo: x^2-cos(x)-1): ', 's');
f_sym = sym(func_str);
df_sym = diff(f_sym, 'x');

% Convertimos a función numérica optimizada antes del ciclo
f = matlabFunction(f_sym);
df = matlabFunction(df_sym);


x0 = input('Ingrese el valor inicial x0: ');
tol = input('Ingrese la tolerancia deseada (ejemplo: 0.0001): ');
dom_min = input('Ingrese el límite inferior del dominio para graficar (Xmin): ');
dom_max = input('Ingrese el límite superior del dominio para graficar (Xmax): ');

% 2. Gráfica
figure;
fplot(f, [dom_min, dom_max], 'b');
hold on;
grid on;
title('MÉTODO DE NEWTON-RAPHSON');

% 3. Ciclo
iter = 0;
xr = x0;
errorR = 100;
Nmax = 150;

fprintf('\nIteracion |    xr     |    f(xr)   |  Error Relativo\n');
fprintf('----------------------------------------------------\n');

while (errorR > tol && iter < Nmax)
    xr_old = xr;

    % Ahora f(xr) y df(xr) llaman a una función numérica directa
    fxr = f(xr);
    dfxr = df(xr);

    if abs(dfxr) < 1e-12
        error('Error: La derivada es cercana a cero.');
    end

    % Calcular nuevo iterado
    xr = xr - (fxr / dfxr);

    if xr ~= 0
        errorR = abs((xr - xr_old) / xr);
    end

    iter = iter + 1;
    fprintf('%8i  | %8.5f  | %8.5f  | %12.5f\n', iter, xr, fxr, errorR);

    plot(xr, fxr, 'ro', 'MarkerSize', 8);
    pause(0.3);
end

% Resultado final
fprintf('\nRaíz aproximada: %.6f\n', xr);
