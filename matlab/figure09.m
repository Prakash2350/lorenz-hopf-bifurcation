% MATLAB supplement, p. 7. Time evolution for Figure 9.
clear; clc; close all;

%b = (1+sqrt(5))/2 ; sigma = exp(1) ;
%b = 1 ; sigma = 2.02;
b = (1+sqrt(5))/2 ; sigma = pi ;
% varpi = 0.5 * beta(1/4, 1/2); b = zeta(3) ; sigma = varpi ;
% b = -0.5 ; sigma = 0.1 ;

rH = sigma * ( sigma+b+3 ) / (sigma - b - 1 );
delta = 0.2; epsilon = 0.01;
% r_values near Hopf bifurcation parameter
r_values = [rH-delta, rH+delta];
% u0 near Hopf bifurcation fixed point
u0 = [sqrt(b*(rH-1))+epsilon; sqrt(b*(rH-1))-epsilon; (rH-1)];

opts = odeset('RelTol',1e-9,'AbsTol',1e-11);

for r = r_values
    eq = [sqrt(b*(r-1)), sqrt(b*(r-1)), r-1];

    f = @(t,u) [sigma*(u(2)-u(1));
                u(1)*(r-u(3))-u(2);
                u(1)*u(2)-b*u(3)];

    [t,u] = ode45(f,[0 20000],u0,opts);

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
    plot_time = 1000;
    idx = t >= t(end)-plot_time;
    plot3(u(idx,1),u(idx,2),u(idx,3)); hold on
    plot3(eq(1),eq(2),eq(3),'ro','MarkerFaceColor','r')
    xlabel('x'); ylabel('y'); zlabel('z')
    title(sprintf('Last %d time units',plot_time))
    grid on

    sgtitle(sprintf('b = %f, \\sigma = %f, r = %f while r_H = %f',b,sigma,r,rH))
end
