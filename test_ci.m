function all_results = test_ci()
%TEST_CI Compare:
%   - Asymptotic(X, alpha)
%   - Hoeffding(X, a, b, alpha)
%   - ci(X, num) for num = 1..10

    rng(0);

    % Config
    S      = 10000;
    Ns     = [10 100 1000];
    alphas = [0.2 0.05 0.01];
    nums   = 1:10;   % all ci() variants

    % dist_name, sampler, true mu, bounds [a,b]
    dists = {
        'Uniform(0,1)',   @(N) sample_uniform(N, 0, 1),                  0.5, 0, 1;
        'Bernoulli(0.1)', @(N) sample_bernoulli(N, 0.1),                 0.1, 0, 1;
        'Bernoulli(0.5)', @(N) sample_bernoulli(N, 0.5),                 0.5, 0, 1;
        'Bernoulli(0.9)', @(N) sample_bernoulli(N, 0.9),                 0.9, 0, 1;
        'Normal', @(N) sample_normal(N, 0.1, 0.5), 0.5, 0,1;
        'TruncNormal',    @(N) sample_normal_trunc(N, 0.1, 0.5, 0, 1),   0.5, 0, 1;
    };

    idx = 0;
    all_results = struct([]);

    % ==== MAIN SIMULATION ====
    for d = 1:size(dists, 1)
        dist_name = dists{d, 1};
        sampler   = dists{d, 2};
        mu_true   = dists{d, 3};
        a         = dists{d, 4};
        b         = dists{d, 5};

        for N = Ns
            for alpha = alphas
                for num_ci = nums

                    covA = 0;  % Asymptotic coverage count
                    covH = 0;  % Hoeffding coverage count
                    covC = 0;  % ci(X,num_ci) coverage count

                    lenA = 0;
                    lenH = 0;
                    lenC = 0;

                    for s = 1:S
                        X = sampler(N);

                        % Asymptotic CI
                        [La, Ua] = Asymptotic(X, alpha);
                        lenA = lenA + (Ua -La);
                        if (La <= mu_true) && (mu_true <= Ua)
                            covA = covA + 1;
                        end

                        % Hoeffding CI
                        [Lh, Uh] = Hoeffding(X, a, b, alpha);
                        lenH = lenH + (Uh - Lh);
                        if (Lh <= mu_true) && (mu_true <= Uh)
                            covH = covH + 1;
                        end

                        % ci(X, num_ci)
                        [Lc, Uc] = ci(X, num_ci);
                        lenC = lenC + (Uc - Lc);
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

                    all_results(idx).len_asymptotic = lenA / S;
                    all_results(idx).len_hoeffding  = lenH / S;
                    all_results(idx).len_ci         = lenC / S;

                    all_results(idx).cov_asymptotic = covA / S;
                    all_results(idx).cov_hoeffding  = covH / S;
                    all_results(idx).cov_ci         = covC / S;
                end
            end
        end
    end

    save('ci_results.mat', 'all_results');

    % ==== SORT RESULTS BY num_ci, THEN dist, N, alpha ====
    T = struct2table(all_results);
    T = sortrows(T, {'num_ci','dist','N','alpha'});

    % (optional) update all_results to sorted order
    all_results = table2struct(T);

    % ==== CLEAN PRINT IN DESIRED ORDER ====
    fprintf('dist\t\tN\talpha\tmu\tnum_ci\tcov_asymptotic\tcov_hoeffding\tcov_ci\n');

    for k = 1:height(T)
        fprintf('%-12s\t%4d\t%.4f\t%.4f\t%6d\t%.4f\t%.4f\t%.4f\n', ...
            T.dist{k}, T.N(k), T.alpha(k), T.mu(k), T.num_ci(k), ...
            T.cov_asymptotic(k), T.cov_hoeffding(k), T.cov_ci(k));
    end
end
