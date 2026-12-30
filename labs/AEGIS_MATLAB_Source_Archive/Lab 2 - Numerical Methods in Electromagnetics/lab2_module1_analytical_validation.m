% EGRE 309 Lab 2 - Regina Velazquez Hernandez
% 10/06/2026
% Module 1 - Analytical Validation of Circular Rod Solver

clear; close all; clc;

%% Physical parameters
eps0 = 8.854e-12;      
d = 0.20;               
a = 0.05;    
lambda = 1e-9;        

V0 = lambda/(2*pi*eps0)*acosh(d/a);

%% Numerical domain
xmin = -0.6;
xmax =  0.6;
ymin = -0.6;
ymax =  0.6;

N = 101;

x = linspace(xmin,xmax,N);
y = linspace(ymin,ymax,N);

dx = x(2)-x(1);
dy = y(2)-y(1);

[X,Y] = meshgrid(x,y);

%% Circular conductor masks
leftRod = (X+d).^2 + Y.^2 <= a^2;
rightRod = (X-d).^2 + Y.^2 <= a^2;
conductors = leftRod | rightRod;

%% Numerical potential solver
V = zeros(N,N);

V(leftRod) = -V0;
V(rightRod) = V0;

% Outer boundary fixed at zero potential
V(1,:) = 0;
V(end,:) = 0;
V(:,1) = 0;
V(:,end) = 0;

maxIter = 10000;
tolerance = 1e-6;
errorHistory = zeros(maxIter,1);

converged = false;

for iter = 1:maxIter

    Vold = V;

    % Gauss-Seidel updates
    for j = 2:N-1
        for i = 2:N-1

            if ~conductors(j,i)
                V(j,i) = 0.25*( ...
                    V(j+1,i) + V(j-1,i) + ...
                    V(j,i+1) + V(j,i-1));
            end

        end
    end

    % Reapply fixed conductor and outer boundary potentials
    V(leftRod) = -V0;
    V(rightRod) = V0;

    V(1,:) = 0;
    V(end,:) = 0;
    V(:,1) = 0;
    V(:,end) = 0;

    errorHistory(iter) = max(abs(V(:)-Vold(:)));

    if errorHistory(iter) < tolerance
        converged = true;
        break;
    end
end

errorHistory = errorHistory(1:iter);

fprintf('--- Numerical Solver ---\n');
fprintf('Grid: %d x %d\n',N,N);
fprintf('Grid spacing: %.5f m\n',dx);
fprintf('Rod radius: %.4f m\n',a);
fprintf('Rod-center distance: %.4f m\n',d);
fprintf('Rod potentials: +/- %.6f V\n',V0);
fprintf('Final iteration: %d\n',iter);
fprintf('Final maximum change: %.4e V\n',errorHistory(end));

if converged
    fprintf('Convergence criterion satisfied.\n');
else
    fprintf('WARNING: Maximum iteration count reached.\n');
end

%% Calculate electric field explicitly

Ex = zeros(size(V));
Ey = zeros(size(V));

% Central differences for interior points
Ex(:,2:N-1) = -(V(:,3:N) - V(:,1:N-2)) / (2*dx);
Ey(2:N-1,:) = -(V(3:N,:) - V(1:N-2,:)) / (2*dy);

% Center cutline
[~,j0] = min(abs(y));

fprintf('Center row potential values:\n');
disp(V(j0,1:10:end));

fprintf('Center row Ex values [V/m]:\n');
disp(Ex(j0,1:10:end));

%% Debug numerical electric field

[~, j0] = min(abs(y));

fprintf('\n--- Electric Field Debug ---\n');
fprintf('Maximum |Ex| = %.6f V/m\n', max(abs(Ex(:))));
fprintf('Maximum |Ey| = %.6f V/m\n', max(abs(Ey(:))));

fprintf('Potential range: %.6f to %.6f V\n', ...
    min(V(:)), max(V(:)));

fprintf('Center row index: %d\n', j0);
fprintf('Center row y-coordinate: %.6f m\n', y(j0));

fprintf('Numerical Ex along center row:\n');
disp(Ex(j0, 1:10:end));

%% Extract numerical cutline at y = 0
[~,j0] = min(abs(y));

Vnum = V(j0,:);
Enum = Ex(j0,:);

% Exclude points inside the conductors from comparison
onCutline = abs(y(j0)) < 1e-12;
outsideRods = (x+d).^2 > a^2 & (x-d).^2 > a^2;

valid = outsideRods & onCutline;

%% Analytical solution for two equal circular conductors
% Equivalent line-charge locations:
% x = +/- c, where c = sqrt(d^2-a^2).
%
% The left equivalent line charge is negative and the right
% equivalent line charge is positive.

c = sqrt(d^2-a^2);

rLeft = sqrt((X + c).^2 + Y.^2);
rRight = sqrt((X - c).^2 + Y.^2);

% Analytical potential, with zero potential on the symmetry plane
Van = lambda/(2*pi*eps0)*log(rLeft./rRight);

% Analytical electric field: E = -grad(V)
[ dVandy, dVandx ] = gradient(Van,dy,dx);
Exan = -dVandx;

% Analytical x-axis expressions, evaluated directly
rLeftLine = abs(x+c);
rRightLine = abs(x-c);

Vline = lambda/(2*pi*eps0) .* ...
    log(rLeftLine./rRightLine);

ExLine = -lambda/(2*pi*eps0) .* ...
    ((x+c)./(rLeftLine.^2) - ...
     (x-c)./(rRightLine.^2));

%% Numerical versus analytical potential
figure;

plot(x(valid),Vnum(valid),'o-', ...
    'LineWidth',1.2,'MarkerSize',4);
hold on;

plot(x(valid),Vline(valid),'--', ...
    'LineWidth',1.8);

grid on;
xlabel('x [m]');
ylabel('Potential V [V]');
title('Potential Along y = 0: Numerical vs Analytical');
legend('Numerical FDM','Analytical reference', ...
    'Location','best');
hold off;

%% Numerical versus analytical electric field
figure;

plot(x(valid),Enum(valid),'o-', ...
    'LineWidth',1.2,'MarkerSize',4);
hold on;

plot(x(valid),ExLine(valid),'--', ...
    'LineWidth',1.8);

grid on;
xlabel('x [m]');
ylabel('E_x [V/m]');
title('Electric Field Along y = 0: Numerical vs Analytical');
legend('Numerical FDM','Analytical reference', ...
    'Location','best');
hold off;

%% Absolute error along the cutline
potentialError = abs(Vnum(valid)-Vline(valid));
fieldError = abs(Enum(valid)-ExLine(valid));

figure;

subplot(2,1,1);
plot(x(valid),potentialError,'LineWidth',1.5);
grid on;
xlabel('x [m]');
ylabel('|V_{num}-V_{an}| [V]');
title('Absolute Potential Error');

subplot(2,1,2);
plot(x(valid),fieldError,'LineWidth',1.5);
grid on;
xlabel('x [m]');
ylabel('|E_{x,num}-E_{x,an}| [V/m]');
title('Absolute Electric-Field Error');

%% Numerical error summary
fprintf('\n--- Cutline Comparison ---\n');
fprintf('Maximum absolute potential difference: %.4e V\n', ...
    max(potentialError));
fprintf('Maximum absolute field difference: %.4e V/m\n', ...
    max(fieldError));

%% Display analytical potential and field maps
figure;

contourf(X,Y,Van,30,'LineColor','none');
hold on;
contour(X,Y,Van,20,'k');

% Mask field arrows inside the conductors
ExPlot = Exan;
EyPlot = -dVandy;

ExPlot(conductors) = NaN;
EyPlot(conductors) = NaN;

skip = 5;
quiver(X(1:skip:end,1:skip:end), ...
       Y(1:skip:end,1:skip:end), ...
       ExPlot(1:skip:end,1:skip:end), ...
       EyPlot(1:skip:end,1:skip:end), ...
       0.5,'w');

axis equal tight;
colorbar;
xlabel('x [m]');
ylabel('y [m]');
title('Analytical Potential and Electric Field');
hold off;
