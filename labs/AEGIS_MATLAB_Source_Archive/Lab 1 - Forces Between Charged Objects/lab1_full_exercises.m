clear;
close all;
clc;

%Constants
eps0 = 8.854e-12; 
k = 8.987e9;

%%Part 1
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

%%Part 2
%vectors
A = [3, 4.1, 0];
B = [2.2, 0.7, 0.15];

%dot product
dot_manual = (3 * 2.2) + (4.1 * 0.7) + (0 * 0.15);
dot_builtin = dot(A, B);

%cross product
C = cross(A, B);

%print
fprintf('A . B (manual) = %g\n', dot_manual);
fprintf('A . B (builtin) = %g\n', dot_builtin);
fprintf('A . B (cross) = [%g, %g, %g]\n', C);

%angle
theta = acosd(dot(A,B)/(norm(A) * norm(B)));
fprintf('Angle between A and B: %.2f degrees\n\n', theta);

%Extra
perpendicular = dot([1 0 0], [0 1 0]);
parallel = cross([1 0 0], [2 0 0]);

fprintf('Perpendicular Vector = %g\n', perpendicular);
fprintf('Parallel Vector = [%g, %g, %g]\n\n', parallel);

%%Part3
q1 = +2;
r1 = [0.07, 0.10];
q2 = -3;
r2 = [0.4, 0.3];

r12 = r2 - r1;
d = norm(r12);
rhat = r12 / d;

F_on_2 = k* q1* q2/d^2 * rhat;
F_on_1 = -F_on_2;

fprintf('Distance between charges: %.3f m\n', d);
fprintf('Force on q2: [%.3e, %.3e] N, magnitude %.3e N\n', F_on_2, norm(F_on_2));
fprintf('Force on q1: [%.3e, %.3e] N\n', F_on_1);

figure;

plot(r1(1), r1(2), 'ro', 'MarkerSize', 10, 'MarkerFaceColor', 'r'); hold on;
plot(r2(1), r2(2), 'bo', 'MarkerSize', 10, 'MarkerFaceColor', 'b');

%add vectors using quiver plot for r1 and r2
quiver(0,0, r1(1), r1(2), 0,'r');
quiver(0,0, r2(1), r2(2), 0,'b');

axis equal;
grid on;
xlim([0 0.5]); ylim([0 0.5]);
xlabel('x[m]'); ylabel('y[m]');
title('Coulomb force between two charges (attractive pair)');
legend('q_1 = +2C', 'q_2 = -3C','F on q_1', 'F on q_2');
