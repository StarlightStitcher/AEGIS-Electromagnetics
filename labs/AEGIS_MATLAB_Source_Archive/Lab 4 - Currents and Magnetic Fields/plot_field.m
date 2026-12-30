function plot_field(X, Y, Bx, By, plot_title, probe_x, probe_y)
% PLOT_FIELD  Plot a 2-D magnetic field: magnitude as color, direction as arrows.
%
%   plot_field(X, Y, Bx, By, plot_title)
%   plot_field(X, Y, Bx, By, plot_title, probe_x, probe_y)
%
%   Inputs:
%       X, Y        - grid of positions (m), from meshgrid
%       Bx, By      - field components on that grid (T)
%       plot_title  - text for the plot title
%       probe_x/y   - (optional) probe location (m), marked with a red X
%
%   The color shows |B| in microtesla (uT). The arrows all have the same
%   length and show only the DIRECTION of B, so the arrows near a wire do
%   not swamp the rest of the plot.

    % Magnitude of B, converted to microtesla for easier reading
    Bmag = sqrt(Bx.^2 + By.^2);
    Bmag_uT = Bmag * 1e6;

    % Color plot of the magnitude (positions shown in mm)
    pcolor(X*1e3, Y*1e3, Bmag_uT);
    shading interp;
    colormap(jet);
    cb = colorbar;
    ylabel(cb, '|B| (\muT)');
    hold on;

    % Direction arrows: divide each component by |B| so every arrow has length 1.
    % Only draw an arrow at every 4th grid point so the plot is not crowded.
    step = 4;
    Ux = Bx ./ Bmag;
    Uy = By ./ Bmag;
    quiver(X(1:step:end, 1:step:end)*1e3, Y(1:step:end, 1:step:end)*1e3, ...
           Ux(1:step:end, 1:step:end),    Uy(1:step:end, 1:step:end), ...
           0.5, 'w');

    % Mark the probe point, if one was given
    if nargin >= 7
        plot(probe_x*1e3, probe_y*1e3, 'rx', 'MarkerSize', 14, 'LineWidth', 2);
    end

    hold off;
    axis equal tight;
    xlabel('x (mm)');
    ylabel('y (mm)');
    title(plot_title);
end
