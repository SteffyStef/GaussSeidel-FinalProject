
% Gauss-Seidel Final Project
% Reproducible Experiments

clear;
clc;

% Experiment 1: 2x2 Linear System
A = [4 1; 1 3];
b = [9; 7];
x0 = [0; 0];
tol = 1e-6;
max_iter = 100;

[x, iterations, converged] = gauss_seidel(A, b, x0, tol, max_iter);

residual = norm(A*x - b, inf);

experiment1_data = [iterations, x(1), x(2), tol, residual, converged];
csvwrite('../experiment_data/experiment1.csv', experiment1_data);

x_direct = A \ b;
difference = norm(x - x_direct, inf);

comparison_data = [x(1), x(2), x_direct(1), x_direct(2), difference];
csvwrite('../experiment_data/solver_comparison.csv', comparison_data);


fprintf('Experiment 1: 2x2 System\n');
fprintf('Iterations: %d\n', iterations);
fprintf('Converged: %d\n', converged);
fprintf('Residual: %.6e\n', residual);
disp('Solution:');
disp(x);

disp('Direct solver solution:');
disp(x_direct);
fprintf('Maximum difference: %.6e\n', difference);

% Experiment 2: 3x3 Linear System
A = [10 1 1; 2 10 1; 2 2 10];
b = [12; 13; 14];
x0 = [0; 0; 0];
tol = 1e-6;
max_iter = 100;

[x, iterations, converged] = gauss_seidel(A, b, x0, tol, max_iter);

residual = norm(A*x - b, inf);

experiment2_data = [3, iterations, x(1), x(2), x(3), tol, residual, converged];
csvwrite('../experiment_data/experiment_3x3.csv', experiment2_data);

fprintf('\nExperiment 2: 3x3 System\n');
fprintf('Iterations: %d\n', iterations);
fprintf('Converged: %d\n', converged);
fprintf('Residual: %.6e\n', residual);
disp('Solution:');
disp(x);

% Experiment 3: 4x4 Linear System
A = [10 1 1 1; 2 10 1 1; 2 2 10 1; 2 2 2 10];
b = [13; 14; 15; 16];
x0 = [0; 0; 0; 0];
tol = 1e-6;
max_iter = 100;

[x, iterations, converged] = gauss_seidel(A, b, x0, tol, max_iter);

residual = norm(A*x - b, inf);

experiment3_data = [4, iterations, x(1), x(2), x(3), x(4), tol, residual, converged];
csvwrite('../experiment_data/experiment_4x4.csv', experiment3_data);

fprintf('\nExperiment 3: 4x4 System\n');
fprintf('Iterations: %d\n', iterations);
fprintf('Converged: %d\n', converged);
fprintf('Residual: %.6e\n', residual);
disp('Solution:');
disp(x);

% Experiment 4: Divergent 2x2 System
A = [1 3; 2 1];
b = [4; 3];
x0 = [0; 0];
tol = 1e-6;
max_iter = 20;

[x, iterations, converged] = gauss_seidel(A, b, x0, tol, max_iter);

residual = norm(A*x - b, inf);

experiment4_data = [iterations, x(1), x(2), tol, residual, converged];
csvwrite('../experiment_data/experiment_divergence.csv', experiment4_data);

fprintf('\nExperiment 4: Divergent 2x2 System\n');
fprintf('Iterations: %d\n', iterations);
fprintf('Converged: %d\n', converged);
fprintf('Residual: %.6e\n', residual);
disp('Solution estimate:');
disp(x);

% Experiment 5: Tolerance Comparison
A = [4 1; 1 3];
b = [9; 7];
x0 = [0; 0];
max_iter = 100;

tolerances = [1e-3, 1e-6, 1e-9];

tolerance_results = zeros(length(tolerances), 4);

fprintf('\nExperiment 5: Tolerance Comparison\n');

for i = 1:length(tolerances)
    tol = tolerances(i);

    [x, iterations, converged] = gauss_seidel(A, b, x0, tol, max_iter);

    residual = norm(A*x - b, inf);

tolerance_results(i, :) = [tol, iterations, residual, converged];

    fprintf('Tolerance: %.0e | Iterations: %d | Residual: %.6e\n', ...
            tol, iterations, residual);
end

csvwrite('../experiment_data/tolerance_comparison.csv', tolerance_results);

