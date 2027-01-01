% MATLAB supplement, p. 3. Time evolution for Figure 4.
clear; clc; close all;

sigma = 10 ; b = 8/3; rH = sigma * ( sigma+b+3 ) / (sigma - b - 1 );

% r_values near Hopf bifurcation parameter
r_values = [24.735, 24.75];
% u0 near Hopf bifurcation fixed point
u0 = [7.96; 7.96; 23.7];

opts = odeset('RelTol',1e-9,'AbsTol',1e-11);

for r = r_values
    eq = [sqrt(b*(r-1)), sqrt(b*(r-1)), r-1];

    f = @(t,u) [sigma*(u(2)-u(1));
                u(1)*(r-u(3))-u(2);
                u(1)*u(2)-b*u(3)];

    [t,u] = ode45(f,[0 80000],u0,opts);

    figure;
    names = {'x','y','z'};

    for j = 1:3
        subplot(2,2,j)
        plot(t,u(:,j)); hold on
        yline(eq(j),'r--')
        xlabel('t'); ylabel(names{j})
        grid on
    end

    subplot(2,2,4)
    idx = t >= t(end)-400;
    plot3(u(idx,1),u(idx,2),u(idx,3)); hold on
    plot3(eq(1),eq(2),eq(3),'ro','MarkerFaceColor','r')
    xlabel('x'); ylabel('y'); zlabel('z')
    title('Last 400 time units')
    grid on

    sgtitle(sprintf('r = %f',r))
end
