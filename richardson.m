%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Richardson Extrapolation for First Derivative
%
% PROBLEM:
% Improve the accuracy of numerical differentiation using
% Richardson Extrapolation.
%
% GIVEN:
%   f(x) = sin(x)
%   x = pi/4
%
% THEORY:
% Central Difference has O(h^2) error.
% Richardson Extrapolation improves it to O(h^4).
%
% FORMULA:
%   D(h)  = [f(x+h) - f(x-h)] / (2h)
%   D(h/2)= [f(x+h/2) - f(x-h/2)] / h
%
%   Improved derivative:
%   R = (4*D(h/2) - D(h)) / 3
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clc;
clear;

f = @(x) sin(x);
x = pi/4;
h = 0.1;

% Central Difference Approximations
D1 = (f(x+h) - f(x-h)) / (2*h);
D2 = (f(x+h/2) - f(x-h/2)) / h;

% Richardson Extrapolation
R = (4*D2 - D1) / 3;

% Exact value
exact = cos(x);

fprintf('Central Difference (h)      = %.6f\n', D1);
fprintf('Central Difference (h/2)    = %.6f\n', D2);
fprintf('Richardson Extrapolation    = %.6f\n', R);
fprintf('Exact Derivative            = %.6f\n', exact);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Expected Output
% 
% Central Difference (h)      = 0.705929
% Central Difference (h/2)    = 0.706812
% Richardson Extrapolation    = 0.707107
% Exact Derivative            = 0.707107
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%