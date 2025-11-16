function [L, U, width, z] = Assymptotic(X, alpha)
%ASYMPTOTIC_CI CLT-based CI for the mean of X.
%
%   [L, U, width, z] = asymptotic_ci(X, alpha)
%
%   X     : data vector
%   alpha : significance level (e.g. 0.05)
%   L, U  : CI bounds
%   width : U - L
%   z     : z_{1 - alpha/2}

    if nargin < 2
        alpha = 0.05;
    end

    X = X(:);
    N = numel(X);
    xbar = mean(X);

    % Use population-style std; change to std(X,0) if you need sample std
    s = std(X, 1);

    z = norminv(1 - alpha/2, 0, 1);
    half = z * s / sqrt(N);

    L = xbar - half;
    U = xbar + half;
    width = 2 * half;
end
