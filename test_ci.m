function test_ci()
%TEST_CI Main driver to compare:
%   - Asymptotic(X, alpha)
%   - Hoeffding(X, a, b, alpha)
%   - ci(X, num_ci)   (weird unknown interval)
%
% Uses the exact Hoeffding.m and Asymptotic.m you already have.

    rng(0);

    % Config
    S      = 10000;
    Ns     = [10 100 1000];
    alphas = [0.25 0.10 0.01];

    % Choose which "unknown" rule to use in ci(X, num)
    num_ci = 3;   % <-- CHANGE THIS if you want to test 1..10

    % dist_name, sampler, true mu, bounds [a,b]
    dists = {
        'Uniform(0,1)',     @(N) sample_uniform(N, 0, 1),             0.5, 0, 1;
        'Bernoulli(0.1)',   @(N) sample_bernoulli(N, 0.1),            0.1, 0, 1;
        'Bernoulli(0.5)',   @(N) sample_bernoulli(N, 0.5),            0.5, 0, 1;
        'Bernoulli(0.9)',   @(N) sample_bernoulli(N, 0.9),            0.9, 0, 1;
        'TruncNormal',      @(N) sample_normal_trunc(N, 0.5, 0.1, 0, 1), 0.5, 0, 1;
    };

    idx = 0;
    all_results = struct([]);

    for d = 1:size(dists, 1)
        dist_name = dists{d, 1};
        sampler   = dists{d, 2};
        mu_true   = dists{d, 3};
        a         = dists{d, 4};
        b         = dists{d, 5};

        for N = Ns
            for alpha = alphas

                covA = 0;  % Asymptotic coverage count
                covH = 0;  % Hoeffding coverage count
                covC = 0;  % ci(X,num_ci) coverage count

                for s = 1:S
                    X = sampler(N);

                    % Asymptotic CI
                    [La, Ua] = Asymptotic(X, alpha);
                    if (La <= mu_true) && (mu_true <= Ua)
                        covA = covA + 1;
                    end

                    % Hoeffding CI
                    [Lh, Uh] = Hoeffding(X, a, b, alpha);
                    if (Lh <= mu_true) && (mu_true <= Uh)
                        covH = covH + 1;
                    end

                    % Unknown CI via ci(X, num_ci)
                    [Lc, Uc] = ci(X, num_ci);
                    if (Lc <= mu_true) && (mu_true <= Uc)
                        covC = covC + 1;
                    end
                end

                idx = idx + 1;
                all_results(idx).dist    = dist_name;
                all_results(idx).N       = N;
                all_results(idx).alpha   = alpha;
                all_results(idx).mu      = mu_true;
                all_results(idx).num_ci  = num_ci;

                all_results(idx).cov_asymptotic = covA / S;
                all_results(idx).cov_hoeffding  = covH / S;
                all_results(idx).cov_ci         = covC / S;
            end
        end
    end

    save('ci_results.mat', 'all_results');

    % Quick visible summary
    fprintf('dist\t\tN\talpha\tAsym\tHoeff\tci(num=%d)\n', num_ci);
    for k = 1:numel(all_results)
        r = all_results(k);
        fprintf('%-12s\t%4d\t%.2f\t%.3f\t%.3f\t%.3f\n', ...
            r.dist, r.N, r.alpha, ...
            r.cov_asymptotic, r.cov_hoeffding, r.cov_ci);
    end
end
