function dw = suspenCarroPrac3_A(t, w, u, modo)
% suspenCarro: Dinámica de suspensión con opción de solucion manuales o
% matricial.
%
% Entradas al programa:
%   t - tiempo
%   w - vector de estados [w1; w2; w3; w4]
%   u - entrada del sistema (desplazamiento del camino)
%   modo - 'manual' o 'matricial', decide cómo calcular dw
%
% Salida:
%   dw - derivadas de los estados

   
    %% --- Parámetros ---
    m1 = 290;      % kg, masa de un cuarto de la carrocería
    m2 = 59;       % kg, masa de la rueda-neumático-eje
    k1 = 16182;    % N/m, rigidez del resorte de la suspensión
    k2 = 19000;    % N/m, rigidez del resorte de la llanta
    b1 = 1000;     % Ns/m, coeficiente del amortiguador
    f = 0;         % N, fuerza del actuador (controlador activo)

    % --- Matrices A y B ---
    A = [  0        1        0         0;
          -k1/m1  -b1/m1   k1/m1     b1/m1;
            0        0        0         1;
           k1/m2   b1/m2  -(k1+k2)/m2 -b1/m2 ];
    B = [0; 0; 0; k2/m2];

    %if false  % todo este bloque queda "comentado"

    % Calculo dw 
    switch modo
        case 'manual'
            % Derivadas explícitas
            w1_ddot = (-b1*w(2) + b1*w(4) - k1*w(1) + k1*w(3) + f)/m1;
            w3_ddot = (b1*w(2) - b1*w(4) + k1*w(1) - (k1+k2)*w(3) - f + k2*u)/m2;

            dw = zeros(4,1);
            dw(1) = w(2);
            dw(2) = w1_ddot;
            dw(3) = w(4);
            dw(4) = w3_ddot;
     

        case 'matriz'
            % Usar forma matricial
            dw = A*w + B*u;

        otherwise
            error('Modo desconocido. Debe ser "manual" o "matriz".');
    end
end
