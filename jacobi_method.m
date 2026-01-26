%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Jacobi Iterative Method - MATLAB Program
%
% NOTES:
% Jacobi Method is an iterative technique used to solve a system of
% linear equations. Each variable is calculated using OLD values from
% the previous iteration.
%
% FORMULA:
%   x1 = (b1 - a12*x2 - a13*x3) / a11
%   x2 = (b2 - a21*x1 - a23*x3) / a22
%   x3 = (b3 - a31*x1 - a32*x2) / a33
%
% ALGORITHM:
% 1. Start
% 2. Write the system in AX = B form
% 3. Assume initial guess for x
% 4. Set tolerance
% 5. Compute new values using Jacobi formula
% 6. Calculate error = |X(new) - X(old)|
% 7. If error < tolerance, stop
% 8. Otherwise repeat from step 5
% 9. Display final solution
% 10. Stop
%
% GIVEN SYSTEM OF EQUATIONS:
%   10x1 -  x2 + 2x3 =  6
%   -x1 + 11x2 - x3 = 25
%    2x1 -  x2 +10x3 = -11
%
% OUTPUT:
% Step-by-step iteration values in tabular form
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc;
clear;

% ---------------- STEP 1: Coefficient Matrix ----------------
A = [10 -1  2;
     -1 11 -1;
      2 -1 10];

B = [6; 25; -11];

% ---------------- STEP 2: Initial Guess ----------------
x = [0; 0; 0];   % Initial guess: x1 = 0, x2 = 0, x3 = 0

% ---------------- STEP 3: Tolerance ----------------
tol = 0.001;

% ---------------- STEP 4: Display Initial Equations ----------------
fprintf('Initial System of Equations:\n');
fprintf('10x1 - x2 + 2x3 = 6\n');
fprintf('-x1 + 11x2 - x3 = 25\n');
fprintf('2x1 - x2 + 10x3 = -11\n\n');

% ---------------- STEP 5: Table Heading ----------------
fprintf('-------------------------------------------------------------\n');
fprintf('Iter\t   x1\t\t   x2\t\t   x3\t\t Error\n');
fprintf('-------------------------------------------------------------\n');

iter = 0;

% ---------------- STEP 6: Iterative Process ----------------
while true
    iter = iter + 1;

    % Jacobi formula (using OLD values)
    x_new(1) = (B(1) - A(1,2)*x(2) - A(1,3)*x(3)) / A(1,1);
    x_new(2) = (B(2) - A(2,1)*x(1) - A(2,3)*x(3)) / A(2,2);
    x_new(3) = (B(3) - A(3,1)*x(1) - A(3,2)*x(2)) / A(3,3);

    % Calculate error
    err = norm(x_new' - x);

    % Display iteration values
    fprintf('%2d\t %.6f\t %.6f\t %.6f\t %.6f\n', ...
            iter, x_new(1), x_new(2), x_new(3), err);

    % Check stopping condition
    if err < tol
        break;
    end

    % Update old values
    x = x_new';
end

fprintf('-------------------------------------------------------------\n');

% ---------------- STEP 7: Final Answer ----------------
disp('Final Solution:');
fprintf('x1 = %.4f\n', x_new(1));
fprintf('x2 = %.4f\n', x_new(2));
fprintf('x3 = %.4f\n', x_new(3));

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Expected Output (approx.)
%
% Initial System of Equations:
% 10x1 - x2 + 2x3 = 6
% -x1 + 11x2 - x3 = 25
% 2x1 - x2 + 10x3 = -11
% 
% -------------------------------------------------------------
% Iter	   x1		   x2		   x3		 Error
% -------------------------------------------------------------
%  1	 0.600000	 2.272727	 -1.100000	 2.595244
%  2	 1.047273	 2.227273	 -0.992727	 0.462197
%  3	 1.021273	 2.277686	 -1.086727	 0.109788
%  4	 1.045114	 2.266777	 -1.076486	 0.028148
%  5	 1.041975	 2.269875	 -1.082345	 0.007334
%  6	 1.043457	 2.269057	 -1.081407	 0.001935
%  7	 1.043187	 2.269277	 -1.081786	 0.000514
% -------------------------------------------------------------
% Final Solution:
% x1 = 1.0432
% x2 = 2.2693
% x3 = -1.0818
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
