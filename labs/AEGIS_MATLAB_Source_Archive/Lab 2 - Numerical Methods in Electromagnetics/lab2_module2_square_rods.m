% EGRE 309 Lab 2 - Regina Velazquez Hernandez
% 10/06/2026
% Module 2 - Square rods 

clear; close all; clc;

%% Constants
eps0 = 8.854e-12;          % Permittivity of free space [F/m]

%% Square rod parameters
d = 0.20;              % Distance from origin to square center [m]
a = 0.10;              % Side length of square [m]
lambda = 1e-9;         % Reference charge per unit length [C/m]

%% Numerical domain
xmin = -0.6;
xmax = 0.6;
ymin = -0.6;
ymax = 0.6;

N = 101;

x = linspace(xmin, xmax, N);
y = linspace(ymin, ymax, N);

dx = x(2) - x(1);
dy = y(2) - y(1);

[X,Y] = meshgrid(x,y);

%% Square locations
xLeft = -d;
xRight = d;

%% Potential magnitude
% Use the same potential scale as Module 1
eta0 = acosh(d/(a/2));

V0 = lambda/(2*pi*eps0)*eta0;

%% Initial potential
V = zeros(N,N);

%% Identify square rods
leftRod = abs(X-xLeft) <= a/2 & abs(Y) <= a/2;

rightRod = abs(X-xRight) <= a/2 & abs(Y) <= a/2;

%% Boundary conditions
% Left square = -V0
% Right square = +V0

V(leftRod) = -V0;
V(rightRod) = V0;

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

            % Do not update points inside the square rods
            if ~leftRod(j,i) && ~rightRod(j,i)

                V(j,i) = 0.25 * ( ...
                    V(j+1,i) + ...
                    V(j-1,i) + ...
                    V(j,i+1) + ...
                    V(j,i-1));

            end
        end
    end

    %% Reapply boundary conditions

    V(leftRod) = -V0;
    V(rightRod) = V0;

    V(1,:) = 0;
    V(end,:) = 0;
    V(:,1) = 0;
    V(:,end) = 0;

    %% Calculate error

    error(iter) = max(abs(V(:)-Vold(:)));

    if mod(iter,100) == 0
        fprintf('Iteration %d, Error = %.4e\n', ...
            iter,error(iter));
    end

    %% Check convergence

    if error(iter) < tolerance

        fprintf('\nConverged after %d iterations.\n',iter);

        error = error(1:iter);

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

% Hide field vectors inside conductors
Ex_norm(leftRod | rightRod) = NaN;
Ey_norm(leftRod | rightRod) = NaN;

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

%% Draw square conductors

rectangle( ...
    'Position',[xLeft-a/2,-a/2,a,a], ...
    'EdgeColor','k', ...
    'LineWidth',2);

rectangle( ...
    'Position',[xRight-a/2,-a/2,a,a], ...
    'EdgeColor','k', ...
    'LineWidth',2);

axis equal tight;
colorbar;

xlabel('x [m]');
ylabel('y [m]');

title('Numerical Electric Potential and Electric Field - Square Rods');

hold off;

%% Convergence plot

figure;

semilogy(1:length(error),error,'LineWidth',1.5);

grid on;

xlabel('Iteration');
ylabel('Maximum Change in Potential [V]');

title('Convergence of Numerical Solution - Square Rods');