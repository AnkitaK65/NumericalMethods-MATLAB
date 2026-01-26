%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Lagrange Interpolation - MATLAB Program
%
% NOTES:
% Lagrange Interpolation is used to find a polynomial that passes
% exactly through the given data points.
%
% FORMULA:
%           n
%   P(x) = Σ yi * Li(x)
%          i=1
%
%   where,
%            n
%   Li(x) = Π (x - xj)/(xi - xj),  j ≠ i
%           j=1
%
% ALGORITHM:
% 1. Start
% 2. Read given data points (xi, yi)
% 3. Set number of data points n
% 4. Initialize polynomial P(x) = 0
% 5. Construct Lagrange basis polynomials Li(x)
% 6. Form interpolating polynomial P(x)
% 7. Evaluate P(x) at given value
% 8. Display result
% 9. Stop
%
% GIVEN DATA POINTS:
%   (1,1), (2,4), (3,9)
%
% FIND VALUE AT:
%   X = 2.5
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc;
clear;

% ---------------- STEP 1: Given Data Points ----------------
x = [1 2 3];
y = [1 4 9];
n = length(x);

fprintf('Given Data Points:\n');
fprintf('(1,1), (2,4), (3,9)\n\n');

% ---------------- STEP 2: Define Symbolic Variable ----------------
syms X;
P = 0;   % Initialize polynomial

% ---------------- STEP 3: Construct Interpolating Polynomial ----------------
for i = 1:n
    L = 1;   % Lagrange basis polynomial

    for j = 1:n
        if i ~= j
            L = L * (X - x(j)) / (x(i) - x(j));
        end
    end

    P = P + L * y(i);

    fprintf('Lagrange Basis Polynomial L%d(x):\n', i);
    disp(expand(L));
end

% ---------------- STEP 4: Final Polynomial ----------------
P = expand(P);
disp('Interpolating Polynomial P(x):');
disp(P);

% ---------------- STEP 5: Calculate Value at Given X ----------------
X_val = 2.5;   % Value at which polynomial is evaluated
Y_val = subs(P, X, X_val);

fprintf('\nValue of polynomial at X = %.2f is:\n', X_val);
fprintf('P(%.2f) = %.4f\n', X_val, double(Y_val));

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Expected Output:
% 
% Given Data Points:
% (1,1), (2,4), (3,9)
% 
% Lagrange Basis Polynomial L1(x):
% X^2/2 - (5*X)/2 + 3
%  
% Lagrange Basis Polynomial L2(x):
% - X^2 + 4*X - 3
%  
% Lagrange Basis Polynomial L3(x):
X^2/2 - (3*X)/2 + 1
%  
% Interpolating Polynomial P(x):
% X^2
%  
% 
% Value of polynomial at X = 2.50 is:
% P(2.50) = 6.2500
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
