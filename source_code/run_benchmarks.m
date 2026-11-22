
% Gauss-Seidel Final Project
% Reproducible Performance Benchmarks

clear;
clc;

benchmark_results = zeros(3, 5);

% Benchmark 1: 2x2 System
A = [4 1; 1 3];
b = [9; 7];
x0 = [0; 0];
tol = 1e-6;
max_iter = 100;
num_runs = 100;

tic;
for k = 1:num_runs
    [x, iterations, converged] = gauss_seidel(A, b, x0, tol, max_iter);
end
elapsed_time = toc;

average_time = elapsed_time / num_runs;

benchmark_results(1, :) = [2, iterations, num_runs, average_time, converged];

fprintf('Benchmark 1: 2x2 System\n');
fprintf('Iterations: %d\n', iterations);
fprintf('Converged: %d\n', converged);
fprintf('Number of runs: %d\n', num_runs);
fprintf('Average execution time: %.6e seconds\n', average_time);

% Benchmark 2: 3x3 System
A = [10 1 1; 2 10 1; 2 2 10];
b = [12; 13; 14];
x0 = [0; 0; 0];
tol = 1e-6;
max_iter = 100;
num_runs = 100;

tic;
for k = 1:num_runs
    [x, iterations, converged] = gauss_seidel(A, b, x0, tol, max_iter);
end
elapsed_time = toc;

average_time = elapsed_time / num_runs;

benchmark_results(2, :) = [3, iterations, num_runs, average_time, converged];

fprintf('\nBenchmark 2: 3x3 System\n');
fprintf('Iterations: %d\n', iterations);
fprintf('Converged: %d\n', converged);
fprintf('Number of runs: %d\n', num_runs);
fprintf('Average execution time: %.6e seconds\n', average_time);

% Benchmark 3: 4x4 System
A = [10 1 1 1; 2 10 1 1; 2 2 10 1; 2 2 2 10];
b = [13; 14; 15; 16];
x0 = [0; 0; 0; 0];
tol = 1e-6;
max_iter = 100;
num_runs = 100;

tic;
for k = 1:num_runs
    [x, iterations, converged] = gauss_seidel(A, b, x0, tol, max_iter);
end
elapsed_time = toc;

average_time = elapsed_time / num_runs;

benchmark_results(3, :) = [4, iterations, num_runs, average_time, converged];

fprintf('\nBenchmark 3: 4x4 System\n');
fprintf('Iterations: %d\n', iterations);
fprintf('Converged: %d\n', converged);
fprintf('Number of runs: %d\n', num_runs);
fprintf('Average execution time: %.6e seconds\n', average_time);

% Save all benchmark results
csvwrite('../experiment_data/all_benchmarks.csv', benchmark_results);

