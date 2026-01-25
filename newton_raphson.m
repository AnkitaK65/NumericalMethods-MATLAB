%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Newton-Raphson Method for Solving Nonlinear Equation
%
% NOTES:
% Newton-Raphson method is an iterative numerical technique used to find
% the root of a nonlinear equation. It uses the function and its derivative
% to improve the solution step by step.
%
% FORMULA:
%   x(n+1) = x(n) - f(x(n)) / f'(x(n))
%
% ALGORITHM:
% 1. Start
% 2. Assume an initial guess x0
% 3. Define the function f(x) and its derivative f'(x)
% 4. Set tolerance and maximum iterations
% 5. Compute new value using Newton-Raphson formula
% 6. Calculate error = |x(n+1) - x(n)|
% 7. If error < tolerance, stop
% 8. Otherwise, set x(n) = x(n+1) and repeat
% 9. Display final root
% 10. Stop
%
% GIVEN EQUATION:
%   f(x) = x^3 - x - 2
%
% OUTPUT:
% Step-by-step iteration values in tabular form
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc;
clear;

% ---------------- STEP 1: Define Function ----------------
f  = @(x) x^3 - x - 2;      % Given function f(x)
df = @(x) 3*x^2 - 1;        % Derivative f'(x)

% ---------------- STEP 2: Initial Guess ----------------
x0 = 1.5;                  % Initial guess
% Initial guess for x = 1.5

% ---------------- STEP 3: Tolerance ----------------
tol = 0.001;

% ---------------- STEP 4: Iteration Counter ----------------
iter = 0;

% ---------------- STEP 5: Display Table Heading ----------------
fprintf('------------------------------------------------------------\n');
fprintf('Iter\t   x value\t   f(x)\t\t Error\n');
fprintf('------------------------------------------------------------\n');

% ---------------- STEP 6: Iteration Loop ----------------
while true
    iter = iter + 1;
    
    % Newton-Raphson formula
    x1 = x0 - f(x0)/df(x0);
    
    % Calculate error
    err = abs(x1 - x0);
    
    % Display iteration values
    fprintf('%2d\t  %.6f\t  %.6f\t  %.6f\n', iter, x1, f(x1), err);
    
    % Check stopping condition
    if err < tol
        break;
    end
    
    % Update value for next iteration
    x0 = x1;
end

fprintf('------------------------------------------------------------\n');

% ---------------- STEP 7: Display Final Answer ----------------
fprintf('Final Solution:\n');
fprintf('Root = %.6f\n', x1);
fprintf('Number of iterations = %d\n', iter);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Expected Output (approx.)
% ------------------------------------------------------------
% Iter	   x value	   f(x)		 Error
% ------------------------------------------------------------
% 1	  1.521739	  0.002137	  0.021739
% 2	  1.521380	  0.000001	  0.000359
% ------------------------------------------------------------
% Final Solution:
% Root = 1.521380
% Number of iterations = 2
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
