function [Bx, By] = my_wire_B(X, Y, x0, y0, I)
% MY_WIRE_B  YOUR formula for the magnetic field of ONE infinitely long wire.
%
%   [Bx, By] = my_wire_B(X, Y, x0, y0, I)
%
%   Inputs:
%       X, Y    - positions (m) where B is computed (single numbers or meshgrid matrices)
%       x0, y0  - position of the wire (m). The wire runs parallel to the z-axis.
%       I       - wire current (A). Positive = +z direction.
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
    %Need Bx and By given I
    %R is the dustance from the wire that is normal
    %interate through each x and y
    % need R x and y Rx and Ry and then find normal
    % find compenents in grid
    
    %-I for right hand rule
    %I = -1 * I;

    Rx = X - x0;
    Ry = Y - y0;

    normalsqured = Rx.^2 + Ry.^2;

    %biot-savart law 
    Bxy = (mu0*I) ./ (2* pi * normalsqured);

    Bx = -Bxy .* Ry;
    By =  Bxy .* Rx;

    Bx(normalsqured == 0) = NaN;
    By(normalsqured == 0) = NaN;

    % ==========================
end
