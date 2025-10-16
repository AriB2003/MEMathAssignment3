% Define time range and fine grid for plotting
t = [0,5];
t_list = t(1):0.001:t(2);

% Plot analytical (true) solution
subplot(2,1,1);
plot(t_list, solution02(t_list), "r-", DisplayName="Actual");

% Loop through a range of time step sizes
for step=logspace(-3,-0.5,10)
    subplot(2,1,1);
    hold on
    % Run Forward Euler integration for current step size
    [t_list,X_list,h_avg, num_evals] = forward_euler_fixed_step_integration(@rate_func02,t,[1;0],step);
    % Plot numerical trajectory
    plot(t_list, X_list, "--", DisplayName=string(h_avg));

    % Plot numerical error vs. time
    subplot(2,1,2);
    hold on
    plot(t_list, X_list - solution02(t_list')', "-", DisplayName=string(h_avg));
end

% Label first subplot (solution comparison)
subplot(2,1,1);
xlabel("Time");
ylabel("F(t)");
legend()

% Label second subplot (error comparison)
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