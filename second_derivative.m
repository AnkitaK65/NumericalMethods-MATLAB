%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Numerical Differentiation – Second Derivative
% Forward, Backward and Central Difference Methods
%
% ------------------------------------------------------------------------
% PROBLEM STATEMENT:
% To compute the second derivative of a given function at a specified
% point using Forward Difference, Backward Difference, and
% Central Difference numerical methods.
%
% ------------------------------------------------------------------------
% NOTES:
% 1. Numerical differentiation is used when analytical differentiation
%    is difficult or when function values are known only at discrete points.
% 2. Accuracy of numerical derivatives depends on step size h.
% 3. Central Difference Method generally provides better accuracy
%    than Forward and Backward methods.
%
% ------------------------------------------------------------------------
% THEORY:
% The second derivative of a function represents its curvature.
% Numerical approximations are obtained by finite difference formulas
% derived using Taylor series expansion.
%
% ------------------------------------------------------------------------
% FORMULAS:
%
% Forward Difference:
%   f''(x) ≈ [ f(x + 2h) − 2f(x + h) + f(x) ] / h²
%
% Backward Difference:
%   f''(x) ≈ [ f(x) − 2f(x − h) + f(x − 2h) ] / h²
%
% Central Difference:
%   f''(x) ≈ [ f(x + h) − 2f(x) + f(x − h) ] / h²
%
% ------------------------------------------------------------------------
% ALGORITHM:
% 1. Start
% 2. Define the function f(x)
% 3. Read the point x and step size h
% 4. Apply forward difference formula
% 5. Apply backward difference formula
% 6. Apply central difference formula
% 7. Display numerical results
% 8. Stop
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc;
clear;

%% ---------------- STEP 1: Define Function -----------------------
f = @(x) x.^2;              % Given function f(x) = x^2

%% ---------------- STEP 2: Input Values --------------------------
x = 1;                      % Point of differentiation
h = 0.01;                   % Step size

% Exact second derivative for comparison
exact_value = 2;

%% ---------------- STEP 3: Numerical Differentiation -------------

% Forward Difference Method
d2f_forward = ( f(x + 2*h) - 2*f(x + h) + f(x) ) / (h^2);

% Backward Difference Method
d2f_backward = ( f(x) - 2*f(x - h) + f(x - 2*h) ) / (h^2);

% Central Difference Method
d2f_central = ( f(x + h) - 2*f(x) + f(x - h) ) / (h^2);

%% ---------------- STEP 4: Display Results ------------------------
fprintf('Second Derivative of f(x) = x^2 at x = %.2f\n\n', x);

fprintf('Exact Value              = %.6f\n', exact_value);
fprintf('Forward Difference       = %.6f\n', d2f_forward);
fprintf('Backward Difference      = %.6f\n', d2f_backward);
fprintf('Central Difference       = %.6f\n', d2f_central);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Expected Output
%
% Second Derivative of f(x) = x^2 at x = 1.00
%
% Exact Value              = 2.000000
% Forward Difference       = 2.000000
% Backward Difference      = 2.000000
% Central Difference       = 2.000000
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
