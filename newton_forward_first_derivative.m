%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Numerical Differentiation - First Derivative
% Newton's Forward Difference Method
%
% ------------------------------------------------------------------------
% PROBLEM:
% Compute the first derivative of a function at the beginning of a
% uniformly spaced data table using Newton's Forward Difference Method.
%
% ------------------------------------------------------------------------
% THEORY:
% Newton's Forward Difference Method is used for numerical differentiation
% when:
%   - Function values are given in tabular form
%   - Data points are equally spaced
%   - Derivative is required near the beginning of the table
%
% ------------------------------------------------------------------------
% FORMULA:
% For first derivative at x = x0,
%
%   f'(x0) = (1/h) [ Δy0
%                   − (1/2)Δ²y0
%                   + (1/3)Δ³y0
%                   − (1/4)Δ⁴y0 + ... ]
%
% where,
%   h  = interval between x values
%   Δ  = forward difference operator
%
% ------------------------------------------------------------------------
% ALGORITHM:
% 1. Read equally spaced x and y values
% 2. Construct Newton's forward difference table
% 3. Apply Newton's forward derivative formula
% 4. Compute numerical derivative
% 5. Display difference table and result
% 6. Stop
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc;
clear;

%% ---------------- Step 1: Given Data ---------------------------
x = [1 2 3 4];
y = [1 4 9 16];

h = x(2) - x(1);     % Step size
n = length(y);

fprintf('Given Data Points:\n');
fprintf('x : %.1f %.1f %.1f %.1f\n', x);
fprintf('y : %.1f %.1f %.1f %.1f\n\n', y);

%% ---------------- Step 2: Forward Difference Table --------------
D = zeros(n,n);
D(:,1) = y';

for j = 2:n
    for i = 1:n-j+1
        D(i,j) = D(i+1,j-1) - D(i,j-1);
    end
end

%% ---------------- Step 3: Display Difference Table --------------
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

%% ---------------- Step 4: Newton Forward Derivative -------------
% f'(x0) = (1/h)[ Δy0 − (1/2)Δ²y0 + (1/3)Δ³y0 ]

df = (1/h) * ( ...
       D(1,2) ...
     - (1/2)*D(1,3) ...
     + (1/3)*D(1,4) );

%% ---------------- Step 5: Display Result ------------------------
fprintf('First derivative at x = %.1f using Newton Forward Method:\n', x(1));
fprintf('f''(%.1f) = %.4f\n\n', x(1), df);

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
% First derivative at x = 1.0 using Newton Forward Method:
% f'(1.0) = 2.0000
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
