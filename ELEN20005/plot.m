% plot.m
% Plots two currents:
%   i_L(t) = 5.55*cos(100*pi*t - 33.43°)
%   i_1(t) = 3.52*cos(100*pi*t - 15°)
%
% Usage: open this file in MATLAB or Octave and run it (or run `plot` from the
% command window). The script plots both waveforms over two cycles.

% Parameters
A_L = 5.55;              % amplitude of i_L (A)
phi_L_deg = 33.43;       % phase of i_L in degrees
A_1 = 3.52;              % amplitude of i_1 (A)
phi_1_deg = 15;          % phase of i_1 in degrees
omega = 100*pi;          % angular frequency (rad/s)

% Time vector: two cycles
f = omega/(2*pi);        % frequency (Hz)
T = 1/f;                 % period (s)
t = linspace(0, 2*T, 1000);

% Signals
i_L = A_L * cos(omega.*t - phi_L_deg*pi/180);
i_1 = A_1 * cos(omega.*t - phi_1_deg*pi/180);

% Plot
figure('Name','Currents i_L and i_1','NumberTitle','off');
plot(t, i_L, 'b-', 'LineWidth', 1.6); hold on;
plot(t, i_1, 'r--', 'LineWidth', 1.4);
hold off;
xlabel('Time (s)');
ylabel('Current (A)');
title(sprintf('i_L(t) and i_1(t) — f = %.2f Hz', f));
legend(sprintf('i_L(t)=%.2f cos(100\pi t - %.2f°)', A_L, phi_L_deg), ...
	sprintf('i_1(t)=%.2f cos(100\pi t - %.2f°)', A_1, phi_1_deg), ...
	'Location','Best');
grid on;
xlim([0 2*T]);
ylim([-(A_L+0.5) (A_L+0.5)]);

% Print basic info
fprintf('Frequency: %.2f Hz, Period: %.4f s\n', f, T);
fprintf('Peak magnitudes -> i_L: %.2f A, i_1: %.2f A\n', max(abs(i_L)), max(abs(i_1)));

