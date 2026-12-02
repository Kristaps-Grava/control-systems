%{
    % clc; clear all; close all;

sys = 'untitled';
load_system([sys,'.slx'])
set_param(sys, 'StopTime','20')
set_param(sys, 'Solver','ode4')
set_param(sys, 'FixedStep','1e-3')

results = sim('untitled.slx');

if ~isempty(results.ErrorMessage)
    error('Simulation failed')
end


q = reshape(results.q_sim, 2, []).';       % 40002x1 -> 2 x N -> N x 2

plot(results.tout, q(:,1), 'k')
grid on
xlabel('Time, s')
ylabel('Cariage position, ,')
title('Cariage postion vs Time')
%}
clc; clear; close all;

%% 1. Simulate
sys = 'untitled';
load_system([sys,'.slx'])
set_param(sys, 'StopTime',  '20')
set_param(sys, 'Solver',    'ode4')
set_param(sys, 'FixedStep', '1e-3')

results = sim([sys,'.slx']);
if ~isempty(results.ErrorMessage)
    error('Simulation failed')
end

t = results.tout;                          % N x 1
q = reshape(results.q_sim, 2, []).';       % 2N x 1 -> 2 x N -> N x 2
disp(size(q))                              % should be 20001 2
disp(q(1,:))                               % should be 0.1  -0.7854

%% 2. Load measurement
S    = load('MeasuredSignals-1.mat');      % use your actual file name
meas = S.MeasuredSignals;                  % fields: t, x, varphi

%% 3. Question f: simulation only
figure
plot(t, q(:,1), 'k', 'LineWidth', 1.5)
xlim([0 20]); ylim([-0.04 0.841])
xlabel('Time [s]'); ylabel('Carriage position x [m]')
title('Carriage position x(t)')
legend('Simulation')
grid on
exportgraphics(gcf, 'f_x.pdf')

figure
plot(t, q(:,2), 'k', 'LineWidth', 1.5)
xlim([0 20]); ylim([-4.22 0.669])
xlabel('Time [s]'); ylabel('Milling head angle \phi [rad]')
title('Milling head angle \phi(t)')
legend('Simulation')
grid on
exportgraphics(gcf, 'f_phi.pdf')

%% 4. Question g: simulation vs. measurement
figure
plot(t, q(:,1), 'k', 'LineWidth', 1.5); hold on
plot(meas.t, meas.x, 'r--', 'LineWidth', 1.5)
xlim([0 20]); ylim([-0.04 0.841])
xlabel('Time, s'); ylabel('Carriage position x, m')
title('Carriage position comparison for simulation and measurement')
legend('Simulation', 'Measurement')
grid on
exportgraphics(gcf, 'g_x.pdf')

figure
plot(t, q(:,2), 'k', 'LineWidth', 1.5); hold on
plot(meas.t, meas.varphi, 'r--', 'LineWidth', 1.5)
xlim([0 20]); ylim([-4.22 0.669])
xlabel('Time, s'); ylabel('Milling head angle, rad')
title('Milling head angle comparison for simulation and measurement')
legend('Simulation', 'Measurement')
grid on