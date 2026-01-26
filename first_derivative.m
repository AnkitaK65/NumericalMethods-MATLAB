%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Numerical Differentiation - First Derivative
% Forward, Backward and Central Difference Methods
%
% ------------------------------------------------------------------------
% PROBLEM:
% Compute the first derivative of a given function at a specified point
% using Forward, Backward and Central Difference methods.
% Compare numerical results with exact (analytical) derivative.
%
% ------------------------------------------------------------------------
% THEORY:
% Numerical differentiation is used when analytical differentiation
% is difficult or when function values are available only at discrete points.
%
% ------------------------------------------------------------------------
% FORMULAS:
%
% Forward Difference:
%   f'(x) ≈ [ f(x + h) − f(x) ] / h
%
% Backward Difference:
%   f'(x) ≈ [ f(x) − f(x − h) ] / h
%
% Central Difference:
%   f'(x) ≈ [ f(x + h) − f(x − h) ] / (2h)
%
% ------------------------------------------------------------------------
% ALGORITHM:
% 1. Start
% 2. Define function f(x)
% 3. Compute analytical derivative
% 4. Choose different step sizes h
% 5. Apply Forward, Backward and Central formulas
% 6. Compute absolute errors
% 7. Display results in tabular form
% 8. Stop
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc;
clear;

%% ---------------- Step 1: Define Function --------------------
f = @(x) x.^2;      % Given function
x = 1;              % Point at which derivative is required

%% ---------------- Step 2: Analytical Derivative ----------------
% f(x) = x^2
% f'(x) = 2x
exact = 2*x;

fprintf('Numerical Differentiation of f(x) = x^2 at x = %.2f\n', x);
fprintf('Analytical Derivative f''(x) = 2x\n');
fprintf('Exact Value = %.6f\n\n', exact);

%% ---------------- Step 3: Step Sizes --------------------------
h_values = [0.1 0.05 0.01];

%% ---------------- Step 4: Iteration Table ---------------------
fprintf('--------------------------------------------------------------------------\n');
fprintf('   h\t\tForward\t\tError\t\tBackward\tError\t\tCentral\t\tError\n');
fprintf('--------------------------------------------------------------------------\n');

for i = 1:length(h_values)

    h = h_values(i);

    % Numerical derivatives
    df_forward  = (f(x + h) - f(x)) / h;
    df_backward = (f(x) - f(x - h)) / h;
    df_central  = (f(x + h) - f(x - h)) / (2*h);

    % Absolute errors
    err_f = abs(exact - df_forward);
    err_b = abs(exact - df_backward);
    err_c = abs(exact - df_central);

    fprintf('%0.4f\t%0.6f\t%0.6f\t%0.6f\t%0.6f\t%0.6f\t%0.6f\n', ...
            h, df_forward, err_f, df_backward, err_b, df_central, err_c);
end

fprintf('--------------------------------------------------------------------------\n');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% OBSERVATIONS:
% 1. Forward and Backward Difference methods converge slowly.
% 2. Central Difference Method gives higher accuracy for the same step size.
% 3. Error decreases as step size h decreases.
%
% CONCLUSION:
% Central Difference Method is the most accurate among the three.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Expected Output (approx.)
%
% Numerical Differentiation of f(x) = x^2 at x = 1.00
% Analytical Derivative f'(x) = 2x
% Exact Value = 2.000000
% 
% ------------------------------------------------------------------------------
%    h		Forward		Error		Backward	Error		Central		Error
% ------------------------------------------------------------------------------
% 0.1000	2.100000	0.100000	1.900000	0.100000	2.000000	0.000000
% 0.0500	2.050000	0.050000	1.950000	0.050000	2.000000	0.000000
% 0.0100	2.010000	0.010000	1.990000	0.010000	2.000000	0.000000
% ------------------------------------------------------------------------------
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%