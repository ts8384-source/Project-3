function [L, U, width, eps] = Hoeffding(X, a, b, alpha)
%HOEFFDING_CI Hoeffding inequality-based CI for the mean of X.
%
%   [L, U, width, eps] = hoeffding_ci(X, a, b, alpha)
%
%   X     : data vector, assumed to lie in [a,b]
%   a, b  : bounds
%   alpha : significance level
%
%   CI: [xbar - eps, xbar + eps] with
%       eps chosen so P(|Xbar - mu| >= eps) <= alpha.

    if nargin < 4
        error('Usage: hoeffding_ci(X, a, b, alpha)');
    end

    X = X(:);
    N = numel(X);
    xbar = mean(X);

    % Solve alpha = 2 * exp(-2 N eps^2 / (b-a)^2)
    eps = (b - a) * sqrt( log(2 / alpha) / (2 * N) );

    L = xbar - eps;
    U = xbar + eps;
    width = 2 * eps;
end
