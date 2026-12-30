function [Bx, Bz] = my_lines_B(X, Z, N, I, width)
% MY_WIRE_B  YOUR formula for the magnetic field of ONE infinitely long wire.
%
%   [Bx, Bz] = my_wire_B1(X, Z, N, I, width)
%
%   Inputs:
%       X, Z - gri points on the xz plane in meters, m
%       N - Number of discrete line currents
%       I - current per wire in amps, A
%       width - width of wire span in meters, m
%
%   Outputs:
%       Bx, By  - x and y components of B (T), same size as X and Y.
%
%   Hints:
%     * Start from the magnitude of B for an infinitely long wire (derive it!).
%     * B points in the phi-hat direction (right-hand rule). Write phi-hat
%       in terms of x-hat and y-hat using the position relative to the wire.
%     * Use element-wise operators (.*  ./  .^) so this works on whole grids.
%     * Decide what to do when a point lands exactly on the wire (r = 0).

    mu0 = 4*pi*1e-7;   % permeability of free space (H/m)

    % ===== YOUR CODE HERE =====
    %biot-savart law 
    %B=(mu0*I)/(2pi*R)
    % The same thing as last code but muiltple wires
    
    Bx = zeros(size(X));
    Bz = zeros(size(X));

    center = -width/2 + ((1:N) - 0.5) * (width/N);

    for k = 1:N
        Rx = X - center(k);
        Rz = Z;
        MagRxy = Rx.^2 + Rz.^2;
        
        Bx = Bx + (mu0 * I / (2*pi)) * (Rz ./ MagRxy);
        Bz = Bz - (mu0 * I / (2*pi)) * (Rx ./ MagRxy);
    end

    wire_radius = 0.5e-3;
    for k = 1:N
        Perpend = sqrt((X - center(k)).^2 + Z.^2);
        Bx(Perpend < wire_radius) = NaN;
        Bz(Perpend < wire_radius) = NaN;
    end

    % ==========================
end
