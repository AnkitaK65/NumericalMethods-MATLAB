%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Secant Method - MATLAB Program
%
% Problem: Find the root of f(x) = x^3 - x - 2 using Secant Method
% Initial guesses: x0 = 1, x1 = 2
% Tolerance: 0.001
% Maximum Iterations: 50
%
% Method:
% 1. Start with two initial guesses x0 and x1
% 2. Compute next approximation:
%       x2 = x1 - f(x1)*(x1-x0)/(f(x1)-f(x0))
% 3. Check |x2 - x1| < tol → Stop
% 4. Else, update x0 = x1, x1 = x2 and repeat
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc;
clear;

% Function definition
f = @(x) x^3 - x - 2;

% Initial guesses
x0 = 1;
x1 = 2;

tol = 0.001;
maxIter = 50;
iter = 0;

fprintf('Iter\t   x0\t\t   x1\t\t   x2\t\t   f(x2)\n');
fprintf('-------------------------------------------------------------\n');

while iter < maxIter
    iter = iter + 1;

    % Secant formula
    x2 = x1 - f(x1)*(x1 - x0)/(f(x1) - f(x0));

    fprintf('%2d\t %8.4f\t %8.4f\t %8.4f\t %8.4f\n', iter, x0, x1, x2, f(x2));

    % Check for convergence
    if abs(x2 - x1) < tol
        fprintf('\nRoot found at x = %.4f after %d iterations\n', x2, iter);
        break;
    end

    % Update values for next iteration
    x0 = x1;
    x1 = x2;
end

if iter == maxIter
    fprintf('\nMethod did not converge within %d iterations.\n', maxIter);
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Expected Output (approx):
%
% Iter	   x0		   x1		   x2		   f(x2)
% -------------------------------------------------------------
%  1	   1.0000	   2.0000	   1.3333	  -0.9630
%  2	   2.0000	   1.3333	   1.4627	  -0.3333
%  3	   1.3333	   1.4627	   1.5312	   0.0586
%  4	   1.4627	   1.5312	   1.5209	  -0.0027
%  5	   1.5312	   1.5209	   1.5214	  -0.0000
% 
% Root found at x = 1.5214 after 5 iterations
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
