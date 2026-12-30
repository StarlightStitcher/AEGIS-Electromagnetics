% EGRE 309 Lab 2 - Regina Velazquez Hernandez
% 09/29/2026
% Module 1

clear; close all; clc;

%% Constants
eps0 = 8.854e-12;          % Permittivity of free space [F/m]

%% Rod parameters
d = 0.20;                  % Distance from origin to rod center [m]
a = 0.05;                  % Rod radius [m]
lambda = 1e-9;             % Charge per unit length [C/m]

%% Numerical domain
xmin = -0.6;
xmax = 0.6;
ymin = -0.6;
ymax = 0.6;

N = 101;                   % Number of grid points in each direction

x = linspace(xmin, xmax, N);
y = linspace(ymin, ymax, N);

dx = x(2) - x(1);
dy = y(2) - y(1);

[X, Y] = meshgrid(x, y);

%% Rod locations
xLeft = -d;
xRight = d;

%% Potential of each conducting rod
eta0 = acosh(d/a);

V0 = lambda/(2*pi*eps0)*eta0;

%% Initial potential
V = zeros(N, N);

%% Identify points inside each rod
leftRod = (X - xLeft).^2 + Y.^2 <= a^2;
rightRod = (X - xRight).^2 + Y.^2 <= a^2;

%% Boundary conditions
% Left rod = -V0
% Right rod = +V0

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

error = zeros(maxIter, 1);

%% Gauss-Seidel iteration

for iter = 1:maxIter

    % Store previous potential
    Vold = V;

    % Update potential at each grid point
    for j = 2:N-1
        for i = 2:N-1

            % Do not update points inside the conducting rods
            if ~leftRod(j,i) && ~rightRod(j,i)

                V(j,i) = 0.25 * ( ...
                    V(j+1,i) + ...
                    V(j-1,i) + ...
                    V(j,i+1) + ...
                    V(j,i-1));

            end
        end
    end

    % Reapply rod boundary conditions
    V(leftRod) = -V0;
    V(rightRod) = V0;

    % Reapply outer boundary conditions
    V(1,:) = 0;
    V(end,:) = 0;
    V(:,1) = 0;
    V(:,end) = 0;

    % Calculate maximum change in potential
    error(iter) = max(abs(V(:) - Vold(:)));

    % Display progress every 100 iterations
    if mod(iter,100) == 0
        fprintf('Iteration %d, Error = %.4e\n', ...
            iter, error(iter));
    end

    % Check convergence
    if error(iter) < tolerance

        fprintf('\nConverged after %d iterations.\n', iter);
        fprintf('Final maximum change = %.4e V\n', error(iter));

        error = error(1:iter);

        break
    end

end

%% Check if maximum iterations were reached

if iter == maxIter && error(end) >= tolerance
    fprintf('\nMaximum number of iterations reached.\n');
    fprintf('Final maximum change = %.4e V\n', error(end));
end

%% Calculate electric field

% E = -gradient(V)
[Ey, Ex] = gradient(-V, dy, dx);

% Electric field magnitude
Emag = sqrt(Ex.^2 + Ey.^2);

%% Normalize electric field vectors for visualization

Ex_norm = Ex ./ Emag;
Ey_norm = Ey ./ Emag;

% Avoid undefined values
Ex_norm(Emag == 0) = 0;
Ey_norm(Emag == 0) = 0;

% Do not display electric field inside conducting rods
Ex_norm(leftRod | rightRod) = NaN;
Ey_norm(leftRod | rightRod) = NaN;

%% Plot potential and electric field together

figure;

% Potential shown as the color gradient
contourf(X, Y, V, 30, 'LineColor', 'none');
hold on;

% Potential contour lines
contour(X, Y, V, 20, 'k');

skip = 5;

% Electric field vectors
quiver( ...
    X(1:skip:end, 1:skip:end), ...
    Y(1:skip:end, 1:skip:end), ...
    Ex_norm(1:skip:end, 1:skip:end), ...
    Ey_norm(1:skip:end, 1:skip:end), ...
    0.5, ...
    'k');

%% Draw conducting rods

viscircles([xLeft 0], a, ...
    'Color', 'k', ...
    'LineWidth', 1.5);

viscircles([xRight 0], a, ...
    'Color', 'k', ...
    'LineWidth', 1.5);

%% Label plot

axis equal tight;
colorbar;

xlabel('x [m]');
ylabel('y [m]');

title('Numerical Electric Potential and Electric Field');

hold off;

%% Plot convergence

figure;

semilogy(1:length(error), error, 'LineWidth', 1.5);

grid on;

xlabel('Iteration');
ylabel('Maximum Change in Potential [V]');

title('Convergence of Numerical Solution');

%% Display selected parameters

fprintf('\n--- Module 1 Parameters ---\n');
fprintf('Rod radius, a = %.3f m\n', a);
fprintf('Rod center distance, d = %.3f m\n', d);
fprintf('Center-to-center separation = %.3f m\n', 2*d);
fprintf('Charge per unit length, lambda = %.2e C/m\n', lambda);
fprintf('Grid resolution = %d x %d\n', N, N);
fprintf('Grid spacing, dx = %.4f m\n', dx);
fprintf('Grid spacing, dy = %.4f m\n', dy);
fprintf('Convergence tolerance = %.2e V\n', tolerance);