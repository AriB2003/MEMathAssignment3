t = [0,5];
t_list = t(1):0.001:t(2);
subplot(2,1,1);
plot(t_list, solution02(t_list), "r-", DisplayName="Actual");
for step=logspace(-3,-0.5,10)
    subplot(2,1,1);
    hold on
    [t_list,X_list,h_avg, num_evals] = forward_euler_fixed_step_integration(@rate_func02,t,[1;0],step);
    plot(t_list, X_list, "--", DisplayName=string(h_avg));
    subplot(2,1,2);
    hold on
    plot(t_list, X_list-solution02(t_list')', "-", DisplayName=string(h_avg));
end
subplot(2,1,1);
xlabel("Time");
ylabel("F(t)");
legend()
subplot(2,1,2);
xlabel("Time");
ylabel("Error");
legend()

function dXdt = rate_func02(t,X)
dXdt = [0,-1;1,0]*X;
end
function X = solution02(t)
X = [cos(t);sin(t)];
end