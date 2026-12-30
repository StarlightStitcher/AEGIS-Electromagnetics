clear; close all; clc;

%consents
width = 0.03;
K = 500;
N = 100;
I = K * width/N;

% setting grid like in mod0
npoints = 121;
x = linspace(-0.03, 0.03, npoints);
z = linspace(-0.03, 0.03, npoints);
[X, Z] = meshgrid(x, z);

%analysis calling to the functions we made
[Bx_lines, Bz_lines] = my_lines_B(X, Z, N, I, width);
[Bx_sheet, Bz_sheet] = my_sheet_B(X, Z, width, K);

%the magnitude
Bmag_lines = sqrt(Bx_lines.^2 + Bz_lines.^2);
Bmag_sheet = sqrt(Bx_sheet.^2 + Bz_sheet.^2);

%getting error for the comparing
AbsError = abs(Bmag_lines - Bmag_sheet);
RealErrorPercent = (AbsError ./ Bmag_sheet) * 100;

%the cut lines needed for mod 1
%cut 1 is 2mm above cat 2 10mm above
zcut1 = 0.002;
zcut2 = 0.010;

%puting it in the grid
[~, idx1] = min(abs(z - zcut1));
[~, idx2] = min(abs(z - zcut2));

%ploting
figure; hold on;
subplot(2,1,1);
plot(x*1e3, Bx_lines(idx1, :)*1e6, 'b--', 'LineWidth', 1.5); hold on;
plot(x*1e3, Bx_sheet(idx1, :)*1e6, 'r-', 'LineWidth', 1.5);
plot(x*1e3, Bx_lines(idx2, :)*1e6, 'g--', 'LineWidth', 1.5);
plot(x*1e3, Bx_sheet(idx2, :)*1e6, 'k-', 'LineWidth', 1.5);
xlabel('x (mm)'); ylabel('B_x (\muT)');
title('Cutlines of B_x across x at z = 2 mm and z = 10 mm');
legend('Lines (z=2mm)', 'Sheet (z=2mm)', 'Lines (z=10mm)', 'Sheet (z=10mm)');
grid on;

subplot(2,1,2);
plot(x*1e3, Bz_lines(idx1, :)*1e6, 'b--', 'LineWidth', 1.5); hold on;
plot(x*1e3, Bz_sheet(idx1, :)*1e6, 'r-', 'LineWidth', 1.5);
plot(x*1e3, Bz_lines(idx2, :)*1e6, 'g--', 'LineWidth', 1.5);
plot(x*1e3, Bz_sheet(idx2, :)*1e6, 'k-', 'LineWidth', 1.5);
xlabel('x (mm)'); ylabel('B_z (\muT)');
title('Cutlines of B_z across x at z = 2 mm and z = 10 mm');
legend('Lines (z=2mm)', 'Sheet (z=2mm)', 'Lines (z=10mm)', 'Sheet (z=10mm)');
grid on; hold off;

%making peudoe plot to compare the percent error
figure; hold on;
pcolor(X*1e3, Z*1e3, RealErrorPercent);
%this gets rid of grid lines
shading interp;
colormap(jet); colorbar;

clim([0 20]);

xlabel('x (mm)'); ylabel('z (mm)');
title(['Percentage Field Difference (|B_{lines} - B_{sheet}| / |B_{sheet}|) (%) for N = ', num2str(N)]); hold off;

%plot of the lines
figure; hold on;
plot_field(X, Z, Bx_lines, Bz_lines, ['Field of ', num2str(N), ' Discrete Line Currents (N = ', num2str(N), ', I = ', num2str(I), ' A)']);
xlabel('x (mm)'); 
ylabel('z (mm)'); hold off;

%plot of the sheet
figure; hold on;
plot_field(X, Z, Bx_sheet, Bz_sheet, ['Field of Continuous Sheet Current (K = ', num2str(K), ' A/m, w = 30 mm)']);
xlabel('x (mm)'); 
ylabel('z (mm)'); hold off;