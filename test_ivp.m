run_ivp(@forward_euler_fixed_step_integration, @rate_func01, @solution01, 1)
run_ivp(@explicit_midpoint_fixed_step_integration, @rate_func01, @solution01, 1)
run_ivp(@backward_euler_integration, @rate_func01, @solution01, 1)
run_ivp(@implicit_midpoint_integration, @rate_func01, @solution01, 1)
% run_ivp(@forward_euler_fixed_step_integration, @rate_func02, @solution02, [1;0])
% run_ivp(@explicit_midpoint_fixed_step_integration, @rate_func02, @solution02, [1;0])
% run_ivp(@backward_euler_integration, @rate_func02, @solution02, [1;0])
% run_ivp(@implicit_midpoint_integration, @rate_func02, @solution02, [1;0])

function run_ivp(step_func, rate_func, solution_func, initial_condition)
    t = [0,20];
    t_list = t(1):0.001:t(2);
    figure;
    subplot(2,1,1);
    plot(t_list, solution_func(t_list), "r-", DisplayName="Actual");
    for step=logspace(-3,-0.4,5)
        subplot(2,1,1);
        hold on
        [t_list,X_list,h_avg, num_evals] = step_func(rate_func,t,initial_condition,step);
        plot(t_list, X_list, "--", DisplayName=string(h_avg));
        subplot(2,1,2);
        hold on
        plot(t_list, X_list-solution_func(t_list')', "-", DisplayName=string(h_avg));
    end
    subplot(2,1,1);
    title(replace(func2str(step_func),"_"," "));
    xlabel("Time");
    ylabel("F(t)");
    lgd = legend();
    lgd.Title.String = "Step Size";
    subplot(2,1,2);
    xlabel("Time");
    ylabel("Error");
    lgd = legend();
    lgd.Title.String = "Step Size";
    hold off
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