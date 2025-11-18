function visualize_results()
    load('ci_results.mat', 'all_results');
    T = struct2table(all_results);

    % ==== Focus on alpha = 0.05 only ====
    alpha_focus = 0.05;
    T = T(T.alpha == alpha_focus, :);

    dists = unique(T.dist, 'stable');
    Ns    = unique(T.N);
    nums  = unique(T.num_ci);   % should be 1:10

    nDist = numel(dists);
    nRows = ceil(nDist / 2);
    nCols = 2;

    % Coverage 
    for ci_num = nums.'
        figure('Name', sprintf('Coverage (alpha=%.2f) for ci(%d)', alpha_focus, ci_num), ...
               'NumberTitle', 'off');

        for di = 1:nDist
            dist_name = dists{di};

            subplot(nRows, nCols, di);
            hold on; grid on;

            % rows = methods (Asymptotic, Hoeffding, ci(ci_num))
            % cols = Ns
            M = 3;
            cov_matrix = nan(M, numel(Ns));

            for ni = 1:numel(Ns)
                Nval = Ns(ni);

                % Asymptotic & Hoeffding (same for all num_ci, so just pick one num_ci)
                mask_base = strcmp(T.dist, dist_name) & T.N == Nval & T.num_ci == nums(1);
                idx_base  = find(mask_base, 1);

                cov_matrix(1, ni) = T.cov_asymptotic(idx_base);   % Asymptotic
                cov_matrix(2, ni) = T.cov_hoeffding(idx_base);    % Hoeffding

                % ci(ci_num)
                mask_ci = strcmp(T.dist, dist_name) & T.N == Nval & T.num_ci == ci_num;
                idx_ci  = find(mask_ci, 1);
                cov_matrix(3, ni) = T.cov_ci(idx_ci);
            end

            % Each column of cov_matrix' is a group at a specific N
            h = bar(cov_matrix');   % size: [numel(Ns) x 3]

            xticks(1:numel(Ns));
            xticklabels(string(Ns));
            xlabel('N');
            ylabel('Coverage');
            ylim([0 1]);
            title(sprintf('%s (\\alpha = %.2f)', dist_name, alpha_focus), ...
                  'Interpreter', 'tex');

            % Nominal coverage line at 1 - alpha
            yline(1 - alpha_focus, '--', ...
                  sprintf('Nominal %.2f', 1 - alpha_focus), ...
                  'LabelHorizontalAlignment', 'left');

            % Legend (only once per figure, in the first subplot)
            if di == 1
                method_labels = {'Asymptotic', 'Hoeffding', sprintf('ci(%d)', ci_num)};
                legend(h, method_labels, 'Location', 'eastoutside');
            end
        end
    end

% Interval change 
    for ci_num = nums.'
        figure('Name', sprintf('Interval length vs N (alpha=%.2f) for ci(%d)', alpha_focus, ci_num), ...
               'NumberTitle', 'off');

        for di = 1:nDist
            dist_name = dists{di};

            subplot(nRows, nCols, di);
            hold on; grid on;

            lenA = zeros(size(Ns));
            lenH = zeros(size(Ns));
            lenC = zeros(size(Ns));

            for ni = 1:numel(Ns)
                Nval = Ns(ni);

                % Asymptotic & Hoeffding (pull from any ci index, e.g. nums(1))
                mask_base = strcmp(T.dist, dist_name) & T.N == Nval & T.num_ci == nums(1);
                idx_base  = find(mask_base, 1);

                lenA(ni) = T.len_asymptotic(idx_base);
                lenH(ni) = T.len_hoeffding(idx_base);

                % ci(ci_num)
                mask_ci = strcmp(T.dist, dist_name) & T.N == Nval & T.num_ci == ci_num;
                idx_ci  = find(mask_ci, 1);
                lenC(ni) = T.len_ci(idx_ci);
            end

            % Emphasize asymptotic and Hoeffding, and ci(ci_num)            p1 = plot(Ns, lenA, 'k--', 'LineWidth', 2, 'DisplayName', 'Asymptotic');
            p2 = plot(Ns, lenH, 'r-.', 'LineWidth', 2, 'DisplayName', 'Hoeffding');
            p3 = plot(Ns, lenC, '-o', 'LineWidth', 1.5, 'MarkerSize', 6, ...
                      'DisplayName', sprintf('ci(%d)', ci_num));

            xlabel('N');
            ylabel('Average interval length');
            title(sprintf('%s (\\alpha = %.2f)', dist_name, alpha_focus), ...
                  'Interpreter', 'tex');

            if di == 1
                legend([p1 p2 p3], {'Asymptotic', 'Hoeffding', sprintf('ci(%d)', ci_num)}, ...
                       'Location', 'eastoutside');
            end
        end
    end
end
