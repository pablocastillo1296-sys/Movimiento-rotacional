function dx = Movimiento_rotacional_funcion(~, x, m, k,r)

% x(1) = theta
% x(2) = thetadot

theta    = x(1);
thetadot = x(2);

thetaddot = -(2*k*r^2)/(3*m*r^2) * theta;

dx = zeros(2,1);
dx(1) = thetadot;
dx(2) = thetaddot;

end
