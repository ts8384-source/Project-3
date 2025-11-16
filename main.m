function main

dists = {
    @(N) sample_uniform(N, 0, 1),   0.5, 'Uniform';
    @(N) sample_bernoulli(N, 0.1),  0.1, 'Bernoulli(0.1)';
    @(N) sample_bernoulli(N, 0.5),  0.5, 'Bernoulli(0.5)';
    @(N) sample_bernoulli(N, 0.9),  0.9, 'Bernoulli(0.9)';
    @(N) sample_normal(N, 1, 0.5),0.5, 'Normal';
    @(N) sample_normal_trunc(N, 1, 0.5), 0.5, 'Normal within 0-1';
};

alphas     = [0.05];  
target_cov = 1 - alphas;        

S   = 10000;
Ns  = [1000];
alpha_H = 0.05;                  

all_results = [];

for fn_id = 1:10
    for d = 1:size(dists,1)
        dist_fn   = dists{d,1};
        mu        = dists{d,2};
        dist_name = dists{d,3};

        % Run experiment for this function + distribution
        R = test_ci(fn_id, d, dist_name, S, Ns, dist_fn, mu, alpha_H);

        % Estimate alpha for the *project CI* based on its coverage
        for i = 1:numel(R)
            cov_ci = R(i).coverage_ci;
            [~, idx] = min(abs(cov_ci - target_cov));  % closest target coverage
            R(i).alpha_est = alphas(idx);
        end

        all_results = [all_results; R(:)];
    end
end

% you now have a complete labeled dataset in all_results
save('ci_results.mat', 'all_results');
end
