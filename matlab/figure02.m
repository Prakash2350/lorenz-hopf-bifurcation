% MATLAB supplement, p. 1. Time evolution for Figure 2.
clear; clc; close all;

r_values = [20.95, 21.05];
u0 = [4.47; 4.47; 20];
opts = odeset('RelTol',1e-9,'AbsTol',1e-11);

for r = r_values
    eq = [sqrt(r-1), sqrt(r-1), r-1];

    f = @(t,u) [3*(u(2)-u(1));
                u(1)*(r-u(3))-u(2);
                u(1)*u(2)-u(3)];

    [t,u] = ode45(f,[0 15000],u0,opts);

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
    idx = t >= t(end)-150;
    plot3(u(idx,1),u(idx,2),u(idx,3)); hold on
    plot3(eq(1),eq(2),eq(3),'ro','MarkerFaceColor','r')
    xlabel('x'); ylabel('y'); zlabel('z')
    title('Last 150 time units')
    grid on

    sgtitle(sprintf('r = %.2f',r))
end
