function [L, U] = Asymptotic(X, alpha)
    X = X(:);
    N = numel(X);
    xbar = mean(X);
    s    = std(X);                     % sample standard deviation

    z = norminv(1 - alpha/2);         
    eps = z * s / sqrt(N);

    L = xbar - eps;
    U = xbar + eps;
end
