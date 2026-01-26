%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Newton Backward Difference Interpolation with Polynomial Display - MATLAB
%
% NOTES:
% Newton Backward Difference Method is used to find the value of a function
% near the end of a uniformly spaced data table.
% It uses backward differences and assumes equal interval h.
% This version also displays the interpolating polynomial in symbolic form.
%
% FORMULA:
%   p = (x - xn) / h
%
%   y(x) = yn
%        + p Δy_n
%        + p(p+1)/2! Δ²y_n
%        + p(p+1)(p+2)/3! Δ³y_n + ...
%
% ALGORITHM:
% 1. Start
% 2. Read equally spaced x and y values
% 3. Calculate step size h
% 4. Construct backward difference table
% 5. Compute p = (xp - xn)/h
% 6. Substitute values in Newton backward formula to find y(xp)
% 7. Construct symbolic polynomial (optional)
% 8. Display table, polynomial, and interpolated value
% 9. Stop
%
% GIVEN DATA:
%   x : 0   1   2   3
%   y : 1   2   4   8
%
% FIND VALUE AT:
%   x = 2.5
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc;
clear;
syms x_sym;  % Symbolic variable for polynomial display

% ---------------- STEP 1: Given Data ----------------
x = [0 1 2 3];   % x-values (equally spaced)
y = [1 2 4 8];   % corresponding y-values

h  = x(2) - x(1);   % Step size
xp = 2.5;           % Value to estimate

n = length(y);      % Number of data points

fprintf('Given Data Points:\n');
fprintf('x : 0   1   2   3\n');
fprintf('y : 1   2   4   8\n\n');

% ---------------- STEP 2: Backward Difference Table ----------------
D = zeros(n,n);     % Initialize difference table
D(:,1) = y';        % First column is y-values

% Construct backward differences
for j = 2:n
    for i = n:-1:j
        D(i,j) = D(i,j-1) - D(i-1,j-1);
    end
end

% ---------------- STEP 3: Display Backward Difference Table ----------------
fprintf('Newton Backward Difference Table:\n');
fprintf('-------------------------------------------------\n');
fprintf('x\t y\t Δy\t Δ²y\t Δ³y\n');
fprintf('-------------------------------------------------\n');

for i = 1:n
    fprintf('%.1f\t', x(i));
    for j = 1:i
        fprintf('%.4f\t', D(i,j));
    end
    fprintf('\n');
end
fprintf('-------------------------------------------------\n\n');

% ---------------- STEP 4: Compute p ----------------
p_val = (xp - x(end)) / h;   % Relative distance from last x

% ---------------- STEP 5: Newton Backward Formula ----------------
% yp = yn + p*Δy_n + p(p+1)/2!*Δ²y_n + p(p+1)(p+2)/3!*Δ³y_n
yp = D(end,1) ...
   + p_val * D(end,2) ...
   + p_val*(p_val+1)/2 * D(end,3) ...
   + p_val*(p_val+1)*(p_val+2)/6 * D(end,4);

fprintf('Interpolated value at x = %.2f is:\n', xp);
fprintf('y(%.2f) = %.4f\n\n', xp, yp);

% ---------------- STEP 6: Construct Symbolic Polynomial ----------------
p_sym = (x_sym - x(end))/h;  % symbolic p

% Build Newton backward polynomial symbolically
poly_expr = D(end,1) ...
          + D(end,2)*p_sym ...
          + D(end,3)*p_sym*(p_sym+1)/2 ...
          + D(end,4)*p_sym*(p_sym+1)*(p_sym+2)/6;

fprintf('Newton Backward Interpolating Polynomial (Symbolic Form):\n');
disp(simplify(poly_expr));   % Simplify for readability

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
% Newton Backward Difference Table:
% -------------------------------------------------
% x	    y	    Δy	    Δ²y	    Δ³y
% -------------------------------------------------
% 0.0	1.0000	
% 1.0	2.0000	1.0000	
% 2.0	4.0000	2.0000	1.0000	
% 3.0	8.0000	4.0000	2.0000	1.0000	
% -------------------------------------------------
% 
% Interpolated value at x = 2.50 is:
% y(2.50) = 5.6875
% 
% Newton Backward Interpolating Polynomial (Symbolic Form):
% x_sym^3/6 + (5*x_sym)/6 + 1
%  
% Polynomial evaluated at x = 2.50: 5.6875
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
