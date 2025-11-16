function results = test_ci(fn_id, dist_id, dist_name, ...
                           S, Ns, dist_fn, mu, alpha_H, alpha_A)

    if nargin < 8 || isempty(alpha_H)
        alpha_H = 0.05;   % default Hoeffding alpha
    end
    if nargin < 9 || isempty(alpha_A)
        alpha_A = 0.05;   % default Asymptotic alpha
    end

    nN = numel(Ns);
        results = struct('fn_id',{},'dist_id',{},'dist_name',{}, ...
                     'N',{}, ...
                     'coverage_ci',{},'coverage_hoeff',{},'coverage_asym',{}, ...
                     'miss_ci',{},'miss_hoeff',{},'miss_asym',{}, ...
                     'alpha_est',{},'alpha_H',{},'alpha_A',{});  

    for iN = 1:nN
        N = Ns(iN);

        hits_ci    = 0;
        hits_hoeff = 0;
        hits_asym  = 0;

        for s = 1:S
            X = dist_fn(N);

            % Project (mystery) CI function
            [a_ci, b_ci] = ci(X, fn_id);

            % Hoeffding CI at chosen alpha_H
            [a_H, b_H] = Hoeffding(X, alpha_H);

            % Asymptotic normal CI at chosen alpha_A
            [a_A, b_A] = Asymptotic(X, alpha_A);

            % count hits
            if a_ci <= mu && mu <= b_ci
                hits_ci = hits_ci + 1;
            end
            if a_H <= mu && mu <= b_H
                hits_hoeff = hits_hoeff + 1;
            end
            if a_A <= mu && mu <= b_A
                hits_asym = hits_asym + 1;
            end
        end

        cov_ci    = hits_ci    / S;
        cov_hoeff = hits_hoeff / S;
        cov_asym  = hits_asym  / S;

        results(iN).fn_id          = fn_id;
        results(iN).dist_id        = dist_id;
        results(iN).dist_name      = dist_name;
        results(iN).N              = N;

        results(iN).coverage_ci    = cov_ci;
        results(iN).coverage_hoeff = cov_hoeff;
        results(iN).coverage_asym  = cov_asym;
        
        
        
        results(iN).miss_ci        = 1 - cov_ci;
        results(iN).miss_hoeff     = 1 - cov_hoeff;
        results(iN).miss_asym      = 1 - cov_asym;

        results(iN).alpha_est      = NaN;      % to be filled in main() for ci()
        results(iN).alpha_H        = alpha_H;  % record Hoeffding alpha
        results(iN).alpha_A        = alpha_A;  % record Asymptotic alpha
    end
end
