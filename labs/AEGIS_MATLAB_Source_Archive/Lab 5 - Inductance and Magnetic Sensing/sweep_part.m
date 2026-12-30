function [z_list, L_list, L_empty, z_axis, Bz_axis] = sweep_part(coil, part, z_half)
% SWEEP_PART  Inductance of a coil as a part moves through it.
%
%   [z_list, L_list, L_empty, z_axis, Bz_axis] = sweep_part(coil, part, z_half)
%
%   Runs sim_coil.m once for the empty coil, and then once for each part
%   position in z_half. THIS IS SLOW: it runs the simulator
%   length(z_half) + 1 times, so expect it to take a minute or more.
%
%   The coil is symmetric top-to-bottom, so a part at -z gives the same
%   inductance as a part at +z. We only simulate positions from 0 upward
%   and mirror the results, which cuts the run time in half.
%
%   Inputs:
%       coil    - coil struct (N, I, radius, length)
%       part    - part struct (mu_r, radius, length); part.z is set here
%       z_half  - list of part positions to simulate (m), starting at 0
%                 and increasing, for example (0:4:40)*1e-3
%
%   Outputs:
%       z_list   - part positions from -max to +max (m)
%       L_list   - inductance at each position in z_list (H)
%       L_empty  - inductance of the empty coil (H)
%       z_axis   - z positions along the coil's axis (m)
%       Bz_axis  - Bz of the EMPTY coil along its axis (T), for part_model.m

    % ----- Empty coil -----
    fprintf('Sweep: empty coil... ');
    [L_empty, ~, Bz, ~, Z] = sim_coil(coil);
    z_axis  = Z(:, 1);
    Bz_axis = Bz(:, 1);
    fprintf('L = %.3f uH\n', L_empty*1e6);

    % ----- Part at each position from 0 upward -----
    L_half = zeros(size(z_half));
    for k = 1:length(z_half)
        part.z = z_half(k);
        L_half(k) = sim_coil(coil, part);
        fprintf('Sweep: part at z = %5.1f mm (%d of %d): L = %.3f uH\n', ...
                z_half(k)*1e3, k, length(z_half), L_half(k)*1e6);
    end

    % ----- Mirror to negative positions -----
    % fliplr reverses a list. Skip the first entry (z = 0) so it is not repeated.
    z_list = [-fliplr(z_half(2:end)), z_half];
    L_list = [ fliplr(L_half(2:end)), L_half];
end
