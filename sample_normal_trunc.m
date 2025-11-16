function X = sample_normal_trunc(N, sigma, mu)
    X = randn(N,1)*sigma + mu;
    X = max(min(X,1),0);   % hard clamp
end
