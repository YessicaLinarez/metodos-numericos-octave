function gui_main()
    fig = figure('Name', 'Proyecto Programación Numérica 2026', ...
                 'NumberTitle', 'off', ...
                 'Position', [200, 100, 750, 550], ...
                 'Color', [0.94 0.94 0.94]);

    uicontrol('Style', 'text', 'Position', [20, 500, 710, 30], ...
              'String', 'PROYECTO DE PROGRAMACIÓN NUMÉRICA', ...
              'FontSize', 14, 'FontWeight', 'bold', ...
              'BackgroundColor', [0.94 0.94 0.94]);

    p_input = uipanel('Title', ' Configuración y Datos ', ...
                      'Position', [0.03, 0.45, 0.94, 0.43], ...
                      'FontSize', 10, 'FontWeight', 'bold');

    lbl_simpson = uicontrol('Parent', p_input, 'Style', 'text', 'Position', [430, 160, 90, 20], ...
                            'String', 'Tipo Simpson:', 'HorizontalAlignment', 'left', 'Visible', 'off');

    combo_simpson = uicontrol('Parent', p_input, 'Style', 'popupmenu', ...
                              'String', {'a) Simpson 1/3 Simple', ...
                                         'b) Simpson 3/8 Simple', ...
                                         'c) Simpson 1/3 Múltiple', ...
                                         'd) Simpson Adaptativo (1/3 + 3/8)'}, ...
                              'Position', [520, 160, 180, 25], ...
                              'Visible', 'off', ...
                              'Callback', @cambiar_campos);

    uicontrol('Parent', p_input, 'Style', 'text', 'Position', [10, 160, 120, 20], ...
              'String', 'Seleccionar Método:', 'HorizontalAlignment', 'left');

    metodos = { ...
        '1. Gauss-Seidel (Sistemas)', ...
        '2. Gauss Pivote Parcial (Sistemas)', ...
        '3. Método de Bisección (Raíces)', ...
        '4. Método de Newton (Raíces)', ...
        '5. Método de la Secante (Raíces)', ...
        '6. Interpolación de Newton (Fig 18.7)', ...
        '7. Interpolación de Lagrange (Fig 18.11)', ...
        '8. Regla del Trapecio Simple (Fig 21.9a)', ...
        '9. Regla del Trapecio Múltiple (Fig 21.9b)', ...
        '10. Reglas de Simpson (Fig 21.13)', ...
    };

    combo_metodo = uicontrol('Parent', p_input, 'Style', 'popupmenu', ...
                             'String', metodos, 'Position', [170, 160, 250, 25], ...
                             'Callback', @cambiar_campos);

    lbl_1 = uicontrol('Parent', p_input, 'Style', 'text', 'Position', [10, 120, 150, 20], 'String', 'Matriz A:', 'HorizontalAlignment', 'left');
    txt_1 = uicontrol('Parent', p_input, 'Style', 'edit', 'Position', [170, 120, 500, 25], 'String', '[4 -1 0; -1 4 -1; 0 -1 4]', 'HorizontalAlignment', 'left');

    lbl_2 = uicontrol('Parent', p_input, 'Style', 'text', 'Position', [10, 85, 150, 20], 'String', 'Vector b:', 'HorizontalAlignment', 'left');
    txt_2 = uicontrol('Parent', p_input, 'Style', 'edit', 'Position', [170, 85, 500, 25], 'String', '[15; 10; 10]', 'HorizontalAlignment', 'left');

    lbl_3 = uicontrol('Parent', p_input, 'Style', 'text', 'Position', [10, 50, 150, 20], 'String', 'Vector x0:', 'HorizontalAlignment', 'left');
    txt_3 = uicontrol('Parent', p_input, 'Style', 'edit', 'Position', [170, 50, 500, 25], 'String', '[0; 0; 0]', 'HorizontalAlignment', 'left');

    lbl_4 = uicontrol('Parent', p_input, 'Style', 'text', 'Position', [10, 15, 80, 20], 'String', 'Tolerancia:', 'HorizontalAlignment', 'left');
    txt_4 = uicontrol('Parent', p_input, 'Style', 'edit', 'Position', [90, 15, 100, 25], 'String', '0.0001');

    lbl_5 = uicontrol('Parent', p_input, 'Style', 'text', 'Position', [220, 15, 100, 20], 'String', 'Máx. Iteraciones:', 'HorizontalAlignment', 'left');
    txt_5 = uicontrol('Parent', p_input, 'Style', 'edit', 'Position', [330, 15, 80, 25], 'String', '150');

    btn_ejecutar = uicontrol('Parent', p_input, 'Style', 'pushbutton', ...
                             'String', 'CALCULAR Y MOSTRAR', ...
                             'Position', [480, 12, 190, 32], ...
                             'FontWeight', 'bold', 'BackgroundColor', [0.8 0.9 1], ...
                             'Callback', @ejecutar_metodo);

    p_out = uipanel('Title', ' Resultados y Salida ', ...
                     'Position', [0.03, 0.03, 0.43, 0.40], ...
                     'FontSize', 10, 'FontWeight', 'bold');

    txt_resultado = uicontrol('Parent', p_out, 'Style', 'edit', ...
                              'Units', 'normalized', ...
                              'Max', 2, 'Min', 0, ...
                              'Position', [0.03, 0.05, 0.94, 0.88], ...
                              'HorizontalAlignment', 'left', ...
                              'FontName', 'Courier', 'FontSize', 10, ...
                              'BackgroundColor', [1 1 1], ...
                              'String', 'Seleccione un método y presione "CALCULAR Y MOSTRAR"');

    tbl_resultado = uitable('Parent', p_out, ...
                            'Units', 'normalized', ...
                            'Position', [0.03, 0.05, 0.94, 0.88], ...
                            'Visible', 'off');

    p_grafica = uipanel('Title', ' Evolución Gráfica del Método ', ...
                         'Position', [0.48, 0.03, 0.49, 0.40], ...
                         'FontSize', 10, 'FontWeight', 'bold');

    ax = axes('Parent', p_grafica, 'Position', [0.12, 0.15, 0.82, 0.75]);

    function cambiar_campos(~, ~)
        opcion = get(combo_metodo, 'Value');
        set(lbl_1, 'Visible', 'on'); set(txt_1, 'Visible', 'on');
        set(lbl_2, 'Visible', 'on'); set(txt_2, 'Visible', 'on');
        set(lbl_3, 'Visible', 'on'); set(txt_3, 'Visible', 'on');
        set(lbl_4, 'Visible', 'on'); set(txt_4, 'Visible', 'on');
        set(lbl_5, 'Visible', 'on'); set(txt_5, 'Visible', 'on');
        set(lbl_simpson, 'Visible', 'off');
        set(combo_simpson, 'Visible', 'off');

        switch opcion
            case {1, 2}
                set(lbl_1, 'String', 'Matriz A:'); set(txt_1, 'String', '[4 -1 0; -1 4 -1; 0 -1 4]', 'Visible', 'on');
                set(lbl_2, 'String', 'Vector b:'); set(txt_2, 'String', '[15; 10; 10]', 'Visible', 'on');
                set(lbl_3, 'String', 'Vector x0:', 'Visible', 'on'); set(txt_3, 'String', '[0; 0; 0]', 'Visible', 'on');
                set(lbl_4, 'String', 'Tolerancia:', 'Visible', 'on'); set(txt_4, 'String', '0.0001', 'Visible', 'on');
                set(lbl_5, 'String', 'Máx. Iteraciones:', 'Visible', 'on'); set(txt_5, 'String', '150', 'Visible', 'on');
            case 3
                set(lbl_1, 'String', 'Función f(x):'); set(txt_1, 'String', 'x^2 - cos(x) - 1', 'Visible', 'on');
                set(lbl_2, 'String', 'Intervalo [a, b]:'); set(txt_2, 'String', '[0, 2]', 'Visible', 'on');
                set(lbl_3, 'Visible', 'off'); set(txt_3, 'Visible', 'off'); % No usa x0 (usa el intervalo)
                set(lbl_4, 'String', 'Tolerancia:', 'Visible', 'on'); set(txt_4, 'String', '0.0001', 'Visible', 'on');
                set(lbl_5, 'Visible', 'off'); set(txt_5, 'Visible', 'off'); % Máx. iteraciones fijado internamente
            case 4
                set(lbl_1, 'String', 'Función f(x):'); set(txt_1, 'String', 'x^2 - cos(x) - 1', 'Visible', 'on');
                set(lbl_2, 'String', 'Límites Gráfica [Xmin, Xmax]:'); set(txt_2, 'String', '[-2, 2]', 'Visible', 'on');
                set(lbl_3, 'String', 'Valor Inicial (x0):'); set(txt_3, 'String', '1.5', 'Visible', 'on');
                set(lbl_4, 'String', 'Tolerancia:', 'Visible', 'on'); set(txt_4, 'String', '0.0001', 'Visible', 'on');
                set(lbl_5, 'Visible', 'off'); set(txt_5, 'Visible', 'off'); % Ocultamos iteraciones (fijadas a 150)
            case 5
                set(lbl_1, 'String', 'Función f(x):'); set(txt_1, 'String', 'x^2 - cos(x) - 1', 'Visible', 'on');
                set(lbl_2, 'String', 'Límites Gráfica [Xmin, Xmax]:'); set(txt_2, 'String', '[-2, 2]', 'Visible', 'on');
                set(lbl_3, 'String', 'Valores Iniciales [x0, x1]:'); set(txt_3, 'String', '[1.0, 1.5]', 'Visible', 'on');
                set(lbl_4, 'String', 'Tolerancia:', 'Visible', 'on'); set(txt_4, 'String', '0.0001', 'Visible', 'on');
                set(lbl_5, 'Visible', 'off'); set(txt_5, 'Visible', 'off'); % Fijamos iteraciones máximas internamente
            case {6, 7}
                set(lbl_1, 'String', 'Datos X (nodos):'); set(txt_1, 'String', '[1, 4, 5, 6]', 'Visible', 'on');
                set(lbl_2, 'String', 'Datos Y (f(x)):'); set(txt_2, 'String', '[0, 1.386294, 1.609438, 1.791759]', 'Visible', 'on');
                set(lbl_3, 'String', 'Punto a interpolar (xint):'); set(txt_3, 'String', '2', 'Visible', 'on');
                set(lbl_4, 'Visible', 'off'); set(txt_4, 'Visible', 'off');
                set(lbl_5, 'Visible', 'off'); set(txt_5, 'Visible', 'off');

            case 8
                set(lbl_1, 'String', 'Función f(x):'); set(txt_1, 'String', '0.2 + 25*x - 200*x^2 + 675*x^3 - 900*x^4 + 400*x^5', 'Visible', 'on');
                set(lbl_2, 'String', 'Límites [a, b]:'); set(txt_2, 'String', '[0, 0.8]', 'Visible', 'on');
                set(lbl_3, 'Visible', 'off'); set(txt_3, 'Visible', 'off');
                set(lbl_4, 'Visible', 'off'); set(txt_4, 'Visible', 'off');
                set(lbl_5, 'Visible', 'off'); set(txt_5, 'Visible', 'off');

            case 9
                set(lbl_1, 'String', 'Función f(x):'); set(txt_1, 'String', '0.2 + 25*x - 200*x^2 + 675*x^3 - 900*x^4 + 400*x^5', 'Visible', 'on');
                set(lbl_2, 'String', 'Límites [a, b]:'); set(txt_2, 'String', '[0, 0.8]', 'Visible', 'on');
                set(lbl_3, 'String', 'Número de Segmentos (n):'); set(txt_3, 'String', '4', 'Visible', 'on');
                set(lbl_4, 'Visible', 'off'); set(txt_4, 'Visible', 'off');
                set(lbl_5, 'Visible', 'off'); set(txt_5, 'Visible', 'off');

            case 10
                set(lbl_simpson, 'Visible', 'on');
                set(combo_simpson, 'Visible', 'on');

                set(lbl_1, 'String', 'Función f(x):');
                set(txt_1, 'String', '0.2 + 25*x - 200*x^2 + 675*x^3 - 900*x^4 + 400*x^5', 'Visible', 'on');
                set(lbl_2, 'String', 'Límites [a, b]:');
                set(txt_2, 'String', '[0, 0.8]', 'Visible', 'on');

                sub_tipo = get(combo_simpson, 'Value');
                if sub_tipo == 1 || sub_tipo == 2
                    set(lbl_3, 'Visible', 'off'); set(txt_3, 'Visible', 'off');
                else
                    set(lbl_3, 'String', 'Número de Segmentos (n):');
                    set(txt_3, 'String', '4', 'Visible', 'on');
                end
                set(lbl_4, 'Visible', 'off'); set(txt_4, 'Visible', 'off');
                set(lbl_5, 'Visible', 'off'); set(txt_5, 'Visible', 'off');
        end
    end

    function mostrar_salida(tipo)
        if strcmp(tipo, 'tabla')
            set(txt_resultado, 'Visible', 'off');
            set(tbl_resultado, 'Visible', 'on');
        else
            set(tbl_resultado, 'Visible', 'off');
            set(txt_resultado, 'Visible', 'on');
        end
    end

    function ejecutar_metodo(~, ~)
        try
            cla(ax); title(ax, ''); legend(ax, 'off'); xlabel(ax, ''); ylabel(ax, '');
        end
        opcion = get(combo_metodo, 'Value');
        set(btn_ejecutar, 'Enable', 'off');
        try
            switch opcion
                case 1
                    mostrar_salida('tabla');

                    [valido, d, err_msg] = validar_entradas('sistemas', ...
                        get(txt_1,'String'), get(txt_2,'String'), get(txt_3,'String'), get(txt_4,'String'), get(txt_5,'String'));
                    if ~valido, error(err_msg); end

                    [x_sol, iter, historial] = gauss_seidel(d.A, d.b, d.x0, d.tol, d.max_iter);

                    n_vars = length(d.x0);
                    nombres_col = cell(1, n_vars + 2);
                    nombres_col{1} = 'Iteración';
                    for k = 1:n_vars
                        nombres_col{k+1} = sprintf('x%d', k);
                    end
                    nombres_col{end} = 'Error Relativo';

                    set(tbl_resultado, 'Data', num2cell(historial), 'ColumnName', nombres_col);

                    hold(ax, 'on'); grid(ax, 'on');

                    plot(ax, historial(2:end, 1), historial(2:end, end), 'b-o', 'LineWidth', 1.5, 'MarkerFaceColor', 'b');
                    xlabel(ax, 'Número de Iteración');
                    ylabel(ax, 'Error Relativo');
                    title(ax, sprintf('Convergencia Gauss-Seidel (Iter: %d)', iter));
                    hold(ax, 'off');
                case 2
                    mostrar_salida('texto');

                    [valido, d, err_msg] = validar_entradas('sistemas', ...
                        get(txt_1,'String'), get(txt_2,'String'), get(txt_3,'String'), get(txt_4,'String'), get(txt_5,'String'));
                    if ~valido, error(err_msg); end

                    evalc_out = evalc('x_sol = eliminacion_gaussiana(d.A, d.b);');

                    salida_final = sprintf('=== ELIMINACIÓN GAUSSIANA CON PIVOTEO PARCIAL ===\n\n');
                    salida_final = [salida_final, evalc_out];
                    salida_final = [salida_final, sprintf('\nVECTOR SOLUCIÓN FINAL (x):\n')];

                    for idx = 1:length(x_sol)
                        salida_final = [salida_final, sprintf('  x(%d) = %.6f\n', idx, x_sol(idx))];
                    end

                    set(txt_resultado, 'String', salida_final);

                    bar(ax, x_sol, 'FaceColor', [0.2 0.6 0.8]);
                    set(ax, 'XTick', 1:length(x_sol));
                    xlabel(ax, 'Incógnitas (x_i)'); ylabel(ax, 'Valor');
                    title(ax, 'Solución del Sistema de Ecuaciones');
                    grid(ax, 'on');
                case 3
                    mostrar_salida('tabla');

                    [valido, d, err_msg] = validar_entradas('raices_biseccion', get(txt_1,'String'), get(txt_2,'String'), '', get(txt_4,'String'));
                    if ~valido, error(err_msg); end

                    a = d.a;
                    b = d.b;
                    max_iter = 150;
                    c = a;

                    if d.f_inline(a) * d.f_inline(b) >= 0
                        error('El intervalo no es válido (f(a) y f(b) deben tener signos opuestos).');
                    end

                    cla(ax);
                    hold(ax, 'on'); grid(ax, 'on');
                    x_vals = linspace(d.a, d.b, 200);
                    y_vals = arrayfun(d.f_inline, x_vals);
                    h1 = plot(ax, x_vals, y_vals, 'b-', 'LineWidth', 2);
                    plot(ax, [d.a, d.b], [0, 0], 'k--');
                    xlabel(ax, 'x'); ylabel(ax, 'f(x)');
                    title(ax, 'Ejecutando Bisección...');
                    drawnow;

                    set(tbl_resultado, 'ColumnName', {'i', 'x', 'f(x)', 'error actual'});
                    set(tbl_resultado, 'ColumnWidth', {40, 160, 180, 160});

                    datos_tabla = {};
                    hubo_convergencia = false;

                    for i = 1:max_iter
                        c_ant = c;
                        c = (a + b) / 2;
                        error_rel = abs((c - c_ant) / c) * 100;

                        if i == 1, error_rel = 100; end

                        datos_tabla{i, 1} = i;
                        datos_tabla{i, 2} = num2str(c, '%.6f');
                        datos_tabla{i, 3} = num2str(d.f_inline(c), '%.6f');
                        datos_tabla{i, 4} = [num2str(error_rel, '%.6f'), '%'];

                        set(tbl_resultado, 'Data', datos_tabla);

                        h2 = plot(ax, c, d.f_inline(c), 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 5);
                        title(ax, sprintf('Bisección: Iteración %d - x = %.4f', i, c));
                        drawnow;
                        pause(0.5);

                        if abs(d.f_inline(c)) <= d.tol || error_rel <= d.tol
                            hubo_convergencia = true;
                            break;
                        end

                        if d.f_inline(a) * d.f_inline(c) < 0
                            b = c;
                        else
                            a = c;
                        end
                    end

                    if hubo_convergencia
                        texto_convergencia = sprintf('Convergio por tolerancia en iteracion: %d\nRaiz: %.6f\nValor en el que converge: %.6f\nEvaluacion en la funcion f(x): %.6e', ...
                            i, c, c, d.f_inline(c));
                        titulo_ventana = 'Éxito - Convergencia Lograda';
                        icono_ventana = 'help';
                    else
                        texto_convergencia = sprintf('NO convergio por tolerancia. Se alcanzo el maximo de iteraciones (%d).\nraiz aproximada: %.6f\nvalor en el que converge: %.6f\nevaluacion en la funcion f(x): %.6e', ...
                            max_iter, c, c, d.f_inline(c));
                        titulo_ventana = 'Advertencia - Límite Alcanzado';
                        icono_ventana = 'warn';
                    end

                    set(tbl_resultado, 'Data', datos_tabla);
                    msgbox(texto_convergencia, titulo_ventana, icono_ventana);

                    h3 = plot(ax, c, d.f_inline(c), 'g*', 'MarkerSize', 12, 'LineWidth', 2);
                    title(ax, sprintf('Bisección: Raíz aproximada = %.6f (Iter: %d)', c, i));
                    legend(ax, [h1, h2, h3], {'f(x)', 'Iterados', 'Raíz'}, 'location', 'northeast');
                    hold(ax, 'off');

                case 4
                    mostrar_salida('tabla');

                    [valido, d, err_msg] = validar_entradas('raices_newton', ...
                        get(txt_1,'String'), get(txt_2,'String'), get(txt_3,'String'), get(txt_4,'String'));
                    if ~valido, error(err_msg); end

                    set(tbl_resultado, 'ColumnName', {'i', 'x', 'f(x)', 'error actual'});
                    set(tbl_resultado, 'ColumnWidth', {40, 160, 180, 160});

                    iter = 0;
                    xr = d.x0;
                    errorR = 100;
                    Nmax = 150;
                    h_diff = 1e-6;

                    datos_tabla = {};
                    hubo_convergencia = false;

                    cla(ax);
                    hold(ax, 'on'); grid(ax, 'on');
                    x_vals = linspace(d.Xmin, d.Xmax, 200);
                    y_vals = arrayfun(d.f_inline, x_vals);
                    h1 = plot(ax, x_vals, y_vals, 'b-', 'LineWidth', 2);
                    plot(ax, [d.Xmin, d.Xmax], [0, 0], 'k--');
                    xlabel(ax, 'Eje X'); ylabel(ax, 'f(x)');
                    title(ax, 'Ejecutando Newton-Raphson...');

                    h2 = plot(ax, d.x0, d.f_inline(d.x0), 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 5);
                    drawnow; pause(0.5);

                    while (iter < Nmax)
                        xr_old = xr;
                        fxr = d.f_inline(xr);
                        dfxr = (d.f_inline(xr + h_diff) - d.f_inline(xr - h_diff)) / (2 * h_diff);

                        if abs(dfxr) < 1e-12, error('Derivada cero.'); end

                        xr = xr - (fxr / dfxr);
                        errorR = (xr ~= 0) * abs((xr - xr_old) / xr) * 100;
                        iter = iter + 1;

                        datos_tabla{iter, 1} = iter;
                        datos_tabla{iter, 2} = num2str(xr, '%.6f');
                        datos_tabla{iter, 3} = num2str(fxr, '%.6f');
                        datos_tabla{iter, 4} = [num2str(errorR, '%.6f'), '%'];

                        set(tbl_resultado, 'Data', datos_tabla);

                        h2 = plot(ax, xr, d.f_inline(xr), 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 5);
                        title(ax, sprintf('Newton-Raphson: Iteración %d - x = %.4f', iter, xr));
                        drawnow;
                        pause(0.5);

                        if abs(d.f_inline(xr)) <= d.tol || errorR <= (d.tol * 100)
                            hubo_convergencia = true;
                            break;
                        end
                    end

                    if hubo_convergencia
                        texto_convergencia = sprintf('Convergio por tolerancia en iteracion: %d\nRaiz: %.6f\nValor en el que converge: %.6f\nEvaluacion en la funcion f(x): %.6e', ...
                            iter, xr, xr, d.f_inline(xr));
                        titulo_ventana = 'Éxito - Newton-Raphson';
                        icono_ventana = 'help';
                    else
                        texto_convergencia = sprintf('NO convergio por tolerancia. Se alcanzo el maximo de iteraciones (%d).\nRaiz aproximada: %.6f\nValor en el que converge: %.6f\nEvaluacion en la funcion f(x): %.6e', ...
                            Nmax, xr, xr, d.f_inline(xr));
                        titulo_ventana = 'Advertencia - Límite Alcanzado';
                        icono_ventana = 'warn';
                    end

                    set(tbl_resultado, 'Data', datos_tabla);
                    msgbox(texto_convergencia, titulo_ventana, icono_ventana);

                    h3 = plot(ax, xr, d.f_inline(xr), 'g*', 'MarkerSize', 12, 'LineWidth', 2);
                    title(ax, sprintf('Newton-Raphson: Raíz encontrada en %.6f (Iter: %d)', xr, iter));
                    legend(ax, [h1, h2, h3], {'f(x)', 'Iteraciones', 'Raíz Final'}, 'location', 'northeast');
                    hold(ax, 'off');

                case 5
                    mostrar_salida('tabla');

                    [valido, d, err_msg] = validar_entradas('raices_secante', ...
                        get(txt_1,'String'), get(txt_2,'String'), get(txt_3,'String'), get(txt_4,'String'));
                    if ~valido, error(err_msg); end

                    secante_obj = secante();
                    secante_obj = secante_obj.set_x0_inicial(d.x0);
                    secante_obj = secante_obj.set_x1_inicial(d.x1);

                    set(tbl_resultado, 'ColumnName', {'i', 'x', 'f(x)', 'error actual'});
                    set(tbl_resultado, 'ColumnWidth', {40, 160, 180, 160});

                    iter = 0;
                    Nmax = 150;
                    errorR = 100;
                    xr = d.x1;

                    datos_tabla = {};
                    hubo_convergencia = false;

                    cla(ax);
                    hold(ax, 'on'); grid(ax, 'on');
                    x_vals = linspace(d.Xmin, d.Xmax, 200);
                    y_vals = arrayfun(d.f_inline, x_vals);
                    h1 = plot(ax, x_vals, y_vals, 'b-', 'LineWidth', 2);
                    plot(ax, [d.Xmin, d.Xmax], [0, 0], 'k--');
                    xlabel(ax, 'Eje X'); ylabel(ax, 'f(x)');
                    title(ax, 'Ejecutando Método de la Secante...');

                    h2 = plot(ax, [d.x0, d.x1], [d.f_inline(d.x0), d.f_inline(d.x1)], 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 5);
                    drawnow; pause(0.5);

                    while (iter < Nmax)
                        xr_old = xr;
                        [secante_obj, exito] = secante_obj.nuevo_valor(d.f_inline);
                        if ~exito, error('División por cero.'); end

                        xr = secante_obj.get_x_raiz();
                        fxr = d.f_inline(xr);
                        errorR = (xr ~= 0) * abs((xr - xr_old) / xr) * 100;
                        iter = iter + 1;

                        datos_tabla{iter, 1} = iter;
                        datos_tabla{iter, 2} = num2str(xr, '%.6f');
                        datos_tabla{iter, 3} = num2str(fxr, '%.6f');
                        datos_tabla{iter, 4} = [num2str(errorR, '%.6f'), '%'];

                        set(tbl_resultado, 'Data', datos_tabla);

                        h2 = plot(ax, xr, fxr, 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 5);
                        title(ax, sprintf('Secante: Iteración %d - x = %.4f', iter, xr));
                        drawnow;
                        pause(0.5);

                        if abs(fxr) <= d.tol || errorR <= (d.tol * 100)
                            hubo_convergencia = true;
                            break;
                        end
                    end

                    if hubo_convergencia
                        texto_convergencia = sprintf('Convergio por tolerancia en iteracion: %d\nRaiz: %.6f\nValor en el que converge: %.6f\nEvaluacion en la funcion f(x): %.6f', ...
                            iter, xr, xr, fxr);
                        titulo_ventana = 'Éxito - Método de la Secante';
                        icono_ventana = 'help';
                    else
                        texto_convergencia = sprintf('NO convergio por tolerancia. Se alcanzo el maximo de iteraciones (%d).\nRaiz aproximada: %.6f\nValor en el que converge: %.6f\neEvaluacion en la funcion f(x): %.6f', ...
                            Nmax, xr, xr, fxr);
                        titulo_ventana = 'Advertencia - Límite Alcanzado';
                        icono_ventana = 'warn';
                    end

                    set(tbl_resultado, 'Data', datos_tabla);
                    msgbox(texto_convergencia, titulo_ventana, icono_ventana);

                    h3 = plot(ax, xr, fxr, 'g*', 'MarkerSize', 12, 'LineWidth', 2);
                    title(ax, sprintf('Método de la Secante: Raíz = %.6f (Iter: %d)', xr, iter));
                    legend(ax, [h1, h2, h3], {'f(x)', 'Iterados', 'Raíz'}, 'location', 'northeast');
                    hold(ax, 'off');
                case 6
                    mostrar_salida('tabla');
                    [valido, d, err_msg] = validar_entradas('interpolacion', ...
                        get(txt_1,'String'), get(txt_2,'String'), get(txt_3,'String'));
                    if ~valido, error(err_msg); end

                    [y_resultado, tabla] = newton_interpolacion(d.X, d.Y, d.xint);

                    [~, col] = size(tabla);
                    nombres_col = cell(1, col); nombres_col{1} = 'f[xi]';
                    for c = 2:col, nombres_col{c} = sprintf('Ord %d', c-1); end
                    set(tbl_resultado, 'Data', num2cell(tabla), 'ColumnName', nombres_col);

                    hold(ax, 'on'); grid(ax, 'on');
                    plot(ax, d.X, d.Y, 'bo', 'MarkerSize', 8, 'MarkerFaceColor', 'b');
                    x_curva = linspace(min(d.X), max(d.X), 150); y_curva = zeros(size(x_curva));
                    for k = 1:length(x_curva), [y_curva(k), ~] = newton_interpolacion(d.X, d.Y, x_curva(k)); end
                    plot(ax, x_curva, y_curva, 'r-', 'LineWidth', 1.5);
                    plot(ax, d.xint, y_resultado, 'g*', 'MarkerSize', 12, 'LineWidth', 2);
                    xlabel(ax, 'Eje X'); ylabel(ax, 'Eje Y');
                    title(ax, sprintf('Newton: f(%.2f) = %.4f', d.xint, y_resultado));
                    legend(ax, 'Puntos Base', 'Polinomio Pn(x)', 'Punto Interpolado', 'Location', 'northeast');
                    hold(ax, 'off');

                case 7
                    mostrar_salida('texto');
                    [valido, d, err_msg] = validar_entradas('interpolacion', ...
                        get(txt_1,'String'), get(txt_2,'String'), get(txt_3,'String'));
                    if ~valido, error(err_msg); end

                    n_grado = length(d.X) - 1;
                    y_resultado = lagrange_interpolacion(d.X, d.Y, n_grado, d.xint);

                    salida_texto = sprintf('=== INTERPOLACIÓN DE LAGRANGE ===\n\n');
                    salida_texto = [salida_texto, sprintf('Grado del polinomio (n): %d\n', n_grado)];
                    salida_texto = [salida_texto, sprintf('Punto evaluado (xint): %.4f\n', d.xint)];
                    salida_texto = [salida_texto, sprintf('Resultado obtenido (yint): %.6f\n\n', y_resultado)];
                    set(txt_resultado, 'String', salida_texto);

                    hold(ax, 'on'); grid(ax, 'on');
                    plot(ax, d.X, d.Y, 'mo', 'MarkerSize', 8, 'MarkerFaceColor', 'm');
                    x_curva = linspace(min(d.X), max(d.X), 150); y_curva = zeros(size(x_curva));
                    for k = 1:length(x_curva), y_curva(k) = lagrange_interpolacion(d.X, d.Y, n_grado, x_curva(k)); end
                    plot(ax, x_curva, y_curva, 'b-', 'LineWidth', 1.5);
                    plot(ax, d.xint, y_resultado, 'r*', 'MarkerSize', 12, 'LineWidth', 2);
                    xlabel(ax, 'Eje X'); ylabel(ax, 'Eje Y'); title(ax, 'Polinomio Interpolante de Lagrange');
                    legend(ax, 'Puntos Base', 'Polinomio L_n(x)', 'Punto Interpolado', 'Location', 'northeast');
                    hold(ax, 'off');

                case 8
                    mostrar_salida('texto');
                    [valido, d, err_msg] = validar_entradas('integracion', get(txt_1,'String'), get(txt_2,'String'));
                    if ~valido, error(err_msg); end

                    h = d.b - d.a;
                    f0 = d.f_inline(d.a); f1 = d.f_inline(d.b);
                    res_integral = trapecio('simple', h, f0, f1);

                    salida = sprintf('=== REGLA DEL TRAPECIO SIMPLE ===\n\n');
                    salida = [salida, sprintf('Límites: a = %.4f, b = %.4f\n', d.a, d.b)];
                    salida = [salida, sprintf('f(a) = %.6f, f(b) = %.6f\n', f0, f1)];
                    salida = [salida, sprintf('Ancho (h) = %.4f\n\n', h)];
                    salida = [salida, sprintf('INTEGRAL APROXIMADA = %.8f\n', res_integral)];
                    set(txt_resultado, 'String', salida);

                    hold(ax, 'on'); grid(ax, 'on');
                    x_trapecio = [d.a, d.b, d.b, d.a]; y_trapecio = [f0, f1, 0, 0];
                    h_fill = fill(x_trapecio, y_trapecio, [0.9 0.9 1], 'Parent', ax);
                    set(h_fill, 'EdgeColor', 'b', 'LineWidth', 1.5);
                    plot(ax, [d.a, d.b], [f0, f1], 'b-', 'LineWidth', 2.5);
                    x_c = linspace(d.a - 0.1, d.b + 0.1, 100); y_c = arrayfun(d.f_inline, x_c);
                    plot(ax, x_c, y_c, 'k-', 'LineWidth', 2);
                    xlabel(ax, 'X'); ylabel(ax, 'Y'); title(ax, 'Regla del Trapecio Simple');
                    legend(ax, 'Área Trapecio', 'Tapa Trapecio', 'f(x) Real', 'Location', 'northeast');
                    hold(ax, 'off');

                case 9
                    mostrar_salida('tabla');
                    [valido, d, err_msg] = validar_entradas('integracion', get(txt_1,'String'), get(txt_2,'String'), get(txt_3,'String'));
                    if ~valido, error(err_msg); end

                    h = (d.b - d.a) / d.n;
                    x_nodos = linspace(d.a, d.b, d.n + 1);
                    y_nodos = arrayfun(d.f_inline, x_nodos);

                    res_integral = trapecio('multiple', h, d.n, y_nodos);

                    mat_datos = [(0:d.n)', x_nodos', y_nodos'];
                    set(tbl_resultado, 'Data', num2cell(mat_datos), 'ColumnName', {'i (Nodo)', 'x_i', 'f(x_i)'});

                    hold(ax, 'on'); grid(ax, 'on');
                    x_trapecios = [x_nodos, d.b, d.a]; y_trapecios = [y_nodos, 0, 0];
                    h_fill = fill(x_trapecios, y_trapecios, [0.85 0.95 0.85], 'Parent', ax);
                    set(h_fill, 'EdgeColor', 'g', 'LineWidth', 1.2);
                    stem(ax, x_nodos, y_nodos, 'r--', 'Marker', 'none');
                    x_c = linspace(d.a - 0.1, d.b + 0.1, 200); y_c = arrayfun(d.f_inline, x_c);
                    plot(ax, x_c, y_c, 'k-', 'LineWidth', 2);
                    xlabel(ax, 'X'); ylabel(ax, 'Y');
                    title(ax, sprintf('Trapecio Múltiple (n=%d) | I ≈ %.6f', d.n, res_integral));
                    legend(ax, 'Suma Trapecios', 'Divisiones', 'f(x) Real', 'Location', 'northeast');
                    hold(ax, 'off');

                case 10
                    sub_tipo = get(combo_simpson, 'Value');
                    cod_simpson = '';
                    if sub_tipo == 3, cod_simpson = '13m'; end

                    [valido, d, err_msg] = validar_entradas('integracion', ...
                        get(txt_1,'String'), get(txt_2,'String'), get(txt_3,'String'), cod_simpson);
                    if ~valido, error(err_msg); end

                    switch sub_tipo
                        case 1 % a) Simpson 1/3 Simple
                            mostrar_salida('texto');
                            n = 2; h = (d.b - d.a) / n;
                            x_nodos = linspace(d.a, d.b, n + 1); y_nodos = arrayfun(d.f_inline, x_nodos);
                            res_integral = simpson('13', h, y_nodos(1), y_nodos(2), y_nodos(3));
                            nombre_metodo = 'Simpson 1/3 Simple';

                        case 2 % b) Simpson 3/8 Simple
                            mostrar_salida('texto');
                            n = 3; h = (d.b - d.a) / n;
                            x_nodos = linspace(d.a, d.b, n + 1); y_nodos = arrayfun(d.f_inline, x_nodos);
                            res_integral = simpson('38', h, y_nodos(1), y_nodos(2), y_nodos(3), y_nodos(4));
                            nombre_metodo = 'Simpson 3/8 Simple';

                        case 3 % c) Simpson 1/3 Múltiple
                            mostrar_salida('tabla');
                            n = d.n; h = (d.b - d.a) / n;
                            x_nodos = linspace(d.a, d.b, n + 1); y_nodos = arrayfun(d.f_inline, x_nodos);
                            res_integral = simpson('13m', h, n, y_nodos);
                            nombre_metodo = 'Simpson 1/3 Múltiple';

                            mat_datos = [(0:n)', x_nodos', y_nodos'];
                            set(tbl_resultado, 'Data', num2cell(mat_datos), 'ColumnName', {'Nodo (i)', 'x_i', 'f(x_i)'});

                        case 4 % d) Simpson Adaptativo
                            mostrar_salida('tabla');
                            n = d.n; h = (d.b - d.a) / n;
                            x_nodos = linspace(d.a, d.b, n + 1); y_nodos = arrayfun(d.f_inline, x_nodos);
                            res_integral = simpson('int', d.a, d.b, n, y_nodos);
                            nombre_metodo = 'Simpson Adaptativo';

                            mat_datos = [(0:n)', x_nodos', y_nodos'];
                            set(tbl_resultado, 'Data', num2cell(mat_datos), 'ColumnName', {'Nodo (i)', 'x_i', 'f(x_i)'});
                    end

                    if sub_tipo == 1 || sub_tipo == 2
                        salida = sprintf('=== REGLA DE %s ===\n\n', upper(nombre_metodo));
                        salida = [salida, sprintf('Límites: a = %.4f, b = %.4f\n', d.a, d.b)];
                        salida = [salida, sprintf('Segmentos (n) = %d, Paso (h) = %.6f\n\n', n, h)];
                        salida = [salida, sprintf('INTEGRAL APROXIMADA = %.8f\n', res_integral)];
                        set(txt_resultado, 'String', salida);
                    end

                    hold(ax, 'on'); grid(ax, 'on');
                    x_area = [x_nodos, d.b, d.a]; y_area = [y_nodos, 0, 0];
                    h_fill = fill(x_area, y_area, [0.85 0.9 1], 'Parent', ax);
                    set(h_fill, 'EdgeColor', 'b', 'LineWidth', 1.2);
                    plot(ax, x_nodos, y_nodos, 'bo-', 'LineWidth', 1.5, 'MarkerFaceColor', 'b');
                    stem(ax, x_nodos, y_nodos, 'r--', 'Marker', 'none');
                    x_c = linspace(d.a - 0.1, d.b + 0.1, 200); y_c = arrayfun(d.f_inline, x_c);
                    plot(ax, x_c, y_c, 'k-', 'LineWidth', 2);
                    xlabel(ax, 'X'); ylabel(ax, 'Y');
                    title(ax, sprintf('%s | I ≈ %.6f', nombre_metodo, res_integral));
                    legend(ax, 'Área Simpson', 'Nodos Evaluados', 'Divisiones', 'f(x) Real', 'Location', 'northeast');
                    hold(ax, 'off');

                otherwise
                    mostrar_salida('texto');
                    set(txt_resultado, 'String', 'Método en desarrollo por el resto del equipo.');
            end
            set(btn_ejecutar, 'Enable', 'on');
        catch err
            mostrar_salida('texto');
            set(txt_resultado, 'String', sprintf('⚠️ ERROR O ADVERTENCIA:\n\n%s', err.message));
            set(btn_ejecutar, 'Enable', 'on');
        end
    end

end
