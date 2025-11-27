%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Regula-Falsi Method (False Position Method) - MATLAB Program
%
% Problem: Find the root of f(x) = x^3 - x - 2
% Interval: [1, 2]
% Tolerance: 0.001
%
% Method Steps:
% 1. Check that f(a)*f(b) < 0 (root must lie in interval)
% 2. Compute x using formula:
%       x = (a*f(b) - b*f(a)) / (f(b) - f(a))
% 3. Replace 'a' or 'b' depending on sign change
% 4. Stop when |f(x)| < tol
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc;
clear;

% Define the function
f = @(x) x^3 - x - 2;

% Initial interval
a = 1;
b = 2;

tol = 0.001;
iter = 0;

% Print table header
fprintf('Iter\t     a\t\t     b\t\t     x\t\t   f(x)\n');
fprintf('---------------------------------------------------------------\n');

% Regula-Falsi Loop
while true
    iter = iter + 1;

    % False position formula
    x = (a*f(b) - b*f(a)) / (f(b) - f(a));

    % Print iteration table
    fprintf('%2d\t %8.4f\t %8.4f\t %8.4f\t %8.4f\n', iter, a, b, x, f(x));

    % Stopping condition
    if abs(f(x)) < tol
        fprintf('\nRoot found at x = %.4f after %d iterations\n', x, iter);
        break;
    end

    % Update interval
    if f(a)*f(x) < 0
        b = x;
    else
        a = x;
    end
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Expected Output (approx.)
%
% Iter	     a		     b		     x		   f(x)
% ---------------------------------------------------------------
% 1	   1.0000	   2.0000	   1.3333	  -0.9630
% 2	   1.3333	   2.0000	   1.4627	  -0.3333
% 3	   1.4627	   2.0000	   1.5040	  -0.1018
% 4	   1.5040	   2.0000	   1.5163	  -0.0299
% 5	   1.5163	   2.0000	   1.5199	  -0.0087
% 6	   1.5199	   2.0000	   1.5210	  -0.0025
% 7	   1.5210	   2.0000	   1.5213	  -0.0007  <-- Stopping Iteration
% 
% Root found at x = 1.5213 after 7 iterations
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
