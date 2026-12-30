%EGRE 309 Lab 2 - Regina Velazquez Hernandez
% 9/22/2026 
% Module 0
clear; close all; clc;

%Constants
eps0 = 8.854e-12; 
k = 8.987e9;

%Part 1
q = 1e-9;       % Charge magnitude [C]

d0 = 0.2;       % Distance from origin to each charge [m]

% Charge locations
xq1 = -d0;
yq1 = 0;

xq2 = d0;
yq2 = 0;

[X, Y] = meshgrid(linspace(-0.5, 0.5, 50));

% Distance from charge 1 (-q)
DX1 = X - xq1;
DY1 = Y - yq1;
R1 = sqrt(DX1.^2 + DY1.^2);

% Distance from charge 2 (+q)
DX2 = X - xq2;
DY2 = Y - yq2;
R2 = sqrt(DX2.^2 + DY2.^2);

% Electric field from charge 1 (-q)
Ex1 = k*(-q)*DX1./R1.^3;
Ey1 = k*(-q)*DY1./R1.^3;

% Electric field from charge 2 (+q)
Ex2 = k*(q)*DX2./R2.^3;
Ey2 = k*(q)*DY2./R2.^3;

% Total electric field using superposition 
Ex = Ex1 + Ex2;
Ey = Ey1 + Ey2;

% Magnitude of total electric field
Emag = sqrt(Ex.^2 + Ey.^2);

% Plot electric field magnitude and direction
figure;

contourf(X, Y, log10(Emag), 20, 'LineColor', 'none');
hold on;

% Normalize arrows so they show direction clearly
quiver(X, Y, Ex./Emag, Ey./Emag, 0.5, 'w');

% Plot the two charges
plot(xq1, yq1, 'wo', 'MarkerFaceColor', 'b', 'MarkerSize', 8);
plot(xq2, yq2, 'wo', 'MarkerFaceColor', 'r', 'MarkerSize', 8);

axis equal tight;
colorbar;

xlabel('x [m]');
ylabel('y [m]');
title('Electric Field of Two Opposite Point Charges');

legend('-q','+q')