%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Newton's Method for System of Nonlinear Equations
%
% NOTES:
% This method solves a system of nonlinear equations using derivatives.
% It starts with an initial guess and improves the solution step by step.
%
% FORMULA:
%   X(new) = X(old) - J \ F
%
% ALGORITHM:
% 1. Start
% 2. Assume initial values for x and y
% 3. Set tolerance and maximum iterations
% 4. Convert equations into F(X) = 0 form
% 5. Form Jacobian matrix J(X)
% 6. Compute new values using Newton's formula
% 7. Calculate error = |X(new) - X(old)|
% 8. If error < tolerance, stop
% 9. Otherwise, repeat steps 4 to 8
% 10. Display final solution
% 11. Stop
%
% GIVEN EQUATIONS:
%   x^2 + y^2 = 4
%   x - y = 1
%
% OUTPUT:
% Step-by-step iteration values in tabular form
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc;
clear;

% ---------------- STEP 1: Initial Guess ----------------
x = [1; 1];     % x(1) = x value, x(2) = y value
% Initial guess for x = 1
% Initial guess for y = 1

% ---------------- STEP 2: Tolerance ----------------
tol = 0.001;

% ---------------- STEP 3: Display Table Heading ----------------
fprintf('------------------------------------------------------------\n');
fprintf('Iter\t   x value\t   y value\t   Error\n');
fprintf('------------------------------------------------------------\n');

% ---------------- STEP 4: Iteration Loop ----------------
for iter = 1:20
    
    % Convert equations into F(X) = 0 form
    F = [x(1)^2 + x(2)^2 - 4;
         x(1) - x(2) - 1];

    % Jacobian matrix J(X)
    J = [2*x(1), 2*x(2);
         1,      -1];

    % Newton's method formula
    x_new = x - J\F;

    % Calculate error (change in values)
    err = norm(x_new - x);

    % Display iteration values
    fprintf('%2d\t  %.6f\t  %.6f\t  %.6f\n', ...
            iter, x_new(1), x_new(2), err);

    % Check stopping condition
    if err < tol
        break;
    end

    % Update old values
    x = x_new;
end

fprintf('------------------------------------------------------------\n');

% ---------------- STEP 5: Display Final Answer ----------------
fprintf('Final Solution:\n');
fprintf('x = %.4f\n', x_new(1));
fprintf('y = %.4f\n', x_new(2));

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Expected Output (approx.)
% ------------------------------------------------------------
% Iter	   x value	   y value	   Error
% ------------------------------------------------------------
% 1	  2.000000	  1.000000	  1.000000
% 2	  1.833333	  0.833333	  0.235702
% 3	  1.822917	  0.822917	  0.014731
% 4	  1.822876	  0.822876	  0.000058
% ------------------------------------------------------------
% Final Solution:
% x = 1.8229
% y = 0.8229
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%