opcion = 0;

while opcion ~= 4
  clc;

  disp('==================================================');
  disp('       PROYECTO DE PROGRAMACIÓN NUMÉRICA          ');
  disp('==================================================');
  disp('1. Cálculo de raíces de funciones');
  disp('2. Resolución de sistemas de ecuaciones lineales');
  disp('3. Interpolación e Integración numérica');
  disp('4. Salir');
  disp('==================================================');

 % Solicitamos la entrada al usuario
 opcion = input('Ingrese el numero de la opcion que desea ejecutar: ');

 switch opcion
   case 1
     % Submenu para metodos de calculo de raices
     clc;
     disp('--- Calculo de Raices ---');
     disp('1. Metodo de Biseccion');
     disp('2. Metodo de Newton');
     disp('3. Metodo de la Secante');

     sub_opcion = input('Seleccione el metodo: ');

     if sub_opcion == 1
      disp('--- Iniciando Metodo de Biseccion ---');
      %----
      disp('Presione cualquier tecla para continuar');
      pause;

     elseif sub_opcion == 2
      disp('--- Iniciando Metodo de Newton ---');
      %----
      disp('Presione cualquier tecla para continuar');
      pause;

     elseif sub_opcion == 3
      disp('--- Iniciando Metodo de la Secante ---');
      %----
      disp('Presione cualquier tecla para continuar');
      pause;

     else
      disp('Opcion no valida. Volviendo al menu principal...');
      pause(2);
     end

   case 2
     % Submenu para sistemas de ecuaciones
     clc;
     disp('--- Sistemas de Ecuaciones Lineales ---');
     disp('1. Gauss con pivoteo parcial por maximo de columna');
     disp('2. Gauss-Seidel');

     sub_opcion = input('Seleccione el metodo: ');

     if sub_opcion == 1
      disp('--- Iniciando Metodo de Gauss con pivoteo parcial por maximo de columna ---');
      %----
      disp('Presione cualquier tecla para continuar');
      pause;

     elseif sub_opcion == 2
      disp('--- Iniciando Metodo de Gauss-Seidel ---');
      %Pedimos los datos al usuario
      A = input('Ingrese la matriz de coeficientes A (ej. [4 -1 0; -1 4 -1; 0 -1 4]): ')
      b = input('Ingrese el vector de terminos independientes b (ej. [15; 10; 10]): ')
      x0 = input('Ingrese el valor inicial x0 (ej. [0; 0; 0]): ')
      tol = input('Ingrese la tolerancia (ej. 1e-4 o 0.0001): ')
      max_iter = input('Ingrese el maximo de iteraciones (ej. 100): ')

      %Ejecutamos la funcion
      disp('Calculando resultados...');
      gauss_seidel(A, b, x0, tol, max_iter)

      %Pausamos para que el usuario pueda leer la tabla de resultados
      disp('Presione cualquier tecla para volver al menu principal...')
      pause;

     else
      disp('Opcion no valida. Volviendo al menu principal...');
      pause(2);
     end

   case 3
     % Submenu para sistemas de ecuaciones
     clc;
     disp('--- Interpolacion e Integracion ---');
     disp('1. Interpolacion de Newton/Lagrange');
     disp('2. Regla del Trapecio');

     sub_opcion = input('Seleccione el metodo: ');

     if sub_opcion == 1
      disp('--- Iniciando Interpolacion de Newton/Lagrange ---');
      %----
      disp('Presione cualquier tecla para continuar');
      pause;

     elseif sub_opcion == 2
      disp('--- Iniciando Regla del Trapecio ---');
      %----
      disp('Presione cualquier tecla para continuar');
      pause;

     else
      disp('Opcion no valida. Volviendo al menu principal...');
      pause(2);
     end

   case 4
    clc;
    disp('Saliendo del programa');

   Otherwise
     % Control de errores si el usuario ingresa un numero fuera del 1 al 4
     disp('Por favor, ingrese una opcion valida.');
     pause(2);
    end
 end

