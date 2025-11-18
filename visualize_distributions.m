function visualize_distributions(N)
% VISUALIZE_DISTRIBUTIONS  Plot sample histograms for all base distributions.
%
%   visualize_distributions()      % uses default N = 100000
%   visualize_distributions(50000) % custom sample size
%
%   Assumes you have:
%       sample_uniform(N, a, b)
%       sample_bernoulli(N, p)
%       sample_normal(N, mu, sigma)
%   already implemented.

    if nargin < 1
        N = 100000;   % number of samples per distribution for visualization
    end

    % name, sampler, true_mu, a, b (support)
    dists = {
        'Uniform(0,1)',   @(N) sample_uniform(N, 0, 1),                  0.5, 0, 1;
        'Bernoulli(0.1)', @(N) sample_bernoulli(N, 0.1),                 0.1, 0, 1;
        'Bernoulli(0.5)', @(N) sample_bernoulli(N, 0.5),                 0.5, 0, 1;
        'Bernoulli(0.9)', @(N) sample_bernoulli(N, 0.9),                 0.9, 0, 1;
        'Normal', @(N) sample_normal(N, 0.1, 0.5), 0.5, 0,1;
    };

    n_dists = size(dists, 1);
    nrows = 3;
    ncols = 3;

    figure; clf;
    set(gcf, 'Name', 'Sampling Distributions', 'NumberTitle', 'off');

    for i = 1:n_dists
        name    = dists{i, 1};
        dist_fn = dists{i, 2};
        mu_true = dists{i, 3};
        a       = dists{i, 4};
        b       = dists{i, 5};

        % ---- sample ----
        X = dist_fn(N);

        % if your sample_normal is not truncated, optionally clamp:
        % X = min(max(X, a), b);

        % ---- plot ----
        subplot(nrows, ncols, i);
        edges = linspace(a, b, 50);
        histogram(X, edges, 'Normalization', 'pdf');
        hold on;

        % mark support range
        yl = ylim;
        plot([a a], yl, 'k:', 'LineWidth', 1);
        plot([b b], yl, 'k:', 'LineWidth', 1);

        % mark true mean
        plot([mu_true mu_true], yl, 'r--', 'LineWidth', 1.5);
        ylim(yl);

        title(name, 'Interpreter', 'none');
        xlabel('x');
        ylabel('Empirical density');
        grid on;
    end

    % If you want to hide the unused 9th subplot, you can do:
    % for k = n_dists+1 : nrows*ncols
    %     subplot(nrows, ncols, k);
    %     axis off;
    % end
end
