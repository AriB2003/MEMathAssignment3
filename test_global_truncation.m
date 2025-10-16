% run_global_truncation(@rate_func01, @solution01, {@forward_euler_fixed_step_integration, @explicit_midpoint_fixed_step_integration})
run_global_truncation(@rate_func01, @solution01, {@forward_euler_fixed_step_integration, @explicit_midpoint_fixed_step_integration, @backward_euler_integration, @implicit_midpoint_integration})
% run_global_truncation(@rate_func02, @solution02, {@forward_euler_fixed_step_integration, @explicit_midpoint_fixed_step_integration, @backward_euler_integration, @implicit_midpoint_integration})

function run_global_truncation(rate_func, solution_func, step_funcs)
    t = [0.621,6.21];
    h_range = logspace(-5,1,100);
    numerical = zeros(length(step_funcs),length(h_range));
    evals = zeros(length(step_funcs),length(h_range));
    for j = 1:length(step_funcs)
        for i=1:length(h_range)
            XA = solution_func(t(1));
            XB = solution_func(t(2))';
            step_func = step_funcs{j};
            [t_list,X_list,h_avg, num_evals] = step_func(rate_func,t,XA,h_range(i));
            numerical(j,i) = norm(X_list(end, :)-XB);
            evals(j,i) = num_evals;
        end
    end
    figure;
    for j=1:length(step_funcs)
        filter_params = struct();
        filter_params.max_xval = 10^-2;
        loglog(h_range,numerical(j,:),".",DisplayName=replace(func2str(step_funcs{j}),"_"," "));
        hold on
        % [p,k] = loglog_fit(h_range,numerical(j,:),filter_params);
        % loglog(h_range,k*h_range.^p,"-",DisplayName="p = "+string(p)+"; k = "+string(k));
    end
    xlabel("Step Size")
    ylabel("Global Truncation Error")
    axis([10^-5, 10^1,10^-16, 10^2]);
    legend("Location","northwest")
    
    figure;
    for j=1:length(step_funcs)
        filter_params = struct();
        filter_params.min_xval = 10^3;
        loglog(evals(j,:),numerical(j,:),".",DisplayName=replace(func2str(step_funcs{j}),"_"," "));
        hold on
        % [p,k] = loglog_fit(evals(j,:),numerical(j,:),filter_params);
        % loglog(evals(j,:),k*evals(j,:).^p,"-",DisplayName="p = "+string(p)+"; k = "+string(k));
    end
    xlabel("# of Calls")
    ylabel("Global Truncation Error")
    axis([10^0, 10^6, 10^-10, 10^5]);
    legend("Location","northeast")
end

function dXdt = rate_func01(t,X)
dXdt = -5*X + 5*cos(t) - sin(t);
end
function X = solution01(t)
X = cos(t);
end

function dXdt = rate_func02(t,X)
dXdt = [0,-1;1,0]*X;
end
function X = solution02(t)
X = [cos(t);sin(t)];
end