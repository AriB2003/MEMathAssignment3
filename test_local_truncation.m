run_local_truncation(@rate_func01, @solution01, {@forward_euler_step, @explicit_midpoint_step})
% run_local_truncation(@rate_func01, @solution01, {@forward_euler_step, @explicit_midpoint_step, @backward_euler_step, @implicit_midpoint_step})
% run_local_truncation(@rate_func02, @solution02, {@forward_euler_step, @explicit_midpoint_step, @backward_euler_step, @implicit_midpoint_step})

function run_local_truncation(rate_func, solution_func, step_funcs)
    t = 0.621;
    h_range = logspace(-5,1,100);
    analytical = zeros(size(h_range));
    for i=1:length(h_range)
        analytical(i) = norm(solution_func(t+h_range(i))-solution_func(t));
    end
    numerical = zeros(length(step_funcs),length(h_range));
    for j = 1:length(step_funcs)
        for i=1:length(h_range)
            XA = solution_func(t);
            XB = solution_func(t+h_range(i));
            step_func = step_funcs{j};
            [predicted_XB,num_evals] = step_func(rate_func,t,XA,h_range(i));
            numerical(j,i) = norm(predicted_XB-XB);
        end
    end
    figure;
    loglog(h_range,analytical,".",DisplayName="analytical");
    hold on
    filter_params = struct();
    filter_params.max_xval = 10^-2;
    [p,k] = loglog_fit(h_range,analytical,filter_params);
    loglog(h_range,k*h_range.^p,"-",DisplayName="p = "+string(p)+"; k = "+string(k));
    for j=1:length(step_funcs)
        loglog(h_range,numerical(j,:),".",DisplayName=replace(func2str(step_funcs{j}),"_"," "));
        hold on
        [p,k] = loglog_fit(h_range,numerical(j,:),filter_params);
        loglog(h_range,k*h_range.^p,"-",DisplayName="p = "+string(p)+"; k = "+string(k));
    end
    xlabel("Step Size")
    ylabel("Local Truncation Error")
    axis([10^-5, 10^1,10^-16, 10^2]);
    legend("Location","northwest")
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