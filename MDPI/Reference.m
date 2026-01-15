T_total = 15;      % Duración total
dt = 0.05;         % Paso de tiempo

% 1. RAMPA (0s a 2.5s): De 0 a 100
t1 = 0:dt:2.5;
v1 = linspace(0, 100, length(t1));

% 2. MESETA (2.5s a 5s): Mantiene 100
t2 = 2.51:dt:5;    
v2 = 100 * ones(size(t2));

% 3. CICLO COSENOIDAL COMPLETO (5s a 10s)
t3 = 5.01:dt:10;

theta = linspace(-0.9273, 2*pi, length(t3)); 
v3 = 70 + 50 * cos(theta); 

% 4. ESCALERA (10s a 15s)
t4_puntos = [10.01, 11.5, 11.51, 13, 13.01, 14.5, 14.51, 15];
v4_puntos = [120,   120,  80,    80, 40,    40,   0,     0];

time_vec = [t1, t2, t3, t4_puntos];
value_vec = [v1, v2, v3, v4_puntos];

% --- Graficar para validar ---
figure; 
plot(time_vec, value_vec, 'b-', 'LineWidth', 2); 
title('Señal Final: Ciclo Coseno Completo + Escalera'); 
grid on;
xlabel('Tiempo (s)'); ylabel('Amplitud');
axis([0 15 0 130]);
