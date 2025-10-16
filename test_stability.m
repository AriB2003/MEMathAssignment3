figure;
global step_size
step_size = 0.38
subplot(4,1,1);
run_ivp(@forward_euler_fixed_step_integration, @rate_func01, @solution01, 1)
subplot(4,1,2);
run_ivp(@explicit_midpoint_fixed_step_integration, @rate_func01, @solution01, 1)
subplot(4,1,3);
run_ivp(@backward_euler_integration, @rate_func01, @solution01, 1)
subplot(4,1,4);
run_ivp(@implicit_midpoint_integration, @rate_func01, @solution01, 1)
figure;
step_size = 0.45
subplot(4,1,1);
run_ivp(@forward_euler_fixed_step_integration, @rate_func01, @solution01, 1)
subplot(4,1,2);
run_ivp(@explicit_midpoint_fixed_step_integration, @rate_func01, @solution01, 1)
subplot(4,1,3);
run_ivp(@backward_euler_integration, @rate_func01, @solution01, 1)
subplot(4,1,4);
run_ivp(@implicit_midpoint_integration, @rate_func01, @solution01, 1)

function run_ivp(step_func, rate_func, solution_func, initial_condition)
    t = [0,20];
    t_list = t(1):0.001:t(2);
    plot(t_list, solution_func(t_list), "r-", DisplayName="Actual");
    global step_size
    for step=step_size
        hold on
        [t_list,X_list,h_avg, num_evals] = step_func(rate_func,t,initial_condition,step);
        plot(t_list, X_list, "--", DisplayName=string(h_avg));
    end
    title(replace(func2str(step_func),"_"," "));
    xlabel("Time");
    ylabel("F(t)");
    lgd = legend();
    lgd.Title.String = "Step Size";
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