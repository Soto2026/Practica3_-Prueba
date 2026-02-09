% main_suspenCarro.m
clear; clc; close all;

% Preguntar al usuario.     (la 's' indica la entrada de un string)
modo = input('Elija el modo de calculo ("Ecuaciones de Estado" o "Matricial"): ','s'); 
                                                    

%Condiciones iniciales
w0 = [0; 0; 0; 0];
tspan = [0 10];

%Entradas al sistema
z1 = @(t) 0.05*sin(0.5*pi*t);
z2 = @(t) 0.05*sin(20*pi*t);

% Integrar con ODE45
odefun1 = @(t,w) suspenCarroPrac3_A(t,w,z1(t),modo);
[t1, w1] = ode45(odefun1, tspan, w0);

odefun2 = @(t,w) suspenCarroPrac3_A(t,w,z2(t),modo);
[t2, w2] = ode45(odefun2, tspan, w0);



%{
% Graficar
figure;
plot(t1, w1(:,1), 'b', 'LineWidth', 1.5); hold on;
plot(t2, w2(:,1), 'b--', 'LineWidth', 1.5);
plot(t1, w1(:,3), 'r', 'LineWidth', 1.5);
plot(t2, w2(:,3), 'r--', 'LineWidth', 1.5);

xlabel('Tiempo (s)');
ylabel('Desplazamiento (m)');
legend('Desplazamiento vertical z1 ','Desplazamiento vertical z2 ','Rueda z1','Rueda z2');
title(['Respuesta de suspensión, modo: ', modo]);
grid on;
%}

%% Gráficas en una sola ventana usando subplots
figure;

% 1)  z1 vs z2
subplot(3,1,1); % 3 filas, 1 columna, primer gráfico
plot(t1, w1(:,1), 'b', 'LineWidth', 1.5); hold on;
plot(t2, w2(:,1), 'b--', 'LineWidth', 1.5);
plot(t1, w1(:,3), 'r', 'LineWidth', 1.5);
plot(t2, w2(:,3), 'r--', 'LineWidth', 1.5);
xlabel('Tiempo (s)');
ylabel('Desplazamiento (m)');
legend('Carro z1','Carro z2','Rueda z1','Rueda z2');
title(['Comparativa de suspensión, modo: ', modo]);
grid on;

% 2) Solo z1
subplot(3,1,2); % segundo gráfico
plot(t1, w1(:,1), 'b', 'LineWidth', 1.5); hold on;
plot(t1, w1(:,3), 'r', 'LineWidth', 1.5);
xlabel('Tiempo (s)');
ylabel('Desplazamiento (m)');
legend('Carro z1','Rueda z1');
title(['Respuesta de suspensión con z1(t), modo: ', modo]);
grid on;

% 3) Solo z2
subplot(3,1,3); % tercer gráfico
plot(t2, w2(:,1), 'b', 'LineWidth', 1.5); hold on;
plot(t2, w2(:,3), 'r', 'LineWidth', 1.5);
xlabel('Tiempo (s)');
ylabel('Desplazamiento (m)');
legend('Carro z2','Rueda z2');
title(['Respuesta de suspensión con z2(t), modo: ', modo]);
grid on;
