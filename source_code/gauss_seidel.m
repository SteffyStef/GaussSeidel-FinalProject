function [x, iterations, converged] = gauss_seidel(A, b, x0, tol, max_iter)

if ~isnumeric(A) || ~isreal(A) || any(~isfinite(A(:)))
    error('Matrix A must contain finite real numeric values.');
end

if rows(A) ~= columns(A)
    error('Gauss-Seidel requires a square matrix.');
end

if ~isnumeric(b) || ~isreal(b) || any(~isfinite(b(:)))
    error('Vector b must contain finite real numeric values.');
end

if ~isnumeric(x0) || ~isreal(x0) || any(~isfinite(x0(:)))
    error('Initial guess x0 must contain finite real numeric values.');
end

if ~isvector(b) || length(b) ~= rows(A)
    error('Vector b must match the number of rows in A.');
end

if ~isvector(x0) || length(x0) ~= rows(A)
    error('Initial guess x0 must match the number of rows in A.');
end

if columns(b) ~= 1 || columns(x0) ~= 1
    error('Vectors b and x0 must be column vectors.');
end

if ~isnumeric(tol) || ~isscalar(tol) || ~isreal(tol) || ~isfinite(tol) || tol <= 0
    error('Tolerance must be a positive finite number.');
end

if ~isnumeric(max_iter) || ~isscalar(max_iter) || ~isreal(max_iter) || ~isfinite(max_iter) || max_iter < 1 || max_iter ~= floor(max_iter)
    error('Maximum iterations must be a positive integer.');
end

if any(diag(A) == 0)
    error('Gauss-Seidel requires nonzero diagonal entries.');
end

  n = length(b);
  x = x0;
  iterations = 0;
  converged = false;


  for k = 1:max_iter

    iterations = k;

    x_old = x;

    for i = 1:n
      sum_val = A(i,:) * x - A(i,i) * x(i);

      x(i) = (b(i) - sum_val) / A(i,i);

    end


if norm(x - x_old, inf) < tol
    converged = true;
    break;
end

  end
end
