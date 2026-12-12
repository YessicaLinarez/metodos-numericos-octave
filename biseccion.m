function biseccion(f, a, b, tol)
    if f(a) * f(b) >= 0
        disp("El intervalo no es válido (f(a) y f(b) deben tener signos opuestos).");
        return;
    endif

    % Preparar gráfica
    x_vals = linspace(a, b, 100);
    h1 = plot(x_vals, f(x_vals), 'b-', 'LineWidth', 2);
    hold on;
    grid on;
    xlabel('x'); ylabel('f(x)');
    title('Método de Bisección');

    fprintf(' i |      x      |     f(x)    |Error actual\n');
    fprintf('-----------------------------------------------\n');

    max_iter = 150;
    c = a; % Inicialización

    for i = 1:max_iter
        c_ant = c;
        c = (a + b) / 2;
        error_rel = abs((c - c_ant) / c) * 100;

        % Mostrar en consola (Tabla)
        fprintf('%4d | %11.6f | %11.6f | %10.6f%%\n', i, c, f(c), error_rel);

        % Evolución gráfica
        h2 = plot(c, f(c), 'ko', 'MarkerFaceColor', 'k');
        pause(1); % Pausa para visualizar la evolución

        % Criterio de parada
        if abs(f(c)) <= tol || error_rel <= tol
            fprintf('\nConvergió por tolerancia en iteración %d. Raíz: %f\n', i, c);
            break;
        endif

        % Ajuste
        if f(a) * f(c) < 0
            b = c;
        else
            a = c;
        endif

        if i == max_iter
            fprintf('\nSe alcanzó el máximo de iteraciones.\n');
        endif

  endfor

    % Indicar el valor y su evaluación
    fprintf('Valor al que converge (x): %f\n', c);
    fprintf('Evaluación en la función f(x): %f\n', f(c));

    % Marcamos la raíz final con un color distinto (magenta)
    h3 = plot(c, f(c), 'mo', 'MarkerFaceColor', 'm');

    % Agregamos la leyenda para diferenciar los elementos
    legend([h1, h2, h3], {'f(x)', 'Iterados', 'Raíz'}, 'location', 'northeast');

endfunction
