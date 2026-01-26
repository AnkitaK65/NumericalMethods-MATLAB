%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Piecewise Linear Interpolation with Symbolic Interval Polynomials - MATLAB
%
% NOTES:
% Piecewise Linear Interpolation estimates the value of a function
% by connecting consecutive data points with straight lines.
% Each interval [xi, xi+1] has its own linear polynomial of the form:
%       y = m_i * x + c_i
% 
%
% FORMULA (for interval [xi, xi+1]):
%   m_i = (y(i+1) - y(i)) / (x(i+1) - x(i))
%   c_i = y(i) - m_i*x(i)
%   y = m_i*x + c_i
%
% ALGORITHM:
% 1. Start
% 2. Read x and y values
% 3. Read the value to be estimated, xp
% 4. For each interval [xi, xi+1]:
%       a) Compute slope m_i = (y(i+1) - y(i))/(xi+1 - xi)
%       b) Compute intercept c_i = yi - m_i*xi
%       c) Display polynomial y = m_i*x + c_i symbolically
% 5. Identify interval containing xp and evaluate polynomial
% 6. Display the interpolated value
% 7. Stop
%
% GIVEN DATA:
%   x : 1   2   3
%   y : 2   5   6
%
% FIND VALUE AT:
%   x = 2.5
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc;
clear;
syms x_sym;  % Symbolic variable for interval polynomials

% ---------------- STEP 1: Given Data ----------------
x = [1 2 3];   % x-values
y = [2 5 6];   % y-values
xp = 2.5;      % value to estimate
n = length(x);

yp = NaN;      % initialize interpolated value

fprintf('Given Data Points:\n');
fprintf('x : ');
fprintf('%.1f ', x);
fprintf('\n');
fprintf('y : ');
fprintf('%.1f ', y);
fprintf('\n\n');

% ---------------- STEP 2: Compute Interval Polynomials ----------------
fprintf('Piecewise Linear Polynomials for each interval (symbolic):\n');

for i = 1:n-1
    % Compute slope and intercept symbolically
    m = (y(i+1) - y(i)) / (x(i+1) - x(i));   % slope
    c = y(i) - m * x(i);                      % intercept
    poly_expr = m*x_sym + c;                  % symbolic polynomial
    
    % Display polynomial
    fprintf('Interval [%.1f, %.1f]: ', x(i), x(i+1));
    disp(simplify(poly_expr));
    
    % If xp lies in this interval, compute interpolated value
    if xp >= x(i) && xp <= x(i+1)
        yp = subs(poly_expr, x_sym, xp);
        interval_found = i;  % store interval index
    end
end

% ---------------- STEP 3: Display Result ----------------
fprintf('\nInterpolated value at x = %.2f lies in interval [%.1f, %.1f]:\n', ...
        xp, x(interval_found), x(interval_found+1));
fprintf('y(%.2f) = %.4f\n', xp, double(yp));

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Expected Output:
% 
% Given Data Points:
% x : 1.0 2.0 3.0 
% y : 2.0 5.0 6.0 
% 
% Piecewise Linear Polynomials for each interval (symbolic):
% Interval [1.0, 2.0]: 3*x_sym - 1
%  
% Interval [2.0, 3.0]: x_sym + 3
% 
% 
% Interpolated value at x = 2.50 lies in interval [2.0, 3.0]:
% y(2.50) = 5.5000
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
