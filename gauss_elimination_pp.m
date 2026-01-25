%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Gauss Elimination Method with Partial Pivoting - MATLAB Program
%
% NOTES:
% Gauss Elimination is used to solve a system of linear equations AX = B.
% Partial pivoting improves numerical stability by rearranging rows so that
% the largest pivot element is used.
%
% FORMULA:
%   AX = B
%
% ALGORITHM:
% 1. Start
% 2. Read matrix A and vector B
% 3. Apply partial pivoting
% 4. Perform forward elimination
% 5. Display augmented matrix after each elimination step
% 6. Apply back substitution
% 7. Display final solution
% 8. Stop
%
% GIVEN SYSTEM:
%   2x -  y +  z =  2
%   3x + 3y + 9z = -1
%   3x + 3y + 5z =  4
%
% OUTPUT:
% Augmented matrix after each major step
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc;
clear;

% ---------------- STEP 1: Define Matrix A ----------------
A = [2 -1  1;
     3  3  9;
     3  3  5];

% ---------------- STEP 2: Define Vector B ----------------
B = [2;
    -1;
     4];

% ---------------- STEP 3: Number of Equations ----------------
n = length(B);

% Display initial augmented matrix
fprintf('Initial Augmented Matrix [A | B]:\n');
disp([A B]);

% ---------------- STEP 4: Forward Elimination with Partial Pivoting ----------------
for k = 1:n-1
    
    fprintf('\n------------------------------------------------------------\n');
    fprintf('Step %d: Pivoting and Elimination\n', k);
    
    % ---- Partial Pivoting ----
    [~, m] = max(abs(A(k:n,k)));
    m = m + k - 1;

    % Swap rows if needed
    if m ~= k
        A([k m], :) = A([m k], :);
        B([k m]) = B([m k]);
        fprintf('After Partial Pivoting:\n');
        disp([A B]);
    end

    % ---- Elimination ----
    for i = k+1:n
        factor = A(i,k)/A(k,k);
        A(i,:) = A(i,:) - factor*A(k,:);
        B(i)   = B(i) - factor*B(k);
    end

    % Display augmented matrix after elimination
    fprintf('After Elimination Step %d:\n', k);
    disp([A B]);
end

% ---------------- STEP 5: Back Substitution ----------------
X = zeros(n,1);
for i = n:-1:1
    X(i) = (B(i) - A(i,i+1:n)*X(i+1:n)) / A(i,i);
end

% ---------------- STEP 6: Display Final Answer ----------------
fprintf('\nFinal Solution:\n');
fprintf('x = %.4f\n', X(1));
fprintf('y = %.4f\n', X(2));
fprintf('z = %.4f\n', X(3));

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Expected Output (approx.)
%
% Initial Augmented Matrix [A | B]:
%     2    -1     1     2
%     3     3     9    -1
%     3     3     5     4
%
%
% ------------------------------------------------------------
% Step 1: Pivoting and Elimination
% After Partial Pivoting:
%     3     3     9    -1
%     2    -1     1     2
%     3     3     5     4
%
% After Elimination Step 1:
%    3.0000    3.0000    9.0000   -1.0000
%         0   -3.0000   -5.0000    2.6667
%         0         0   -4.0000    5.0000
%
% ------------------------------------------------------------
% Step 2: Pivoting and Elimination
% After Elimination Step 2:
%    3.0000    3.0000    9.0000   -1.0000
%         0   -3.0000   -5.0000    2.6667
%         0         0   -4.0000    5.0000

% Final Solution:
% x = 2.2222
% y = 1.1944
% z = -1.2500
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
