%% 
% EGRE 309 Lab 3 - Regina Velazquez Hernandez
% 10/20/2026
% Module 1 - Capacitor Design

clear all; close all; clc;

%% 1. Constants

eps0 = 8.854e-12;          % Free-space permittivity [F/m]
L = 1e-9;                  % Inductance [H]

%% 2. Material Properties

% Center layer
% Sapphire polycrystalline - Epsilon R = 10.13
epsR = 10.13;

% Outer layers
% White paper - Epsilon R2 = 3
epsR2 = 3;

%% 3. Target Capacitance

f_0 = 5.22e9;              % Target frequency [Hz]
f_min = 5.02e9;            % Lower frequency limit [Hz]
f_max = 5.42e9;            % Upper frequency limit [Hz]

C_target = 1/((2*pi*f_0)^2*L);

% Higher frequency corresponds to lower capacitance
C_min = 1/((2*pi*f_max)^2*L);
C_max = 1/((2*pi*f_min)^2*L);

fprintf('\n====== Target Capacitance ======\n');
fprintf('Minimum: %.4f pF\n', C_min*1e12);
fprintf('Target:  %.4f pF\n', C_target*1e12);
fprintf('Maximum: %.4f pF\n', C_max*1e12);

%% 4. Initial Capacitor Design

h = 4e-3;                  % Total dielectric gap [m]
r = 6e-3;                  % Plate radius [m]
Vapp = 5;                  % Applied voltage [V]

% Ideal capacitance for three dielectric layers in series
C_ideal = (eps0*pi*r^2) / ...
    ((h/3)*(2/epsR2 + 1/epsR));

fprintf('\n====== Initial Design ======\n');
fprintf('Plate radius: %.2f mm\n', r*1e3);
fprintf('Dielectric gap: %.2f mm\n', h*1e3);
fprintf('Applied voltage: %.2f V\n', Vapp);
fprintf('Ideal capacitance: %.4f pF\n', C_ideal*1e12);

%% 5. Sweep 1: Dielectric Gap

hSweep = linspace(1e-3, 10e-3, 200);

Cgap = (eps0*pi*r^2) ./ ...
    ((hSweep/3).*(2/epsR2 + 1/epsR));

figure;
plot(hSweep*1e3, Cgap*1e12, 'LineWidth', 2);
hold on;

xLimits = [hSweep(1), hSweep(end)]*1e3;

plot(xLimits, [C_target C_target]*1e12, 'r--', ...
    'LineWidth', 1.5);
plot(xLimits, [C_min C_min]*1e12, 'w:', ...
    'LineWidth', 1.5);
plot(xLimits, [C_max C_max]*1e12, 'w-.', ...
    'LineWidth', 1.5);

grid on;
xlabel('Dielectric Gap (mm)');
ylabel('Capacitance (pF)');
title('Capacitance vs. Dielectric Gap');

legend('Calculated Capacitance', 'Target', ...
    'Minimum', 'Maximum', 'Location', 'best');

hold off;

%% 6. Sweep 2: Plate Radius

rSweep = linspace(1e-3, 10e-3, 200);

Cradius = (eps0*pi*rSweep.^2) ./ ...
    ((h/3)*(2/epsR2 + 1/epsR));

figure;
plot(rSweep*1e3, Cradius*1e12, 'LineWidth', 2);
hold on;

xLimits = [rSweep(1), rSweep(end)]*1e3;

plot(xLimits, [C_target C_target]*1e12, 'r--', ...
    'LineWidth', 1.5);
plot(xLimits, [C_min C_min]*1e12, 'w:', ...
    'LineWidth', 1.5);
plot(xLimits, [C_max C_max]*1e12, 'w-.', ...
    'LineWidth', 1.5);

grid on;
xlabel('Plate Radius (mm)');
ylabel('Capacitance (pF)');
title('Capacitance vs. Plate Radius');

legend('Calculated Capacitance', 'Target', ...
    'Minimum', 'Maximum', 'Location', 'best');

hold off;

%% 7. Sweep 3: Applied Voltage

VSweep = linspace(1, 10, 100);

% Ideal capacitance is independent of applied voltage
CVoltage = C_ideal*ones(size(VSweep));

figure;
plot(VSweep, CVoltage*1e12, 'LineWidth', 2);
hold on;

xLimits = [VSweep(1), VSweep(end)] ;

plot(xLimits, [C_target C_target]*1e12, 'r--', ...
    'LineWidth', 1.5);

grid on;
xlabel('Applied Voltage (V)');
ylabel('Capacitance (pF)');
title('Capacitance vs. Applied Voltage');

legend('Ideal Capacitance', 'Target', 'Location', 'best');

hold off;

%% 8. Compare Three Candidate Designs
% Each row contains [gap (mm), radius (mm)]

candidates = [
    4.0, 6.0;
    3.0, 5.1;
    2.5, 4.8
];

numCandidates = size(candidates, 1);

gap_mm = candidates(:,1);
radius_mm = candidates(:,2);

Ccandidates = zeros(numCandidates,1);
percentDifference = zeros(numCandidates,1);
resonantFrequency = zeros(numCandidates,1);
withinRange = false(numCandidates,1);

for k = 1:numCandidates

    % Convert dimensions to meters
    hk = gap_mm(k)*1e-3;
    rk = radius_mm(k)*1e-3;

    % Calculate ideal capacitance
    Ccandidates(k) = (eps0*pi*rk^2) / ...
        ((hk/3)*(2/epsR2 + 1/epsR));

    % Percent difference from target
    percentDifference(k) = ...
        abs(Ccandidates(k)-C_target)/C_target*100;

    % Ideal LC resonant frequency
    resonantFrequency(k) = ...
        1/(2*pi*sqrt(L*Ccandidates(k)));

    % Check allowable capacitance range
    withinRange(k) = ...
        Ccandidates(k) >= C_min && ...
        Ccandidates(k) <= C_max;

end

%% 9. Display Candidate Comparison Table

Design = (1:numCandidates)';

Capacitance_pF = Ccandidates*1e12;
Percent_Difference = percentDifference;
Resonance_GHz = resonantFrequency/1e9;
Within_Allowed_Range = withinRange;

Results = table(Design, gap_mm, radius_mm, ...
    Capacitance_pF, Percent_Difference, ...
    Resonance_GHz, Within_Allowed_Range, ...
    'VariableNames', {'Design', 'Gap_mm', 'Radius_mm', ...
    'Capacitance_pF', 'PercentDifference', ...
    'Resonance_GHz', 'WithinAllowedRange'});

fprintf('\n====== Candidate Design Comparison ======\n');
disp(Results);

%% 10. Plot Candidate Capacitances

figure;
bar(Design, Capacitance_pF);
hold on;

xLimits = [0.5, numCandidates+0.5];

plot(xLimits, [C_target C_target]*1e12, 'r--', ...
    'LineWidth', 1.5);
plot(xLimits, [C_min C_min]*1e12, 'w:', ...
    'LineWidth', 1.5);
plot(xLimits, [C_max C_max]*1e12, 'w-.', ...
    'LineWidth', 1.5);

grid on;
xlabel('Candidate Design');
ylabel('Ideal Capacitance (pF)');
title('Comparison of Candidate Capacitor Designs');

xticks(Design);

legend('Candidate Capacitance', 'Target', ...
    'Minimum', 'Maximum', 'Location', 'best');

hold off;

%% 11. Identify Candidate Closest to Target

[~, bestIndex] = min(percentDifference);

fprintf('\n====== Best Analytical Match ======\n');
fprintf('Candidate: %d\n', bestIndex);
fprintf('Gap: %.2f mm\n', gap_mm(bestIndex));
fprintf('Radius: %.2f mm\n', radius_mm(bestIndex));
fprintf('Ideal capacitance: %.4f pF\n', ...
    Ccandidates(bestIndex)*1e12);
fprintf('Percent difference: %.2f%%\n', ...
    percentDifference(bestIndex));
fprintf('Ideal LC resonance: %.4f GHz\n', ...
    resonantFrequency(bestIndex)/1e9);

if withinRange(bestIndex)
    fprintf('Capacitance is within the allowed range.\n');
else
    fprintf('Capacitance is outside the allowed range.\n');
end