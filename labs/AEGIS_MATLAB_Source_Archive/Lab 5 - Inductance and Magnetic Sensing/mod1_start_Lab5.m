%% EGRE 309 Lab 5 - Module 1 starter script
% A steel part in the coil, and a sensor that counts parts.
%
% Files needed in the same folder:
%   sim_coil.m, plot_coil_field.m   - from Module 0
%   part_model.m   - approximate model of the part (given; read it!)
%   sweep_part.m   - runs the simulator for a list of part positions (given)
%   zone_width.m   - finds the width of the sensing zone (given)
%
% Run this script one section at a time (Ctrl+Enter in each %% section).
%
% Look for the lines marked
%       % <-- UPDATE HERE
% Each one is set to 0 so the script still runs, but the results will be
% wrong until you replace the 0 with the correct expression.
% SAVE A COPY of this file before you edit it.

clear; clc; close all;
mu0 = 4*pi*1e-7;        % permeability of free space (H/m)

%% 1. Set up the coil and the part
coil.N      = 20;       % number of turns
coil.I      = 1;        % current (A)
coil.radius = 0.015;    % mean radius of the winding (m)
coil.length = 0.010;    % length of the winding along z (m)

part.mu_r   = 1000;     % relative permeability  <-- choose and justify your own value
part.radius = 0.005;    % radius of the steel part (m)
part.length = 0.020;    % length of the steel part (m)
part.z      = 0;        % position of the part's center relative to the coil's center (m)

%% 2. Simulate the coil with the part centered inside it, and plot the field
[L_centered, Br, Bz, R, Z] = sim_coil(coil, part);
fprintf('Part centered in the coil: L = %.3f uH\n', L_centered*1e6);

figure;
plot_coil_field(R, Z, Br, Bz, sprintf('Steel part centered, L = %.2f \\muH', L_centered*1e6), coil, part);
% Compare this picture with your empty-coil plot from Module 0.
% What has the steel done to the field lines?

%% 3. Sweep the part through the coil (SLOW: run this section once)
% There's not any good way to make this run faster, so instead we're going
% to save the data once and you can reuse it.
% comment out the last two lines after running this once (the sweep_part()
% and save())


% Simulates the empty coil plus 11 part positions, then saves the results
% so you do not have to wait again. Positions are the distance from the
% center of the part to the center of the coil.
%
% CHECK: the first line printed should be L = 14.334 uH for the empty
% default coil. If it is not, the settings at the top of your sim_coil.m
% were changed in Module 0 and not changed back (h = 0.5e-3, r_max = 0.075,
% z_max = 0.075).
z_half = (0:4:40) * 1e-3;       % part positions to simulate (m); must start at 0

[z_list, L_list, L_empty, z_axis, Bz_axis] = sweep_part(coil, part, z_half);
save('mod1_sweep_default.mat', 'z_list', 'L_list', 'L_empty', 'z_axis', 'Bz_axis');

%% 3b. (Next time, run this section INSTEAD of section 3 to reload the sweep)
% If you change the part (for example mu_r), you must run section 3 again.
load('mod1_sweep_default.mat');

%% 4. YOUR WORK: analytical estimate with the part centered
% Idea (see part_model.m): the steel is magnetized by the coil's field, and
% that raises the inductance by about
%       dL = mu0 * chi_eff * H_center^2 * (volume of the part) / I^2
% where H_center is the field of the EMPTY coil at its center.
part.z = 0;
[~, N_d, chi_eff] = part_model(coil, part, z_axis, Bz_axis);

center = find(abs(z_axis) < 1e-12);            % index of z = 0 on the axis
B_center = Bz_axis(center);                    % B of the empty coil at its center (T)

H_center    = B_center/mu0;                               % <-- UPDATE HERE: H from B_center (A/m)
part_volume = pi * part.radius^2 * part.length;                               % <-- UPDATE HERE: volume of the cylinder (m^3)
dL_estimate = mu0 * chi_eff * H_center^2 * part_volume / coil.I^2;                               % <-- UPDATE HERE: the formula above

L_estimate = L_empty + dL_estimate;
L_at_center = L_list(z_list == 0);             % simulator, part centered
fprintf('\nPart centered:   estimate L = %.3f uH,   simulator L = %.3f uH\n', ...
        L_estimate*1e6, L_at_center*1e6);

% Why does the permeability matter so little? Look at chi_eff:
fprintf('\n   mu_r      chi = mu_r - 1     chi_eff = chi/(1 + chi*N_d)     (N_d = %.3f)\n', N_d);
for mu_r_test = [10 100 1000 10000]
    chi = mu_r_test - 1;
    fprintf('  %6d      %8d               %8.3f\n', mu_r_test, chi, chi/(1 + chi*N_d));
end
% What value does chi_eff approach as mu_r gets very large? What sets it?

%% 5. Approximate model vs. simulator as the part moves (given)
dL_model = zeros(size(z_list));
for k = 1:length(z_list)
    part.z = z_list(k);
    dL_model(k) = part_model(coil, part, z_axis, Bz_axis);
end

figure;
plot(z_list*1e3, (L_list - L_empty)*1e6, 'o-', z_list*1e3, dL_model*1e6, 's--', 'LineWidth', 1.5);
xlabel('Position of the part (mm)');
ylabel('Rise in inductance, L - L_{empty} (\muH)');
title('Steel part moving through the coil');
legend('Simulator', 'Approximate model (part\_model.m)');
grid on;
% Where does the model work well, and where does it fail? Why?
% (Read the list of what the model leaves out, at the top of part_model.m.)

%% 6. YOUR WORK: sensitivity and sensing zone
L_peak = max(L_list);                          % largest inductance in the sweep (H)

sensitivity    = 100 * (L_peak - L_empty) / L_empty;                            % <-- UPDATE HERE: percent rise in L, part centered vs. empty
rise_threshold = 0.10 * (L_peak - L_empty);                            % <-- UPDATE HERE: 10% of the peak rise (H)

width = zone_width(z_list, L_list - L_empty, rise_threshold);
fprintf('\nDefault coil:  sensitivity = %.1f %%,  sensing zone = %.1f mm wide\n', sensitivity, width*1e3);

%% 7. YOUR WORK: improve the coil
% Make a new coil with a different number of turns, radius, and/or length,
% then repeat sections 3 and 6 for it. Keep at least 3 mm of clearance:
% the winding is 1 mm thick, so the mean radius must be at least
% 5 mm (part) + 3 mm (clearance) + 0.5 mm (half the winding) = 8.5 mm.
%
% Copy and change these lines (remove the % signs):
%
% coil2 = coil;
% coil2.radius = 0.015;      % <-- your value
% coil2.length = 0.010;      % <-- your value
% coil2.N      = 20;         % <-- your value
% [z_list2, L_list2, L_empty2] = sweep_part(coil2, part, z_half);
% save('mod1_sweep_coil2.mat', 'z_list2', 'L_list2', 'L_empty2');
%
% Then compute the sensitivity and sensing zone for coil2, as in section 6.
% Which changes helped? Which made no difference? What did you trade off?

coil2 = coil;
coil2.radius = 0.009;
coil2.length = 0.006;
coil2.N = 30;
[z_list2, L_list2, L_empty2] = sweep_part(coil2, part, z_half);
save('mod1_sweep_coil2.mat', 'z_list2', 'L_list2', 'L_empty2');


%% 8. YOUR WORK: the sensor (an LC oscillator that counts parts)
% The coil and a capacitor form an oscillator. When a part enters the coil,
% L rises, so the oscillation frequency FALLS. The circuit measures the
% frequency over and over; each measurement ("reading") takes n_cycles
% cycles of the oscillation.

% This section uses the sweep of the DEFAULT coil (z_list, L_list, L_empty).
% To test the sensor with your improved coil, type this line in the
% Command Window:
%     z_list = z_list2;   L_list = L_list2;   L_empty = L_empty2;
% and then rerun sections 6, 8 and 9, in that order. (Run section 3b to
% switch back to the default coil.)

% --- Sensor design ---
C        = 100e-9;      % capacitor (F)                    <-- choose your own value
n_cycles = 50;          % oscillator cycles per frequency reading

f_empty = 1 / (2 * pi * sqrt(L_empty * C));                                   % <-- UPDATE HERE: resonant frequency of L_empty and C (Hz)

if f_empty == 0
    error('Fill in f_empty in section 8 before running the sensor simulation.');
end
T_read = n_cycles / f_empty;                   % time for one frequency reading (s)

% --- Conveyor belt (your TA will give you values at check-off) ---
belt_speed   = 0.5;     % speed of the belt (m/s)
part_spacing = 0.100;   % distance from the center of one part to the next (m)
n_parts      = 5;       % number of parts sent through the sensor

% --- Simulate the readings as the parts go by ---
% Part number k starts below the coil and moves up at the belt speed.
% For each part we add the rise in L it causes at every reading. (Adding
% the parts' effects is an approximation that is good when they are well
% separated.)
z_start = -(max(z_list) + 0.010);                              % where part 1 starts (m)
t_end   = (2*abs(z_start) + (n_parts - 1)*part_spacing) / belt_speed;
t = 0:T_read:t_end;                                            % time of each reading (s)

L_signal = L_empty * ones(size(t));             % start with the empty coil at every reading
for k = 1:n_parts
    % where part k is at the time of every reading
    z_part = z_start + belt_speed*t - (k - 1)*part_spacing;
    % look up the rise in L for a part at each of those positions
    % (0 when the part is outside the range of the sweep)
    L_signal = L_signal + interp1(z_list, L_list - L_empty, z_part, 'linear', 0);
end

f_signal = 1 ./ (2 * pi * sqrt(L_signal * C));                       % <-- UPDATE HERE: frequency for every value in L_signal
                                               %     (use ./ and sqrt so it works on the whole list)

% --- Count the parts ---
% A part is counted each time the frequency drops below the threshold.
% It must come back above the threshold before the next part can count.
f_threshold = (f_empty +min(f_signal)) / 2;                               % <-- UPDATE HERE: choose a value between the lowest
                                               %     frequency in f_signal and f_empty, and justify it

count = 0;
part_present = false;
for n = 1:length(t)
    if ~part_present && f_signal(n) < f_threshold
        count = count + 1;                     % a new part just arrived
        part_present = true;
    elseif part_present && f_signal(n) >= f_threshold
        part_present = false;                  % the part has left
    end
end
fprintf('\nSent %d parts, counted %d.\n', n_parts, count);

figure;
plot(t, f_signal/1e3, '.-', [t(1) t(end)], [f_threshold f_threshold]/1e3, 'r--');
xlabel('Time (s)');
ylabel('Measured frequency (kHz)');
title(sprintf('Sensor signal: %d parts sent, %d counted', n_parts, count));
legend('Frequency readings', 'Threshold', 'Location', 'southeast');
grid on;

%% 9. YOUR WORK: how fast can it count?
% Two things limit the count rate (see the handout):
%   SPACING: the signal must come back above the threshold between parts.
%   MEASUREMENT TIME: you need several readings while a part is in the zone.
n_readings = 3;         % readings you want while a part is in the sensing zone  <-- justify

spacing_min = width;                               % <-- UPDATE HERE: smallest part spacing you trust (m)
speed_max   = width / (n_readings * T_read);                               % <-- UPDATE HERE: fastest belt that still gives n_readings
                                               %     readings in the zone (use width and T_read)
rate_max    = speed_max / spacing_min;                               % <-- UPDATE HERE: parts per second at those limits

fprintf('\nEstimated limits: spacing >= %.1f mm, belt speed <= %.1f m/s, rate <= %.0f parts/s\n', ...
        spacing_min*1e3, speed_max, rate_max);
% Now TEST your estimates: go back to section 8 and change belt_speed and
% part_spacing until the count goes wrong. Which limit did you hit first?
% Is that count rate realistic for a real conveyor belt?

%% 10. Discussion (no code)
% Real parts are not always steel. What would happen to L for an aluminum
% part if the coil is driven with AC? Why can't sim_coil.m show that?