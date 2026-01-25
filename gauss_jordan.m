%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Gauss-Jordan Method - MATLAB Program
%
% NOTES:
% Gauss-Jordan method is an extension of Gauss Elimination. It transforms
% the augmented matrix [A | B] directly into reduced row echelon form
% (identity matrix), from which the solution is obtained.
%
% FORMULA:
%   AX = B
%
% ALGORITHM:
% 1. Start
% 2. Read matrix A and vector B
% 3. Form augmented matrix [A | B]
% 4. For each pivot row:
%    a) Make the pivot element equal to 1 (row normalization)
%    b) Make all other elements in pivot column zero
%    c) Display augmented matrix after each step
% 5. Final matrix becomes [I | X]
% 6. Read solution vector X
% 7. Stop
%
% GIVEN SYSTEM:
%   2x +  y -  z =  8
%  -3x -  y + 2z = -11
%  -2x +  y + 2z = -3
%
% OUTPUT:
% Augmented matrix after each major step
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc;
clear;

% ---------------- STEP 1: Define Coefficient Matrix A ----------------
A = [ 2   1  -1;
     -3  -1   2;
     -2   1   2];

% ---------------- STEP 2: Define Constant Vector B ----------------
B = [ 8;
     -11;
      -3];

% ---------------- STEP 3: Number of Equations ----------------
n = length(B);

% ---------------- STEP 4: Form Augmented Matrix ----------------
Aug = [A B];

fprintf('Initial Augmented Matrix [A | B]:\n');
disp(Aug);

% ---------------- STEP 5: Gauss-Jordan Elimination ----------------
for i = 1:n
    
    fprintf('\n------------------------------------------------------------\n');
    fprintf('Step %d: Make Pivot Element 1 (Row %d)\n', i, i);
    
    % ---- Normalize Pivot Row ----
    Aug(i,:) = Aug(i,:) / Aug(i,i);
    
    fprintf('After Normalizing Row %d:\n', i);
    disp(Aug);
    
    % ---- Eliminate Other Elements in Pivot Column ----
    for j = 1:n
        if j ~= i
            Aug(j,:) = Aug(j,:) - Aug(j,i)*Aug(i,:);
        end
    end
    
    fprintf('After Eliminating Other Elements in Column %d:\n', i);
    disp(Aug);
end

% ---------------- STEP 6: Extract Solution ----------------
X = Aug(:,end);

% ---------------- STEP 7: Display Final Answer ----------------
fprintf('\nFinal Solution:\n');
fprintf('x = %.4f\n', X(1));
fprintf('y = %.4f\n', X(2));
fprintf('z = %.4f\n', X(3));

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Expected Output (approx.)
%
% Initial Augmented Matrix [A | B]:
%     2     1    -1     8
%    -3    -1     2   -11
%    -2     1     2    -3
%
%
% ------------------------------------------------------------
% Step 1: Make Pivot Element 1 (Row 1)
% After Normalizing Row 1:
%     1.0000    0.5000   -0.5000    4.0000
%    -3.0000   -1.0000    2.0000  -11.0000
%    -2.0000    1.0000    2.0000   -3.0000
%
% After Eliminating Other Elements in Column 1:
%     1.0000    0.5000   -0.5000    4.0000
%          0    0.5000    0.5000    1.0000
%          0    2.0000    1.0000    5.0000
% 
% 
% ------------------------------------------------------------
% Step 2: Make Pivot Element 1 (Row 2)
% After Normalizing Row 2:
%     1.0000    0.5000   -0.5000    4.0000
%          0    1.0000    1.0000    2.0000
%          0    2.0000    1.0000    5.0000
% 
% After Eliminating Other Elements in Column 2:
%      1     0    -1     3
%      0     1     1     2
%      0     0    -1     1
% 
% 
% ------------------------------------------------------------
% Step 3: Make Pivot Element 1 (Row 3)
% After Normalizing Row 3:
%      1     0    -1     3
%      0     1     1     2
%      0     0     1    -1
% 
% After Eliminating Other Elements in Column 3:
%      1     0     0     2
%      0     1     0     3
%      0     0     1    -1
% 
% 
% Final Solution:
% x = 2.0000
% y = 3.0000
% z = -1.0000
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
