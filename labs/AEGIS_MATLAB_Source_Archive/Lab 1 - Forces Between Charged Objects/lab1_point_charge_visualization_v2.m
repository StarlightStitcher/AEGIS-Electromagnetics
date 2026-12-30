
clear all; close all; clc;

%Constants
eps0 = 8.854e-12; 
k = 8.987e9;

%Part 1
q = 1;
xq = 0.2;
yq = 0.2;

[X, Y] = meshgrid(linspace(0, 0.5, 25));

DX = X - xq;
DY = Y - yq;
R = sqrt(DX.^2 + DY.^2);

Ex = k*q*DX./R.^3;
Ey = k*q*DY./R.^3;
Emag = sqrt(Ex.^2 + Ey.^2);

figure;
contourf(X, Y, log10(Emag), 20, 'LineColor', 'none'); hold on;
quiver(X, Y, Ex./Emag, Ey./Emag, 0.5, 'w');
plot(xq, yq, 'wo', 'MarkerFaceColor', 'r', 'MarkerSize', 8);
axis equal tight; colorbar;
xlabel('x [m]'); ylabel('y[m]');
title('Point charge: direction (arrows) and log_{10}|E| (color)');

