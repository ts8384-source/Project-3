function [L, U] = Hoeffding(X, alpha)
%HOEFFDING  Hoeffding CI for mean of X in [0,1]
%
%   [L, U] = Hoeffding(X, alpha)
%
%   X     : sample vector
%   alpha : significance level (e.g. 0.25, 0.10, 0.01)
%
%   L, U  : confidence interval for E[X]

    X = X(:);
    N = numel(X);
    xbar = mean(X);

    % Assume data are in [0,1]
    a_bound = 0;
    b_bound = 1;

    eps = (b_bound - a_bound) * sqrt( log(2/alpha) / (2 * N) );

    L = xbar - eps;
    U = xbar + eps;
end
