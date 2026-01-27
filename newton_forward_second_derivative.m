%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Numerical Differentiation – Second Derivative
% Newton's Forward Difference Method (Correct & Authentic)
%
% ------------------------------------------------------------------------
% PROBLEM STATEMENT:
% To compute the second derivative of a function at the beginning
% of an equally spaced tabular data set using Newton's Forward
% Difference Method.
%
% ------------------------------------------------------------------------
% NOTES:
% 1. This method is applicable when x-values are equally spaced.
% 2. The second derivative is calculated at the first point x0.
% 3. Higher-order forward difference terms are included only if
%    corresponding data is available.
% 4. The formula must be truncated based on the number of data points.
%
% ------------------------------------------------------------------------
% THEORY:
% Newton's Forward Difference Method expresses a function in terms
% of forward differences. Differentiating this expression twice
% and evaluating at x = x0 gives the second derivative formula.
%
% ------------------------------------------------------------------------
% FORMULA:
%
%   f''(x0) = (1 / h^2) [ Δ²y0 − Δ³y0 + (11/12)Δ⁴y0 − ... ]
%
% Since only finite data points are available, the formula is
% truncated to:
%
%   f''(x0) = (1 / h^2) [ Δ²y0 − Δ³y0 ]
%
% ------------------------------------------------------------------------
% ALGORITHM:
% 1. Read equally spaced x and corresponding y values
% 2. Compute step size h
% 3. Construct the forward difference table
% 4. Apply Newton's forward second derivative formula
% 5. Display the difference table and result
% 6. Stop
%
% ------------------------------------------------------------------------
% GIVEN DATA:
%   x : 1   2   3   4
%   y : 1   4   9  16
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc;
clear;

%% ---------------- STEP 1: Given Data ----------------------------
x = [1 2 3 4];        % Independent variable values
y = [1 4 9 16];       % Function values

h = x(2) - x(1);      % Step size (uniform spacing)
n = length(y);        % Number of data points

fprintf('Given Data Points:\n');
fprintf('x : ');
fprintf('%.1f ', x);
fprintf('\n');
fprintf('y : ');
fprintf('%.1f ', y);
fprintf('\n\n');

%% ---------------- STEP 2: Forward Difference Table ---------------
% Initialize forward difference table
D = zeros(n,n);
D(:,1) = y';

% Construct forward differences
for j = 2:n
    for i = 1:n-j+1
        D(i,j) = D(i+1,j-1) - D(i,j-1);
    end
end

%% ---------------- STEP 3: Display Difference Table ---------------
fprintf('Newton Forward Difference Table:\n');
fprintf('-------------------------------------------------\n');
fprintf('x\t y\t Δy\t Δ²y\t Δ³y\n');
fprintf('-------------------------------------------------\n');

for i = 1:n
    fprintf('%.1f\t', x(i));
    for j = 1:n-i+1
        fprintf('%.1f\t', D(i,j));
    end
    fprintf('\n');
end
fprintf('-------------------------------------------------\n\n');

%% ---------------- STEP 4: Newton Forward Second Derivative --------
% Using truncated Newton forward second derivative formula
% f''(x0) = (1 / h^2) [ Δ²y0 − Δ³y0 ]

d2f = (1/h^2) * ( D(1,3) - D(1,4) );

%% ---------------- STEP 5: Display Result -------------------------
fprintf('Second derivative at x = %.1f using Newton Forward Method:\n', x(1));
fprintf('f''''(%.1f) = %.4f\n\n', x(1), d2f);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Expected Output (approx.)
% 
% Given Data Points:
% x : 1.0 2.0 3.0 4.0 
% y : 1.0 4.0 9.0 16.0 
% 
% Newton Forward Difference Table:
% -------------------------------------------------
% x	    y	    Δy	    Δ²y	    Δ³y
% -------------------------------------------------
% 1.0	1.0	    3.0	    2.0	    0.0	
% 2.0	4.0	    5.0	    2.0	
% 3.0	9.0	    7.0	
% 4.0	16.0	
% -------------------------------------------------
% 
% Second derivative at x = 1.0 using Newton Forward Method:
% f''(1.0) = 2.0000
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%