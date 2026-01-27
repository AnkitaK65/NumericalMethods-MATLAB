%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Numerical Integration - Trapezoidal Rule
%
% ------------------------------------------------------------------------
% PROBLEM:
% Evaluate the definite integral of a given function using
% the Trapezoidal Rule.
%
% Given:
%   f(x) = x^2
%   Interval [a, b] = [0, 1]
%   Number of subintervals n = 4
%
% ------------------------------------------------------------------------
% THEORY:
% The Trapezoidal Rule is a numerical integration technique in which
% the area under a curve is approximated by dividing the interval
% into trapezoids instead of rectangles.
%
% This method gives better accuracy than the rectangular rule,
% especially for smooth functions.
%
% ------------------------------------------------------------------------
% FORMULA:
%
% Step size:
%           h = (b − a) / n
%
% Trapezoidal Rule:
%           b
%   ∫ f(x) dx ≈ (h/2)[ f(a) + f(b)
%           a
%                      + 2{ f(a+h) + f(a+2h) + ... + f(b−h) } ]
%
% ------------------------------------------------------------------------
% ALGORITHM:
% 1. Start
% 2. Define the function f(x)
% 3. Read limits a, b and number of subintervals n
% 4. Compute step size h
% 5. Apply trapezoidal rule formula
% 6. Display the numerical result
% 7. Stop
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc;
clear;

%% ---------------- Step 1: Define Function ---------------------
f = @(x) x.^2;          % Given function

%% ---------------- Step 2: Input Data --------------------------
a = 0;                  % Lower limit
b = 1;                  % Upper limit
n = 4;                  % Number of subintervals

%% ---------------- Step 3: Step Size ---------------------------
h = (b - a) / n;

%% ---------------- Step 4: Trapezoidal Rule --------------------
sum = f(a) + f(b);      % First and last terms

for i = 1:n-1
    sum = sum + 2 * f(a + i*h);
end

I = (h/2) * sum;

%% ---------------- Step 5: Display Result ----------------------
fprintf('Numerical Integration using Trapezoidal Rule:\n');
fprintf('Integral value = %.6f\n', I);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Expected Output (approx.)
%
% Numerical Integration using Trapezoidal Rule:
% Integral value = 0.343750
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
