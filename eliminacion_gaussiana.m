function x = eliminacion_gaussiana(A, b)
  [m, n] = size(A);
  if m ~= n
    error('La matriz debe ser cuadrada.');
  endif

  Ab = [A, b];

  %Pivoteo parcial
  for k = 1:n-1

    [valor_max, indice_relativo] = max(abs(Ab(k:n, k)));

    fila_max = indice_relativo + k - 1;

    if valor_max == 0
      error('El sistema no tiene solución única (matriz singular).');
    endif

    if fila_max ~= k
      temp = Ab(k, :);
      Ab(k, :) = Ab(fila_max, :);
      Ab(fila_max, :) = temp;
    endif

    % Proceso de eliminación
    for i = k+1:n
      factor = Ab(i,k) / Ab(k,k);
      Ab(i, k:n+1) = Ab(i, k:n+1) - factor * Ab(k, k:n+1);
    endfor
  endfor

  % Sustitución hacia atrás
  x = zeros(n, 1);
  x(n) = Ab(n, n+1) / Ab(n, n);

  for i = n-1:-1:1
    suma = Ab(i, i+1:n) * x(i+1:n);
    x(i) = (Ab(i, n+1) - suma) / Ab(i, i);
  endfor
end

