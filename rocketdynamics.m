function dYdt = rocketdynamics(t, Y, g)

% Y(1) = height (y)
% Y(2) = velocity (v)

y = Y(1);      % current height
v = Y(2);      % current velocity

% Differential equations
dydt = v;      % derivative of position = velocity
dvdt = -g;     % derivative of velocity = acceleration (gravity)

% Return as column vector
dYdt = [dydt; dvdt];

end