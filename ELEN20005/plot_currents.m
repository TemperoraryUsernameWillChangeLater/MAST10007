% plot_currents.m
% Plots two currents over 0 to 40 ms:
%   i_L(t) = 5.55*cos(100*pi*t - 33.43°)
%   i_1(t) = 3.52*cos(100*pi*t - 15°)
%
% Usage: run this file from MATLAB/Octave command window: `plot_currents`.

% Parameters
A_L = 5.55;              % amplitude of i_L (A)
phi_L_deg = 33.43;       % phase of i_L in degrees
A_1 = 3.52;              % amplitude of i_1 (A)
phi_1_deg = 15;          % phase of i_1 in degrees
omega = 100*pi;          % angular frequency (rad/s)

% Time vector: 0 to 40 ms
t_start = 0;             % s
t_end = 40e-3;           % 40 ms in seconds
t = linspace(t_start, t_end, 2000);

% Signals
i_L = A_L * cos(omega.*t - phi_L_deg*pi/180);
i_1 = A_1 * cos(omega.*t - phi_1_deg*pi/180);

% Plot
figure('Name','Currents i_L and i_1 (0–40 ms)','NumberTitle','off');
plot(t*1e3, i_L, 'b-', 'LineWidth', 1.6); hold on; % convert time to ms for x-axis
plot(t*1e3, i_1, 'r--', 'LineWidth', 1.4);
hold off;
xlabel('Time (ms)');
ylabel('Current (A)');
title('i_L(t) and i_1(t) — 0 to 40 ms');
legend(sprintf('i_L(t)=%.2f cos(100\pi t - %.2f°)', A_L, phi_L_deg), ...
       sprintf('i_1(t)=%.2f cos(100\pi t - %.2f°)', A_1, phi_1_deg), ...
       'Location','Best');
grid on;
xlim([t_start t_end]*1e3);
ylim([-(A_L+0.5) (A_L+0.5)]);

% Print basic info
f = omega/(2*pi);
T = 1/f;
fprintf('Time domain: %.1f ms to %.1f ms\n', t_start*1e3, t_end*1e3);
fprintf('Frequency: %.2f Hz, Period: %.4f s\n', f, T);
