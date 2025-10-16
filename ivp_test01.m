% Define time range and fine resolution for plotting
t = [0,5];
t_list = t(1):0.001:t(2);

% Plot the analytical (true) solution
subplot(2,1,1);
plot(t_list, solution01(t_list), "r-", DisplayName="Actual");

% Loop over a range of step sizes (logarithmically spaced)
for step=logspace(-3,-0.5,10)
    subplot(2,1,1);
    hold on
    % Run Forward Euler method with current step size
    [t_list,X_list,h_avg, num_evals] = forward_euler_fixed_step_integration(@rate_func01,t,1,step);
    % Plot numerical result
    plot(t_list, X_list, "--", DisplayName=string(h_avg));

    % Plot error vs. time for same step size
    subplot(2,1,2);
    hold on
    plot(t_list, X_list - solution01(t_list')', "-", DisplayName=string(h_avg));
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

function dXdt = rate_func01(t,X)
dXdt = -5*X + 5*cos(t) - sin(t);
end
function X = solution01(t)
X = cos(t);
end