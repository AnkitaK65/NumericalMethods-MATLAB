%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Cubic Spline Interpolation (Expanded Polynomial Form) - MATLAB Program
%
% NOTES:
% Cubic spline interpolation fits a piecewise cubic polynomial through
% all given data points such that:
% 1. The spline passes through all data points.
% 2. First and second derivatives are continuous at internal knots.
% 3. MATLAB's spline() uses a not-a-knot end condition by default.
%
% Each interval [x_i, x_{i+1}] has a cubic polynomial of the form:
%
%   S_i(x) = a_i + b_i(x - x_i) + c_i(x - x_i)^2 + d_i(x - x_i)^3
%
% This program also expands S_i(x) into standard form:
%
%   S_i(x) = A_i*x^3 + B_i*x^2 + C_i*x + D_i
%
% FORMULA:
% Cubic spline is obtained by solving a system ensuring continuity of
% function, first derivative, and second derivative.
%
% ALGORITHM:
% 1. Start
% 2. Read x and y data points
% 3. Compute spline coefficients using MATLAB spline()
% 4. For each interval:
%       a) Construct symbolic cubic polynomial
%       b) Expand to standard polynomial form
%       c) Display polynomial
% 5. Identify the interval containing xp
% 6. Evaluate spline at xp using correct polynomial
% 7. Display interpolated value
% 8. Stop
%
% GIVEN DATA:
%   x : 1   2   3   4
%   y : 1   4   9  16
%
% FIND VALUE AT:
%   xp = 2.5
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc;
clear;
syms x_sym;   % symbolic variable

% ---------------- STEP 1: Given Data ----------------
x  = [1 2 3 4];
y  = [1 4 9 16];
xp = 2.5;

n = length(x);

fprintf('Given Data Points:\n');
fprintf('x : ');
fprintf('%.1f ', x);
fprintf('\n');
fprintf('y : ');
fprintf('%.1f ', y);
fprintf('\n\n');

% ---------------- STEP 2: Cubic Spline Coefficients ----------------
pp = spline(x, y);

fprintf('Cubic Spline Coefficients (d, c, b, a for each interval):\n');
disp(pp.coefs);

% NOTE:
% MATLAB stores coefficients as:
% S_i(x) = d*(x-x_i)^3 + c*(x-x_i)^2 + b*(x-x_i) + a

% ---------------- STEP 3: Symbolic Polynomial for Each Interval ----------------
fprintf('Symbolic Cubic Polynomials in Standard Form for each interval:\n\n');

for i = 1:n-1
    % Extract coefficients
    d = pp.coefs(i,1);
    c = pp.coefs(i,2);
    b = pp.coefs(i,3);
    a = pp.coefs(i,4);
    
    % Construct symbolic polynomial (use vpa to avoid ugly fractions)
    S_shifted = vpa(a) ...
              + vpa(b)*(x_sym - x(i)) ...
              + vpa(c)*(x_sym - x(i))^2 ...
              + vpa(d)*(x_sym - x(i))^3;
    
    % Expand to standard form
    S_expanded = expand(S_shifted);
    
    fprintf('Interval [%.1f, %.1f]:\n', x(i), x(i+1));
    disp(S_expanded);
    
    % Evaluate at xp if xp lies in this interval
    if xp >= x(i) && xp <= x(i+1)
        yp = double(subs(S_expanded, x_sym, xp));
        interval_found = i;
    end
end

% ---------------- STEP 4: Display Interpolated Value ----------------
fprintf('\nInterpolated value at x = %.2f lies in interval [%.1f, %.1f]:\n', ...
        xp, x(interval_found), x(interval_found+1));
fprintf('y(%.2f) = %.4f\n', xp, yp);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Expected Output (clean form):
% 
% Given Data Points:
% x : 1.0 2.0 3.0 4.0 
% y : 1.0 4.0 9.0 16.0 
% 
% Cubic Spline Coefficients (d, c, b, a for each interval):
%     0.0000    1.0000    2.0000    1.0000
%     0.0000    1.0000    4.0000    4.0000
%    -0.0000    1.0000    6.0000    9.0000
% 
% Symbolic Cubic Polynomials in Standard Form for each interval:
% 
% Interval [1.0, 2.0]:
% 0.00000000000000088817841970012523233890533447266*x_sym^3 + 0.9999999999999973354647408996243*x_sym^2 + 0.000000000000002664535259100375697016716003418*x_sym - 0.00000000000000088817841970012523233890533447266
%  
% Interval [2.0, 3.0]:
% 0.00000000000000088817841970012523233890533447266*x_sym^3 + 0.99999999999999467092948179924861*x_sym^2 + 0.000000000000010658141036401502788066864013672*x_sym - 0.0000000000000071054273576010018587112426757812
%  
% Interval [3.0, 4.0]:
% - 0.000000000000002664535259100375697016716003418*x_sym^3 + 1.0000000000000239808173319033813*x_sym^2 - 0.000000000000071942451995710143819451332092285*x_sym + 0.000000000000071942451995710143819451332092285
%  
% 
% Interpolated value at x = 2.50 lies in interval [2.0, 3.0]:
% y(2.50) = 6.2500
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
