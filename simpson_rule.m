%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Numerical Integration - Simpson's 1/3 Rule
%
% ------------------------------------------------------------------------
% PROBLEM:
% Evaluate the definite integral of a given function using
% Simpson's 1/3 Rule.
%
% Given:
%   f(x) = x^2
%   Interval [a, b] = [0, 1]
%   Number of subintervals n = 4 (must be even)
%
% ------------------------------------------------------------------------
% THEORY:
% Simpson's 1/3 Rule is a numerical integration technique that
% approximates the integrand by a second-degree polynomial (parabola)
% over each pair of subintervals.
%
% It gives higher accuracy than the Trapezoidal Rule for smooth functions.
%
% ------------------------------------------------------------------------
% FORMULA:
%
% Step size:
%           h = (b − a) / n
%
% Simpson's 1/3 Rule:
%           b
%   ∫ f(x) dx ≈ (h/3)[ f(a) + f(b)
%           a
%                      + 4{ f(a+h) + f(a+3h) + ... }
%                      + 2{ f(a+2h) + f(a+4h) + ... } ]
%
% NOTE:
% Number of subintervals n must be EVEN.
%
% ------------------------------------------------------------------------
% ALGORITHM:
% 1. Start
% 2. Define the function f(x)
% 3. Read limits a, b and even number of subintervals n
% 4. Compute step size h
% 5. Apply Simpson's 1/3 Rule formula
% 6. Display the numerical result
% 7. Stop
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc;
clear;

%% ---------------- Step 1: Define Function ---------------------
f = @(x) x.^2;        % Given function

%% ---------------- Step 2: Input Data --------------------------
a = 0;                % Lower limit
b = 1;                % Upper limit
n = 4;                % Number of subintervals (even)

%% ---------------- Step 3: Step Size ---------------------------
h = (b - a) / n;

%% ---------------- Step 4: Simpson's 1/3 Rule ------------------
sum = f(a) + f(b);    % First and last terms

for i = 1:n-1
    x = a + i*h;
    if mod(i,2) == 0
        sum = sum + 2 * f(x);   % Even indexed terms
    else
        sum = sum + 4 * f(x);   % Odd indexed terms
    end
end

I = (h/3) * sum;

%% ---------------- Step 5: Display Result ----------------------
fprintf('Numerical Integration using Simpson''s 1/3 Rule:\n');
fprintf('Integral value = %.6f\n', I);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Expected Output (approx.)
%
% Numerical Integration using Simpson's 1/3 Rule:
% Integral value = 0.333333
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
