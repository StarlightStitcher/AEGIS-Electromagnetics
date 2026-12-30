% EGRE 309 Lab 3 - Regina Velazquez Hernandez
% 10/13/2026
% Module 0 - Target Capacitance

clear all; close all; clc;

%% L = 1nH and f_0 = 5.22GHz
pi = sym(pi); % Use symbolic pi
L = 1e-9;
f_0 = 5.22e9;
f_min = 5.02e9;
f_max = 5.42e9;
C_target = 1./(((2*pi*f_0).^2) * L);
C_min = 1./(((2*pi*f_min).^2) * L);
C_max = 1./(((2*pi*f_max).^2) * L);

fprintf('Target capacitance: %.4f pF\n', double(C_target) * 1e12);
fprintf('Target capacitance min: %.4f pF\n', double(C_min) * 1e12);
fprintf('Target capacitance max: %.4f pF\n', double(C_max) * 1e12);

%% Calculate ideal parallel-plate capacitance
% C_ideal = C_ideal1 = (eps0*pi*(Cap_radius).^2)/((Cap_height/3)*((2/epsR2)+(1/epsR)));
eps0 = 8.854e-12;
epsR2 = 5;
%  Run 1
C_ideal1 = (eps0*pi*(6e-3).^2)/((4e-3/3)*((2/epsR2)+(1/5)));
% Run 2
C_ideal2 = (eps0*pi*(6e-3).^2)/((2e-3/3)*((2/epsR2)+(1/5)));
% Run 3
C_ideal3 = (eps0*pi*(6e-3).^2)/((1e-3/3)*((2/epsR2)+(1/5)));
% Run 4
C_ideal4 = (eps0*pi*(3e-3).^2)/((4e-3/3)*((2/epsR2)+(1/5)));
% Run 5
C_ideal5 = (eps0*pi*(9e-3).^2)/((4e-3/3)*((2/epsR2)+(1/5)));
% Run 6
C_ideal6 = (eps0*pi*(6e-3).^2)/((4e-3/3)*((2/epsR2)+(1/1)));
% Run 7
C_ideal7 = (eps0*pi*(6e-3).^2)/((4e-3/3)*((2/epsR2)+(1/10)));
% Run 8
C_ideal8 = (eps0*pi*(6e-3).^2)/((4e-3/3)*((2/epsR2)+(1/5)));

C_idealValues = [C_ideal1 C_ideal2 C_ideal3 C_ideal4 C_ideal5 C_ideal6 C_ideal7 C_ideal8];
fprintf('Ideal capacitances (pF):\n');
fprintf('Run %d: %.4f pF\n', [(1:8); C_idealValues * 1e12]);

%% Module 1 - Capacitor Design
% Sapphire polycrystalline - Eps R = 10.13 
    % Center layer
% Paper, white - Eps R2 = 3
    % Outer layers
% Permittivity values are for 1GHz, assuming they also apply for 5.22GHz

% Constants
eps0 = 8.854e-12; % Free space permittivity
L = 1e-9; % Inductance [H]

% Material Properties
epsR = 10.13; % Sapphire polycrystalline; center layer

epsR2 = 3; % White paper; outer layers

% Target capacitance 
f_0 = 5.22e9; % Target frequency

f_min = 5.02e9; % Lower frequency limit

f_max = 5.42e9; % Upper frequency limit

C_target = 1/((2*pi*f_0)^2*L);
C_min = 1/((2*pi*f_min)^2*L);
C_max = 1/((2*pi*f_max)^2*L);

fprintf('\n====== Target Capacitance ======\n');
fprintf('Minimum: %.4f pF\n', C_min * 1e12);
fprintf('Target:  %.4f pF\n', C_target * 1e12);
fprintf('Maximum: %.4f pF\n', C_max * 1e12);

% Initial Capacitor Design
h = 4e-3; % Total dielectric gap [m]
r = 6e-3; % Plate radius [m]
Vapp = 5; % Applied voltage [V]

% Ideal capacitance for three dielectric layers in series
C_ideal = (eps0*pi*r^2) / ((h/3) * (2/epsR2 + 1/epsR));

fprintf('\n====== Initial Design ======\n')
fprintf('Plate radius: %.2f mm\n', r * 1e3);
fprintf('Dielectric gap: %.2f mm\n', h * 1e3);
fprintf('Applied voltage: %.2f V\n', Vapp);
fprintf('Ideal capacitance: %.4f pf\n', C_ideal * 1e12);

% Sweep 1: Dielectric Gap
hSweep = linspace(1e-3, 10e-3, 200);
Cgap = (eps0*pi*r^2) ./ ((hSweep/3) .* (2/epsR2 + 1/epsR));

figure;
plot(hSweep * 1e3, Cgap * 1e12, 'LineWidth', 1.8);
hold on;
yline(C_target * 1e12, '--r', 'Target');
yline(C_min * 1e12, '--k', 'Minimum');
yline(C_max * 1e12, '--k', 'Maximum');

grid on;
xlabel('Dielectric gap (mm)');
ylabel('Capacitance (pF)');
title('Capacitance vs. Dielectric Gap');
hold off;

% Sweep 2: Plate radius
rSweep = linspace(1e-3, 10e-3, 200);
Cradius = (eps0*pi*rSweep.^2) ./ ((h/3) .* (2/epsR2 + 1/epsR));

figure;
plot(rSweep * 1e3, Cradius * 1e12, 'LineWidth', 1.8);
hold on;
yline(C_target * 1e12, '--r', 'Target');
yline(C_min * 1e12, '--k', 'Minimum');
yline(C_max * 1e12, '--k', 'Maximum');

grid on;
xlabel('Plate radius (mm)');
ylabel('Capacitance (pF)');
title('Capacitance vs. Plate Radius');
hold off;

% Sweep 3: Applied voltage

VSweep = linspace(1, 10, 100);

% Ideal capacitance is independent of voltage
CVoltage = C_ideal * ones(size(VSweep));

figure;
plot(VSweep, CVoltage * 1e12, 'LineWidth', 1.8);
hold on;

plot([VSweep(1), VSweep(end)], ...
     [C_target, C_target] * 1e12, '--r', ...
     'LineWidth', 1.5);

grid on;
xlabel('Applied voltage (V)');
ylabel('Capacitance (pF)');
title('Capacitance vs. Applied Voltage');
legend('Ideal capacitance', 'Target capacitance', ...
       'Location', 'best');

hold off;

% Compare three candidate designs
% Each row contains gap [mm] and radius [mm]
candidates = [
    4.0, 6.0;
    3.0, 5.1;
    2.5, 4.8
];

numCandidates = size(candidates, 1);

gap_mm = candidates(:, 1);
radius_mm = candidates(:, 2);

Ccandidates = zeros(numCandidates, 1);
percentDifference = zeros(numCandidates,1);
resonantFrequency = zeros(numCandidates,1);
withinRange = false(numCandidates,1);

for k = 1:numCandidates
    hk = gap_mm(k)*1e-3;
    rk = radius_mm(k)*1e-3;
    Ccandidates(k) = (eps0*pi*rk^2) / ((hk/3) * (2/epsR2 + 1/epsR));
    percentDifference(k) = abs(Ccandidates(k) - C_target)/C_target*100;
    resonantFrequency(k) = 1 / (2*pi*sqrt(L*Ccandidates(k)));
    withinRange(k) = Ccandidates(k) >= C_min && Ccandidates(k) <= C_max;
end

% Display comparison table
Design = (1:numCandidates);
Capacitance_pF = Ccandidates*1e12;
Percent_Difference = percentDifference;
Resonance_GHz = resonantFrequency / 1e9;
Within_Allowed_Range = withinRange;

Results = table(Design, gap_mm,radius_mm, Capacitance_pF, ...
    Percent_Difference, Resonance_GHz, Within_Allowed_Range, ...
    'VariableNames',{'Design', 'Gap_mm', 'Radius_mm', 'Capacitance_pF', ...
    'PercentDifference', 'Resonance_GHz', 'WithinAllowedRange'});
fprintf('\n====== Candidate Design Comparison ======\n');
disp(Results);

% Plot candidate capacitances
figure;

bar(Design, Capacitance_pF);
hold on;

yline(C_target * 1e12, '--r', 'Target');
yline(C_min * 1e12, '--k', 'Minimum');
yline(C_max * 1e12, '--k', 'Maximum');

grid on;
xlabel('Candidate Design');
ylabel('Ideal Capacitance (pF)');
title('Comparison of Candidate Capacitor Designs');
xticks(Design);
hold off;

% Identify the candidate closest to target
[~, bestIndex] = min(percentDifference);

fprintf('\n====== Best Analytical Match ======\n');
fprintf('Candidate: %d\n', bestIndex);
fprintf('Gap: %.2f mm\n', gap_mm(bestIndex));
fprintf('Radius %.2f mm\n', radius_mm(bestIndex));
fprintf('Ideal Capacitance: %.4f pF\n', Ccandidates(bestIndex)*1e12);
fprintf('Percent Difference: %.2f%%\n', percentDifference(bestIndex));
fprintf('Ideal LC Resonance; %.4fGhz\n', resonantFrequency(bestIndex)/1e9);

if withinRange(bestIndex)
    fprintf('Capacitance is within allowed range .\n');
else 
    fprintf('Capacitance is not within allowed range .\n');
end

