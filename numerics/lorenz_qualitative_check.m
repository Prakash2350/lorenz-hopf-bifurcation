function lorenz_qualitative_check
% Section 3, qualitative test. Run lorenz_qualitative_check in MATLAB.

sigma = 3; b = 1;
r_values = [20.95, 21.05];
u0 = [4.47; 4.47; 20];
tspan = 0:0.05:4000;   % Slow growth/decay near the Hopf point
opts = odeset('RelTol',1e-9,'AbsTol',1e-11,'MaxStep',0.1);

figure;
for k = 1:2
    r = r_values(k);
    ueq = [sqrt(b*(r-1)), sqrt(b*(r-1)), r-1];
    f = @(t,u) [sigma*(u(2)-u(1));
                u(1)*(r-u(3))-u(2);
                u(1)*u(2)-b*u(3)];
    [t,u] = ode45(f,tspan,u0,opts);

    % Compare early and late turns around the equilibrium.
    early = t <= 20;
    late = t >= t(end)-20;
    subplot(2,2,2*k-1);
    plot3(u(early,1),u(early,2),u(early,3),'b'); hold on;
    plot3(u(late,1),u(late,2),u(late,3),'r');
    plot3(ueq(1),ueq(2),ueq(3),'ko','MarkerFaceColor','k');
    xlabel('x'); ylabel('y'); zlabel('z');
    title(sprintf('r = %.2f',r));
    legend('First 20 time units','Last 20 time units','Equilibrium', ...
           'Location','best');
    grid on; axis equal; view(3);

    % Oscillation amplitude decreases below r=21 and grows above it.
    subplot(2,2,2*k);
    plot(t,u(:,1)-ueq(1),'b');
    xlabel('t'); ylabel('x(t) - x_*');
    title(sprintf('r = %.2f',r));
    grid on;
end
sgtitle('Qualitative check near the Hopf bifurcation at r = 21');
end
