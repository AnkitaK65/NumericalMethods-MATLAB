%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Newton's Divided Difference Interpolation - MATLAB Program
%
% NOTES:
% Newton's Divided Difference Method is used to find an interpolating
% polynomial when x values are not equally spaced.
%
% FORMULA:
%   P(x) = f[x0]
%        + f[x0,x1](x - x0)
%        + f[x0,x1,x2](x - x0)(x - x1)
%        + f[x0,x1,x2,x3](x - x0)(x - x1)(x - x2)
%
% ALGORITHM:
% 1. Start
% 2. Read given data points (xi, yi)
% 3. Construct divided difference table
% 4. Form Newton interpolation polynomial
% 5. Evaluate polynomial at required value
% 6. Display table, polynomial, and result
% 7. Stop
%
% GIVEN DATA POINTS:
%   (1,1), (2,4), (3,9), (4,16)
%
% FIND VALUE AT:
%   X = 2.5
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc;
clear;

% ---------------- STEP 1: Given Data Points ----------------
x = [1 2 3 4];
y = [1 4 9 16];
n = length(x);

fprintf('Given Data Points:\n');
fprintf('(1,1), (2,4), (3,9), (4,16)\n\n');

% ---------------- STEP 2: Construct Divided Difference Table ----------------
D = zeros(n,n);
D(:,1) = y';

for j = 2:n
    for i = 1:n-j+1
        D(i,j) = (D(i+1,j-1) - D(i,j-1)) / (x(i+j-1) - x(i));
    end
end

% ---------------- STEP 3: Display Divided Difference Table ----------------
fprintf('Newton Divided Difference Table:\n');
fprintf('-----------------------------------------------------------------\n');
fprintf('x\t f[x]\t f[xi,xi+1]\t f[xi,xi+1,xi+2]\t f[xi,xi+1,xi+2,xi+3]\n');
fprintf('-----------------------------------------------------------------\n');

for i = 1:n
    fprintf('%.1f\t', x(i));
    for j = 1:n-i+1
        fprintf('%.4f\t\t', D(i,j));
    end
    fprintf('\n');
end
fprintf('-----------------------------------------------------------------\n\n');

% ---------------- STEP 4: Construct Newton Polynomial ----------------
syms X;
P = D(1,1);
term = 1;

for i = 2:n
    term = term * (X - x(i-1));
    P = P + D(1,i) * term;
end

P = expand(P);

% ---------------- STEP 5: Display Polynomial ----------------
disp('Interpolating Polynomial P(x):');
disp(P);

% ---------------- STEP 6: Calculate Value at Given X ----------------
X_val = 2.5;
Y_val = subs(P, X, X_val);

fprintf('\nValue of polynomial at X = %.2f:\n', X_val);
fprintf('P(%.2f) = %.4f\n', X_val, double(Y_val));

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Expected Output:
% 
% Given Data Points:
% (1,1), (2,4), (3,9), (4,16)
% 
% Newton Divided Difference Table:
% ----------------------------------------------------------------------
% x	    f[x]	    f[xi,xi+1]	 f[xi,xi+1,xi+2]	f[xi,xi+1,xi+2,xi+3]
% ----------------------------------------------------------------------
% 1.0	1.0000		3.0000		 1.0000		        0.0000		
% 2.0	4.0000		5.0000		 1.0000		
% 3.0	9.0000		7.0000		
% 4.0	16.0000		
% ----------------------------------------------------------------------
% 
% Interpolating Polynomial P(x):
% X^2
%  
% 
% Value of polynomial at X = 2.50:
% P(2.50) = 6.2500
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
