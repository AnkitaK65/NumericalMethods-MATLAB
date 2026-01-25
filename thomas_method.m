%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Thomas Algorithm (Tridiagonal System) - MATLAB Program
%
% NOTES:
% Thomas Algorithm is a simplified form of Gaussian elimination for
% tridiagonal systems. It solves AX = D efficiently by forward elimination
% followed by back substitution.
%
% FORMULA:
%   Forward Elimination:     n−1 iterations
%       m = a(i)/b(i-1)
%       b(i) = b(i) - m*c(i-1)
%       d(i) = d(i) - m*d(i-1)
%   Back Substitution:
%       x(n) = d(n)/b(n)
%       x(i) = (d(i) - c(i)*x(i+1)) / b(i)
%
% ALGORITHM:
% 1. Start
% 2. Read sub-diagonal a, main diagonal b, super-diagonal c, RHS d
% 3. Set number of equations n
% 4. Display initial equations and coefficients
% 5. Perform forward elimination:
%       a) Compute multiplier m
%       b) Update b(i) and d(i)
%       c) Display updated coefficients after each step
% 6. Perform back substitution:
%       a) Compute x(n)
%       b) Compute x(i) for i = n-1 down to 1
%       c) Display solution after each step
% 7. Display final solution vector x
% 8. Stop
%
% GIVEN SYSTEM (Tridiagonal):
%   4x1 + 1x2       =  7
%   1x1 + 4x2 + 1x3 =  8
%       1x2 + 4x3   =  7
%
% Coefficients:
%   a = [0 1 1] (sub-diagonal)
%   b = [4 4 4] (main diagonal)
%   c = [1 1 0] (super-diagonal)
%   d = [7; 8; 7] (RHS)
%
% Main diagonal (b):
% Take the coefficient of xi from equation i
% 4x1, 4x2, 4x3
% b = [4 4 4]

% Sub-diagonal (a):
% Take the coefficient below the main diagonal (x(i-1) in equation i)
% Eq1: none -> 0
% Eq2: coefficient of x1 -> 1
% Eq3: coefficient of x2 -> 1
% a = [0 1 1]

% Super-diagonal (c):
% Take the coefficient above the main diagonal (x(i+1) in equation i)
% Eq1: coefficient of x2 -> 1
% Eq2: coefficient of x3 -> 1
% Eq3: none -> 0
% c = [1 1 0]

% RHS vector (d):
% Take constants from right-hand side of equations
% d = [7 8 7]
%
% OUTPUT:
% Step-by-step updated coefficients and final solution vector
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc;
clear;

% ---------------- STEP 1: Display Initial Equations ----------------
fprintf('Initial Tridiagonal System:\n');
fprintf('Equation 1: 4*x1 + 1*x2           = 7\n');
fprintf('Equation 2: 1*x1 + 4*x2 + 1*x3   = 8\n');
fprintf('Equation 3:       1*x2 + 4*x3    = 7\n\n');

% ---------------- STEP 2: Define Coefficients ----------------
a = [0 1 1];      % Sub-diagonal
b = [4 4 4];      % Main diagonal
c = [1 1 0];      % Super-diagonal
d = [7; 8; 7];    % RHS vector
n = length(d);

% Display initial coefficients
disp('Initial Coefficients [a b c d]:');
disp([a' b' c' d]);

% ---------------- STEP 3: Forward Elimination ----------------
for i = 2:n
    m = a(i)/b(i-1);
    b(i) = b(i) - m*c(i-1);
    d(i) = d(i) - m*d(i-1);

    fprintf('\nAfter Forward Elimination Step %d:\n', i-1);
    disp([a' b' c' d]);
end

% ---------------- STEP 4: Back Substitution ----------------
x = zeros(n,1);
x(n) = d(n)/b(n);
fprintf('\nBack Substitution Step %d:\n', n);
disp(x);

for i = n-1:-1:1
    x(i) = (d(i) - c(i)*x(i+1))/b(i);
    fprintf('Back Substitution Step %d:\n', i);
    disp(x);
end

% ---------------- STEP 5: Display Final Solution ----------------
disp('Final Solution x =');
disp(x);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Expected Output (approx.)
%
% Initial Tridiagonal System:
% Equation 1: 4*x1 + 1*x2           = 7
% Equation 2: 1*x1 + 4*x2 + 1*x3   = 8
% Equation 3:       1*x2 + 4*x3    = 7
% 
% Initial Coefficients [a b c d]:
%      0     4     1     7
%      1     4     1     8
%      1     4     0     7
% 
% 
% After Forward Elimination Step 1:
%          0    4.0000    1.0000    7.0000
%     1.0000    3.7500    1.0000    6.2500
%     1.0000    4.0000         0    7.0000
% 
% 
% After Forward Elimination Step 2:
%          0    4.0000    1.0000    7.0000
%     1.0000    3.7500    1.0000    6.2500
%     1.0000    3.7333         0    5.3333
% 
% 
% Back Substitution Step 3:
%          0
%          0
%     1.4286
% 
% Back Substitution Step 2:
%          0
%     1.2857
%     1.4286
% 
% Back Substitution Step 1:
%     1.4286
%     1.2857
%     1.4286
% 
% Final Solution x =
%     1.4286
%     1.2857
%     1.4286
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
