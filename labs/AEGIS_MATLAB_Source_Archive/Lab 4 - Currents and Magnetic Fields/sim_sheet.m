function [Bx_lines, Bz_lines, Bx_sheet, Bz_sheet] = sim_sheet(X, Z, N, I, K)
% SIM_SHEET  Numerical "simulator" comparing N line currents to a sheet current.
%
%   [Bx_lines, Bz_lines, Bx_sheet, Bz_sheet] = sim_sheet(X, Z, N, I, K)
%
%   Two current distributions, both 30 mm wide, lying in the z = 0 plane,
%   centered on the origin, with current flowing in the +y direction:
%
%     1. DISCRETE: N straight wires, each carrying current I, evenly spaced
%        across the 30 mm width.
%     2. CONTINUOUS: a sheet current with surface current density K (A/m)
%        spread across the same 30 mm width.
%
%   The field is computed in the xz-plane (the cross-section at y = 0).
%
%   Like sim_wires.m, this function does NOT use any closed-form formula.
%   Every wire is chopped into short segments, and the Biot-Savart field of
%   each segment is added up with a FOR LOOP. The sheet is modeled as
%   many VERY thin strips placed side by side, and each strip is treated
%   exactly like a wire. 
%
%   This is the SAME idea as building the field of a ring of charge from
%   many point charges that we've done previously. You break a continuous 
%   source into small pieces, find the field of each piece, and add them 
%   up. Mathematically it is a Riemann sum that approximates the Biot-
%   Savart integral. Numerical solvers work the same way: they turn an 
%   integral (or differential) equation into many small algebraic pieces 
%   that a computer can sum (going back to the notes on issues with EM solvers).
%
%   NOTE: "dB" here means a small piece of magnetic field (a differential,
%   like dx), NOT decibels. In the Biot-Savart law,
%       dB = (mu0*I/(4*pi)) * (dl x R) / |R|^3
%   is the field from one short segment dl. Adding up every dB gives B.
%
%
%   Inputs:
%       X, Z  - x and z positions (m) where B is computed. These can be
%               single numbers (a probe point) or matrices from meshgrid.
%       N     - number of discrete line currents
%       I     - current in EACH line (A). Negative = -y direction.
%       K     - sheet current density (A/m). Negative = -y direction.
%
%   Outputs:
%       Bx_lines, Bz_lines  - x and z components of B (T) for the N lines
%       Bx_sheet, Bz_sheet  - x and z components of B (T) for the sheet
%       (Currents along y produce no y-component of B in the y = 0 plane.)
%       Points inside a wire or inside the sheet are set to NaN.
%
%   Example (3 lines of 1 A vs. a 500 A/m sheet, probe at x = 1 cm, z = 1 cm):
%       [Bxl, Bzl, Bxs, Bzs] = sim_sheet(0.01, 0.01, 3, 1, 500)

    % ----- Geometry and simulation settings -----
    width       = 0.030;    % width of both current distributions (m)
    n_strips    = 60;       % number of thin strips used to model the sheet
    wire_radius = 0.5e-3;   % wire radius (m); B is not computed inside
    sheet_thick = 0.1e-3;   % sheet thickness (m); B is not computed inside

    % ----- 1. DISCRETE: N wires evenly spaced across the width -----
    % Split the width into N equal cells and put one wire at the center of each.
    line_x = zeros(1, N);
    for k = 1:N
        line_x(k) = -width/2 + (k - 0.5)*width/N;
    end
    line_I = I * ones(1, N);

    [Bx_lines, Bz_lines] = field_of_y_wires(X, Z, line_x, line_I);

    % Blank out points inside any wire
    for k = 1:N
        r_perp = sqrt((X - line_x(k)).^2 + Z.^2);
        Bx_lines(r_perp < wire_radius) = NaN;
        Bz_lines(r_perp < wire_radius) = NaN;
    end

    % ----- 2. CONTINUOUS: sheet modeled as many thin strips -----
    % Each strip is (width/n_strips) wide, so it carries K*(width/n_strips) amps.
    strip_x = zeros(1, n_strips);
    for k = 1:n_strips
        strip_x(k) = -width/2 + (k - 0.5)*width/n_strips;
    end
    strip_I = K * (width/n_strips) * ones(1, n_strips);

    [Bx_sheet, Bz_sheet] = field_of_y_wires(X, Z, strip_x, strip_I);

    % Blank out points inside the sheet
    inside = (abs(Z) < sheet_thick/2) & (abs(X) <= width/2);
    Bx_sheet(inside) = NaN;
    Bz_sheet(inside) = NaN;
end


function [Bx, Bz] = field_of_y_wires(X, Z, wire_x, wire_I)
% FIELD_OF_Y_WIRES  Biot-Savart sum for straight wires that run along y.
%   Each wire sits at (wire_x, y, 0) and carries current wire_I in the +y
%   direction. The field is computed at points (X, 0, Z).

    mu0         = 4*pi*1e-7;   % permeability of free space (H/m)
    wire_length = 0.5;         % length of each wire (m), centered on y = 0
    n_segments  = 1000;        % number of segments each wire is chopped into

    dy = wire_length / n_segments;   % length of one segment (m)

    Bx = zeros(size(X));
    Bz = zeros(size(X));

    for w = 1:length(wire_I)

        I = wire_I(w);

        for s = 1:n_segments

            % y position of the middle of this segment
            y_seg = -wire_length/2 + (s - 0.5)*dy;

            % Vector R from the segment to each field point (field points are at y = 0)
            Rx = X - wire_x(w);
            Ry = 0 - y_seg;
            Rz = Z;

            % Distance |R|
            R = sqrt(UPDATE HERE); %euclidian norm of all THREE directions, not just two

            % Biot-Savart law:  dB = (mu0*I/(4*pi)) * (dl x R) / |R|^3
            % The segment points along y, so dl = (0, dy, 0) and
            %   dl x R = (dy*Rz, 0, -dy*Rx)
            Bx = Bx + (mu0*I/(4*pi)) * ( dy*Rz) ./ R.^3;
            Bz = Bz + (mu0*I/(4*pi)) * (-dy*Rx) ./ R.^3;
        end
    end
end
