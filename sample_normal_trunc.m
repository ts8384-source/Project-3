function X = sample_normal_trunc(N, mu, sigma, a, b)
%SAMPLE_NORMAL_TRUNC Draw N samples from Normal(mu,sigma^2) truncated to [a,b]

    if nargin < 5
        error('Usage: sample_normal_trunc(N, mu, sigma, a, b)');
    end

    X = zeros(N, 1);
    k = 0;

    while k < N
        m = N - k;
        cand = mu + sigma .* randn(m, 1);
        cand = cand(cand >= a & cand <= b);
        if isempty(cand), continue; end
        n_add = min(numel(cand), N - k);
        X(k+1:k+n_add) = cand(1:n_add);
        k = k + n_add;
    end
end
