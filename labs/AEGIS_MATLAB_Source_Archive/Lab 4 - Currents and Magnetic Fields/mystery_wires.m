function [Bx, By, wire_x, wire_y] = mystery_wires(X, Y, seed)
% MYSTERY_WIRES  Four wires with HIDDEN currents. Find the currents!
%
%   [Bx, By, wire_x, wire_y] = mystery_wires(X, Y, seed)
%
%   Places four straight wires parallel to the z-axis and gives each one a
%   hidden current between -5 A and +5 A (negative = -z direction).
%   You get to see WHERE the wires are, but not their currents. The only
%   thing you can measure is the magnetic field at points you choose.
%
%   The field is computed by sim_wires.m from Module 0, so sim_wires.m
%   must be in the same folder as this file.
%
%   Wire numbering (one wire in each quadrant, counter-clockwise):
%       Wire 1 = top left      Wire 4 = top right
%       Wire 2 = bottom left   Wire 3 = bottom right
%
%   Inputs:
%       X, Y   - x and y positions (m) where B is measured. These can be
%                single numbers (a probe point) or matrices from meshgrid.
%       seed   - any whole number. The same seed always gives the same
%                wires and currents. A different seed gives a new puzzle.
%                At sign-off, your TA will give you a seed to solve live.
%                The seed will be 237, but make sure you can edit it.
%
%   Outputs:
%       Bx, By          - x and y components of B (T) at the points you asked for
%       wire_x, wire_y  - positions of the four wires (m)
%
%   MATLAB lets you see EVERYTHING, so you CAN read the currents
%   below. Use it to check your work, but your procedure has to work
%   on a seed you have never seen, using only field measurements, in front of your TA.

    % ----- Pick the wires using the seed -----
    rng(seed);   % start MATLAB's random number generator at this seed

    % Each wire sits 5 mm to 25 mm from each axis, inside its own quadrant.
    % The signs put wire 1 top left, wire 2 bottom left, wire 3 bottom
    % right, and wire 4 top right.
    x_sign = [-1, -1,  1,  1];
    y_sign = [ 1, -1, -1,  1];

    wire_x = zeros(1, 4);
    wire_y = zeros(1, 4);
    wire_I = zeros(1, 4);
    for w = 1:4
        wire_x(w) = x_sign(w) * (0.005 + 0.020*rand());   % (m)
        wire_y(w) = y_sign(w) * (0.005 + 0.020*rand());   % (m)
        wire_I(w) = round(100*(-5 + 10*rand()))/100;       % (A), to 0.01 A
    end

    % Round positions to 0.1 mm so they are easy to read and type
    wire_x = round(wire_x*1e4)/1e4;
    wire_y = round(wire_y*1e4)/1e4;

    % ----- Measure the field -----
    [Bx, By] = sim_wires(X, Y, wire_x, wire_y, wire_I);
end
