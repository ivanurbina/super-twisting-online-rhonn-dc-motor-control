clear all;close all;clc;

R = 6.2;         % Resistencia [Ω] 
L = 0.5e-3;     % Inductancia [H] 
J = 1e-4;       % Inercia 
B = 1.85e-4;       % Coeficiente de friccion 
Kt = 0.04943;       % Constante de par [Nm/A]
Kb = 0.04943;       % Constante de FEM [V·s/rad]
Ts = 1e-4;       % Periodo de muestreo [s]

s = tf('s')
W_V = Kt / ((J*s+B)*(L*s+R)+Kt*Kb);
disp('Funcion de transferencia W(s)/V(s):');
W_V

% Sistema disccreto
Tz = c2d(W_V,Ts);
disp('Funcion de transferencia W(z)/V(z):');
Tz

step(12 * W_V);
title('Respuesta al escalon de W/V');
grid on;
hold on;
step(12 * Tz);

% Matrices de espacio de estados 
A = [-R/L, -Kb/L;
     Kt/J, -B/J];

B = [1/L;
     0];

C = [0, 1]; 

D = 0;

% Crear sistema en espacio de estados
system = ss(A, B, C, D);

disp('Sistema en espacio de estados continuo:');
system
sys_d = c2d(system, Ts, 'zoh'); 
sys_d

% Respuesta al escalon
figure;
step(12 * system);
title('Respuesta al escalon espacio de estados');
grid on;
hold on;
step(12 * sys_d);
