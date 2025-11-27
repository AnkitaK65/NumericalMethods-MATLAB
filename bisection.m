% Bisection Method - Fixed function with function-based tolerance
% ------------------- Problem Details ------------------------
% 📌 Solves the equation: f(x) = x^3 − x − 2 = 0
% 📌 Interval: [1, 2]
% 📌 Tolerance: 0.001
%
% Stopping Criterion:
% → Stop when |f(mid)| < tol for accurate root
% -------------------------------------------------------------

clc;
clear;

f = @(x) x^3 - x - 2;  % Function

a = 1;
b = 2;
tol = 0.001;
iter = 0;

mid = (a + b) / 2;

% Table Heading
fprintf('Iter\t    a\t\t     b\t\t    Mid\t\t   f(Mid)\n');
fprintf('--------------------------------------------------------------\n');

while abs(f(mid)) > tol
    iter = iter + 1;

    % Print iteration record
    fprintf('%2d\t %8.4f\t %8.4f\t %8.4f\t %8.4f\n', iter, a, b, mid, f(mid));

    % Update interval using sign check
    if f(a) * f(mid) < 0
        b = mid;
    else
        a = mid;
    end

    mid = (a + b)/2;
end

% Print final iteration where stopping occurs
iter = iter + 1;
fprintf('%2d\t %8.4f\t %8.4f\t %8.4f\t %8.4f  <-- Stopping Iteration\n', ...
        iter, a, b, mid, f(mid));

fprintf('\nApproximate Root = %.4f\n', mid);
fprintf('Total Iterations = %d\n', iter);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Expected Output:
%
% Iter	    a		     b		    Mid		   f(Mid)
% --------------------------------------------------------------
%  1	   1.0000	   2.0000	   1.5000	  -0.1250
%  2	   1.5000	   2.0000	   1.7500	   1.6094
%  3	   1.5000	   1.7500	   1.6250	   0.6660
%  4	   1.5000	   1.6250	   1.5625	   0.2522
%  5	   1.5000	   1.5625	   1.5312	   0.0591
%  6	   1.5000	   1.5312	   1.5156	  -0.0341
%  7	   1.5156	   1.5312	   1.5234	   0.0123
%  8	   1.5156	   1.5234	   1.5195	  -0.0110
%  9	   1.5195	   1.5234	   1.5215	   0.0006  <-- Stopping Iteration
%
% Approximate Root = 1.5215
% Total Iterations = 9
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%