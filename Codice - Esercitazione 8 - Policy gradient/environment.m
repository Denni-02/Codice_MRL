function [sp, r, isTerminal] = environment(s, a)
% implement the LQR control for a double integrator

% define the system dynamics
A = [0, 1; 1/2, 1/4];
B = [0; 1];

% determine next state
sp = A*s + B*a;

% define cost matrices
Q = eye(2);
R = 1;

% compute the cost
r = -(s'*Q*s + a'*R*a);

% determine if the state is terminal
if norm(sp) < 1e-2
    isTerminal = true;
else
    isTerminal = false;
end

