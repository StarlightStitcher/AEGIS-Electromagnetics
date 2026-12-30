function [Bx, By] = sim_wires(X, Y, wire_x, wire_y, wire_I)
% SIM_WIRES  Numerical "simulator" for the magnetic field of straight wires.
%
%   [Bx, By] = sim_wires(X, Y, wire_x, wire_y, wire_I)
%
%   Computes the magnetic flux density B (in tesla) in the z = 0 plane
%   produced by one or more straight wires that run parallel to the z-axis.
%
%   This function does NOT use the formula for an infinitely long wire.
%   Instead, it uses the Biot-Savart law directly:
%       1. Each wire is given a long but FINITE length.
%       2. Each wire is chopped into many short segments.
%       3. The small field dB from every segment is added up with a for loop.
%   This is the same idea a field solver uses: break the problem into
%   small pieces and add up their contributions numerically.
%
%   Inputs:
%       X, Y    - x and y positions (m) where B is computed. These can be
%                 single numbers (a probe point) or matrices from meshgrid.
%       wire_x  - list of the x positions of the wires (m)
%       wire_y  - list of the y positions of the wires (m)
%       wire_I  - list of the wire currents (A). A positive current flows
%                 in the +z direction, a negative current in the -z direction.
%
%   Outputs:
%       Bx, By  - x and y components of B (T), same size as X and Y.
%                 Wires along z produce no z-component in the z = 0 plane.
%                 Points inside a wire (closer than wire_radius) are set to
%                 NaN because the field inside the wire is not modeled here.
%
%   Example (one 1 A wire at the origin, probe at x = 1 cm, y = 0):
%       [Bx, By] = sim_wires(0.01, 0, 0, 0, 1)

    % ----- Physical constants and simulation settings -----
    mu0         = 4*pi*1e-7;   % permeability of free space (H/m)
    wire_length = 1.0;         % length of each wire (m), centered on z = 0
    n_segments  = 20000;       % number of segments each wire is chopped into
    wire_radius = 0.5e-3;      % wire radius (m); B is not computed inside

    dz = wire_length / n_segments;   % length of one segment (m)

    % Start with zero field everywhere
    Bx = zeros(size(X));
    By = zeros(size(X));

    % ----- Add up the field from every segment of every wire -----
    for w = 1:length(wire_I)

        I = wire_I(w);

        for s = 1:n_segments

            % z position of the middle of this segment
            z_seg = -wire_length/2 + (s - 0.5)*dz;

            % Vector R from the segment to each field point (field points are at z = 0)
            Rx = X - wire_x(w);
            Ry = Y - wire_y(w);
            Rz = 0 - z_seg;

            % Distance |R|
            R = sqrt(Rx.^2 + Ry.^2 + Rz.^2);

            % Biot-Savart law:  dB = (mu0*I/(4*pi)) * (dl x R) / |R|^3
            % The segment points along z, so dl = (0, 0, dz) and
            %   dl x R = (-dz*Ry, dz*Rx, 0)
            Bx = Bx + (mu0*I/(4*pi)) * (-dz*Ry) ./ R.^3;
            By = By + (mu0*I/(4*pi)) * ( dz*Rx) ./ R.^3;
        end
    end

    % ----- Blank out points that are inside any wire -----
    for w = 1:length(wire_I)
        r_perp = sqrt((X - wire_x(w)).^2 + (Y - wire_y(w)).^2);
        inside = r_perp < wire_radius;
        Bx(inside) = NaN;
        By(inside) = NaN;
    end
end
