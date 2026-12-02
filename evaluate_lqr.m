setuplqr
close all;
out = sim('rotpen_lqr','StopTime','30');

t = out.states.Time;
x = out.states.Data;

theta = x(:,1);
phi = x(:,2);

theta_ref = amp*sin(omega*t);

error = theta - theta_ref;

RMSE = rad2deg(sqrt(mean(error.^2)))
max_pendulum_angle = max(abs(rad2deg(phi)))
max_voltage = max(abs(out.voltage.Data(:)))

figure;
plot(t,rad2deg(theta),t,rad2deg(theta_ref),'--');
legend('Actual','Reference');
xlabel('Time (s)');
ylabel('Arm angle (deg)');
grid on;

figure;
plot(t,rad2deg(phi));
xlabel('Time (s)');
ylabel('Pendulum angle (deg)');
grid on;

figure;
plot(out.voltage.Time,out.voltage.Data);
xlabel('Time (s)');
ylabel('Voltage (V)');
grid on;

folder = sprintf('results/A%g_f%g',rad2deg(amp),freq);

if ~exist(folder,'dir')
    mkdir(folder);
end

saveas(figure(1),fullfile(folder,'tracking.png'));
saveas(figure(2),fullfile(folder,'pendulum.png'));
saveas(figure(3),fullfile(folder,'voltage.png'));

save(fullfile(folder,'metrics.mat'), ...
    'RMSE','max_pendulum_angle','max_voltage', ...
    'amp','freq','K','Ad','Bd');