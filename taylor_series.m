%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Taylor Series Method - MATLAB Program
%
% ------------------------------------------------------------------------
% PROBLEM:
% Approximate the value of the function f(x) = e^x at x = 0.1
% using Taylor Series expansion about x = 0.
%
% ------------------------------------------------------------------------
% GIVEN:
%   f(x) = e^x
%   Expansion point (a) = 0
%   Point of evaluation (x) = 0.1
%   Number of terms (n) = 5
%
% ------------------------------------------------------------------------
% THEORY:
% Taylor Series is used to approximate the value of a function
% near a given point using derivatives of the function.
%
% ------------------------------------------------------------------------
% TAYLOR SERIES FORMULA:
%
% f(x) = f(a)
%        + (x − a) f'(a)
%        + (x − a)^2 / 2!  f''(a)
%        + (x − a)^3 / 3!  f'''(a)
%        + ...
%
% For f(x) = e^x:
%   All derivatives of e^x are e^x
%   Hence, f^(n)(0) = e^0 = 1
%
% ------------------------------------------------------------------------
% ALGORITHM:
% 1. Start
% 2. Define the function f(x)
% 3. Input expansion point a, value x, and number of terms n
% 4. Initialize sum = 0
% 5. Compute Taylor series terms up to n terms
% 6. Display approximate and exact values
% 7. Stop
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc;
clear;

%% ---------------- Step 1: Define Function ----------------------
f = @(x) exp(x);     % Given function f(x) = e^x

%% ---------------- Step 2: Given Data ---------------------------
a = 0;               % Expansion point
x = 0.1;             % Point where value is required
n = 5;               % Number of Taylor series terms

%% ---------------- Step 3: Taylor Series Computation ------------
sum = 0;

for i = 0:n-1
    sum = sum + ((x - a)^i / factorial(i)) * f(a);
end

%% ---------------- Step 4: Display Results ----------------------
fprintf('Approximate value using Taylor Series = %.6f\n', sum);
fprintf('Exact value using exp(x)              = %.6f\n', exp(x));

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Expected Output (approx.)
%
% Approximate value using Taylor Series = 1.105171
% Exact value using exp(x)              = 1.105171
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
