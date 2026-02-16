clear; clc; close all

m = 10;      
r = 0.05;    
k = 100;      

theta0    = 0;
thetadot0 = 2;

X0 = [theta0; thetadot0];

tspan = [0 10];

[t, X] = ode45(@(t,x) Movimiento_rotacional_funcion(t,x,m,k,r), tspan, X0);

theta    = X(:,1);
thetadot = X(:,2);

figure

subplot(2,2,1)
plot(t, theta, 'LineWidth', 2)
grid on
xlabel('t [s]')
ylabel('\theta [rad]')
title('\theta(t)')

subplot(2,2,2)
plot(t, thetadot, 'LineWidth', 2)
grid on
xlabel('t [s]')
ylabel('θ̇  [rad/s]')
title('θ̇ (t)')
