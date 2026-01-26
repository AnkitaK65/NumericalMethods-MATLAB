%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Newton Forward Difference Interpolation with Polynomial Display - MATLAB
%
% NOTES:
% Newton Forward Difference Method is used to find the value of a function
% near the beginning of a uniformly spaced data table.
% It uses forward differences and assumes equal interval h.
% This version also displays the interpolating polynomial in symbolic form.
%
% FORMULA:
%   p = (x - x0) / h
%
%   y(x) = y0
%        + p Δy0
%        + p(p-1)/2! Δ²y0
%        + p(p-1)(p-2)/3! Δ³y0 + ...
%
% ALGORITHM:
% 1. Start
% 2. Read equally spaced x and y values
% 3. Calculate step size h
% 4. Construct forward difference table
% 5. Compute p = (xp - x0)/h
% 6. Substitute values in Newton forward formula to find y(xp)
% 7. Construct symbolic polynomial (optional)
% 8. Display table, polynomial, and interpolated value
% 9. Stop
%
% GIVEN DATA:
%   x : 0   1   2   3
%   y : 1   2   4   8
%
% FIND VALUE AT:
%   x = 1.5
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc;
clear;
syms x_sym;  % Symbolic variable for polynomial display

% ---------------- STEP 1: Given Data ----------------
x = [0 1 2 3];   % x-values (equally spaced)
y = [1 2 4 8];   % corresponding y-values

h  = x(2) - x(1);   % Step size
xp = 1.5;           % Value to estimate

n = length(y);      % Number of data points

fprintf('Given Data Points:\n');
fprintf('x : 0   1   2   3\n');
fprintf('y : 1   2   4   8\n\n');

% ---------------- STEP 2: Forward Difference Table ----------------
D = zeros(n,n);     % Initialize difference table
D(:,1) = y';        % First column is y-values

% Construct remaining forward differences
for j = 2:n
    for i = 1:n-j+1
        D(i,j) = D(i+1,j-1) - D(i,j-1);
    end
end

% ---------------- STEP 3: Display Forward Difference Table ----------------
fprintf('Newton Forward Difference Table:\n');
fprintf('-------------------------------------------------\n');
fprintf('x\t y\t Δy\t Δ²y\t Δ³y\n');
fprintf('-------------------------------------------------\n');

for i = 1:n
    fprintf('%.1f\t', x(i));
    for j = 1:n-i+1
        fprintf('%.4f\t', D(i,j));
    end
    fprintf('\n');
end
fprintf('-------------------------------------------------\n\n');

% ---------------- STEP 4: Compute p ----------------
p_val = (xp - x(1)) / h;   % Relative distance from first x

% ---------------- STEP 5: Newton Forward Formula ----------------
% yp = y0 + p*Δy0 + p(p-1)/2!*Δ²y0 + p(p-1)(p-2)/3!*Δ³y0
yp = D(1,1) ...
   + p_val * D(1,2) ...
   + p_val*(p_val-1)/2 * D(1,3) ...
   + p_val*(p_val-1)*(p_val-2)/6 * D(1,4);

fprintf('Interpolated value at x = %.2f is:\n', xp);
fprintf('y(%.2f) = %.4f\n\n', xp, yp);

% ---------------- STEP 6: Construct Symbolic Polynomial ----------------
p_sym = (x_sym - x(1))/h;  % symbolic p

% Build Newton forward polynomial symbolically
poly_expr = D(1,1) ...
          + D(1,2)*p_sym ...
          + D(1,3)*p_sym*(p_sym-1)/2 ...
          + D(1,4)*p_sym*(p_sym-1)*(p_sym-2)/6;

fprintf('Newton Forward Interpolating Polynomial (Symbolic Form):\n');
disp(simplify(poly_expr));   % Simplify for better readability

% ---------------- STEP 7: Evaluate polynomial at xp symbolically ----------------
yp_sym = subs(poly_expr, x_sym, xp);
fprintf('Polynomial evaluated at x = %.2f: %.4f\n', xp, double(yp_sym));

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Expected Output (approx.)
% 
% Given Data Points:
% x : 0   1   2   3
% y : 1   2   4   8
% 
% Newton Forward Difference Table:
% -------------------------------------------------
% x	    y	    Δy	    Δ²y	    Δ³y
% -------------------------------------------------
% 0.0	1.0000	1.0000	1.0000	1.0000	
% 1.0	2.0000	2.0000	2.0000	
% 2.0	4.0000	4.0000	
% 3.0	8.0000	
% -------------------------------------------------
% 
% Interpolated value at x = 1.50 is:
% y(1.50) = 2.8125
% 
% Newton Forward Interpolating Polynomial (Symbolic Form):
% x_sym^3/6 + (5*x_sym)/6 + 1
%  
% Polynomial evaluated at x = 1.50: 2.8125
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
