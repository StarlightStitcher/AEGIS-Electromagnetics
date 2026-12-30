%% EGRE 309 Lab 4 - Module 0 starter script
% Magnetic field of a single straight wire.
%
% Files needed in the same folder:
%   sim_wires.m   - numerical Biot-Savart "simulator" (given; read it!)
%   plot_field.m  - plotting helper (given)
%   my_wire_B.m   - YOUR formula for one infinite wire (you write this)
%
% Run this script one section at a time (Ctrl+Enter in each %% section).

clear; clc; close all;

%% 1. Set up the wire
% One wire at the origin, current flowing in the +z direction (out of the page).
wire_x = 0;      % wire x position (m)
wire_y = 0;      % wire y position (m)
wire_I = 1;      % wire current (A); try a negative value too!

%% 2. Set up the grid of points where we compute B
% The simulation region is -0.03 m to +0.03 m in both x and y.
n_points = 61;                          % points along each axis
x = linspace(-0.03, 0.03, n_points);    % (m)
y = linspace(-0.03, 0.03, n_points);    % (m)
[X, Y] = meshgrid(x, y);

%% 3. Run the simulator on the whole grid
tic;
[Bx_sim, By_sim] = sim_wires(X, Y, wire_x, wire_y, wire_I);
fprintf('Simulator finished in %.2f seconds.\n', toc);

%% 4. Probe the field at one point
probe_x = 0.01;   % (m)
probe_y = 0.01;   % (m)
[Bx_probe, By_probe] = sim_wires(probe_x, probe_y, wire_x, wire_y, wire_I);

fprintf('Probe at (x, y) = (%.4f, %.4f) m:\n', probe_x, probe_y);
fprintf('   Bx = %.4e T\n', Bx_probe);
fprintf('   By = %.4e T\n', By_probe);
fprintf('  |B| = %.4e T\n', sqrt(Bx_probe^2 + By_probe^2));

%% 5. Plot the simulated field
figure;
plot_field(X, Y, Bx_sim, By_sim, 'Simulated field of one wire', probe_x, probe_y);

%% 6. Pull out a cutline: B along the x-axis (the row of the grid where y = 0)
row = find(abs(y) < 1e-12);    % index of the y = 0 row
x_cut      = X(row, :);         % x positions along the cutline (m)
By_sim_cut = By_sim(row, :);    % By along the cutline (T)

figure;
plot(x_cut*1e3, By_sim_cut*1e6, 'o');
xlabel('x (mm)');
ylabel('B_y (\muT)');
title('Simulated B_y along the x-axis');
grid on;

%% 7. YOUR WORK: compare your formula to the simulator
% Write my_wire_B.m first. Then use it here to:
%   * compute your field on the same grid and plot it with plot_field
%   * add your formula's values to the cutline plot above
%   * compare your formula and the simulator at several probe points
%   * check what happens when wire_I is negative
%   * decide how your formula handles the point ON the wire (r = 0);
%     this grid includes that point, so you will run into it
%   * look at the difference (your formula - simulator) as you move away
%     from the wire. Is it zero? Why not? (Hint: look at wire_length
%     in sim_wires.m.)
%
% [Bx_mine, By_mine] = my_wire_B(X, Y, wire_x, wire_y, wire_I);

[Bx_mine, By_mine] = my_wire_B(X, Y, wire_x, wire_y, wire_I);

%took from 5
figure;
plot_field(X, Y, Bx_mine, By_mine, 'Analytical field of infinite wire', probe_x, probe_y);

%from 6
By_mine_cut = By_mine(row, :);

%also from part 6
figure;
plot(x_cut*1e3, By_sim_cut*1e6, 'o', 'LineWidth', 1.5); hold on;
plot(x_cut*1e3, By_mine_cut*1e6, 'r-', 'LineWidth', 1.5);
xlabel('x (mm)');
ylabel('B_y (\muT)');
title('Comparison B_y of Analytical and Simulated along the x-axis');
legend('Simulated', 'Analytical');
grid on; hold off;

% from part 4
[Bx_p_mine, By_p_mine] = my_wire_B(probe_x, probe_y, wire_x, wire_y, wire_I);
fprintf('\nProbe comperison at (%.4f, %.4f)m\n', probe_x, probe_y);
fprintf('Analytical:');
fprintf('\nBx = %.4e T', Bx_p_mine);
fprintf('\nBy = %.4e T', By_p_mine);
fprintf('\n|B| = %.4e T\n', norm([Bx_p_mine, By_p_mine]));

fprintf('\nSimulator:')
fprintf('\nBx = %.4e T', Bx_probe);
fprintf('\nBy = %.4e T', By_probe);
fprintf('\n|B| = %.4e T\n', norm([Bx_probe, By_probe]));