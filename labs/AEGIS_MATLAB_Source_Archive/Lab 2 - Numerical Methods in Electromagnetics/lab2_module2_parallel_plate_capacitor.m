% EGRE 309 Lab 2 - Regina Velazquez Hernandez
% 10/06/2026
% Module 2 - Parallel Plate Capacitor

clear; close all; clc;

%% Constants
eps0 = 8.854e-12;

%% Capacitor parameters
d = 0.20;              % Distance from origin to inner plate surfaces [m]
h = 0.60;              % Plate height [m]
t = 0.04;              % Plate thickness [m]

V0 = 10;               % Plate potential magnitude [V]

%% Numerical domain
xmin = -0.6;
xmax = 0.6;
ymin = -0.6;
ymax = 0.6;

N = 101;

x = linspace(xmin,xmax,N);
y = linspace(ymin,ymax,N);

dx = x(2)-x(1);
dy = y(2)-y(1);

[X,Y] = meshgrid(x,y);

%% Plate locations
%
% Left plate:
%     -d-t <= x <= -d
%
% Right plate:
%      d <= x <= d+t
%

leftPlate = X >= (-d-t) & X <= -d & ...
            abs(Y) <= h/2;

rightPlate = X >= d & X <= (d+t) & ...
             abs(Y) <= h/2;

%% Initial potential

V = zeros(N,N);

%% Boundary conditions

% Left plate = -V0
V(leftPlate) = -V0;

% Right plate = +V0
V(rightPlate) = V0;

% Outer boundary = 0 V
V(1,:) = 0;
V(end,:) = 0;
V(:,1) = 0;
V(:,end) = 0;

%% Iteration settings

maxIter = 10000;
tolerance = 1e-6;

error = zeros(maxIter,1);

%% Gauss-Seidel iteration

for iter = 1:maxIter

    Vold = V;

    for j = 2:N-1
        for i = 2:N-1

            % Do not update points inside the plates
            if ~leftPlate(j,i) && ~rightPlate(j,i)

                V(j,i) = 0.25 * ( ...
                    V(j+1,i) + ...
                    V(j-1,i) + ...
                    V(j,i+1) + ...
                    V(j,i-1));

            end
        end
    end

    %% Reapply plate boundary conditions

    V(leftPlate) = -V0;
    V(rightPlate) = V0;

    % Outer boundary
    V(1,:) = 0;
    V(end,:) = 0;
    V(:,1) = 0;
    V(:,end) = 0;

    %% Calculate convergence error

    convergence(iter) = max(abs(V(:)-Vold(:)));

    if mod(iter,100) == 0
        fprintf('Iteration %d, Convergence = %.4e\n', ...
            iter,convergence(iter));
    end

    %% Check convergence

    if convergence(iter) < tolerance

        fprintf('\nConverged after %d iterations.\n',iter);

        convergence = convergence(1:iter);

        break

    end

end

%% Calculate electric field

[Ey,Ex] = gradient(-V,dy,dx);

Emag = sqrt(Ex.^2 + Ey.^2);

%% Normalize electric field vectors

Ex_norm = Ex ./ Emag;
Ey_norm = Ey ./ Emag;

Ex_norm(Emag == 0) = 0;
Ey_norm(Emag == 0) = 0;

% Hide vectors inside plates
Ex_norm(leftPlate | rightPlate) = NaN;
Ey_norm(leftPlate | rightPlate) = NaN;

%% Combined potential + electric field plot

figure;

contourf(X,Y,V,30,'LineColor','none');
hold on;

contour(X,Y,V,20,'k');

%% Reduce arrow density

skip = 5;

quiver( ...
    X(1:skip:end,1:skip:end), ...
    Y(1:skip:end,1:skip:end), ...
    Ex_norm(1:skip:end,1:skip:end), ...
    Ey_norm(1:skip:end,1:skip:end), ...
    0.5,'w');

%% Draw plates

rectangle( ...
    'Position',[-d-t,-h/2,t,h], ...
    'FaceColor','k', ...
    'EdgeColor','k');

rectangle( ...
    'Position',[d,-h/2,t,h], ...
    'FaceColor','k', ...
    'EdgeColor','k');

axis equal tight;
colorbar;

xlabel('x [m]');
ylabel('y [m]');

title('Numerical Electric Potential and Electric Field - Parallel Plate Capacitor');

hold off;

%% Convergence plot

figure;

semilogy(1:length(convergence),convergence,'LineWidth',1.5);

grid on;

xlabel('Iteration');
ylabel('Maximum Change in Potential [V]');

title('Convergence of Numerical Solution - Parallel Plate Capacitor');