function [dL, N_d, chi_eff] = part_model(coil, part, z_axis, Bz_axis)
% PART_MODEL  Approximate change in inductance caused by a steel part.
%
%   [dL, N_d, chi_eff] = part_model(coil, part, z_axis, Bz_axis)
%
%   This is a simple MODEL, not a simulation. It treats the part as a
%   magnetized cylinder sitting in the field of the EMPTY coil:
%
%     1. The empty coil makes a field H0 along its axis (you found this in
%        Module 0: H0 = Bz/mu0 on the axis).
%     2. That field magnetizes the steel. A magnetized object makes its own
%        field that partly cancels H0 inside it (the "demagnetizing" field),
%        so the magnetization is
%               M = chi_eff * H0,     chi_eff = chi / (1 + chi*N_d)
%        where chi = mu_r - 1, and N_d is the demagnetizing factor. N_d
%        depends only on the SHAPE of the part (0 for a very long rod,
%        1/3 for a sphere, close to 1 for a flat disk).
%     3. The magnetized part stores extra energy in the coil's field,
%               dW = (1/2) * mu0 * (sum of M*H0 over the part's volume)
%        and since W = (1/2)*L*I^2, the inductance rises by
%               dL = mu0 * chi_eff * (sum of H0^2 over the volume) / I^2
%
%   What the model leaves out (think about these when you compare it to
%   the simulator):
%     * It uses the field ON THE AXIS for the whole cross-section of the part.
%     * It uses one N_d for the whole part, as if H0 were the same everywhere
%       in the part. N_d here is the value for an ellipsoid with the same
%       length-to-diameter ratio as the cylinder.
%     * It assumes the part does not change the field of the coil.
%
%   Inputs:
%       coil     - coil struct (uses coil.I)
%       part     - part struct (mu_r, radius, length, z)
%       z_axis   - z positions along the axis (m), from sim_coil: Z(:, 1)
%       Bz_axis  - Bz of the EMPTY coil along the axis (T): Bz(:, 1)
%
%   Outputs:
%       dL       - estimated rise in inductance caused by the part (H)
%       N_d      - demagnetizing factor used (no units)
%       chi_eff  - effective susceptibility chi/(1 + chi*N_d) (no units)

    mu0 = 4*pi*1e-7;    % permeability of free space (H/m)

    % ----- 1. Demagnetizing factor from the part's shape -----
    m = part.length / (2*part.radius);      % length-to-diameter ratio
    if m > 1            % longer than it is wide (a rod)
        N_d = ( m/sqrt(m^2 - 1) * log(m + sqrt(m^2 - 1)) - 1 ) / (m^2 - 1);
    elseif m < 1        % wider than it is long (a disk)
        N_d = ( 1 - m/sqrt(1 - m^2) * acos(m) ) / (1 - m^2);
    else                % same length and width
        N_d = 1/3;
    end

    % ----- 2. Effective susceptibility -----
    chi     = part.mu_r - 1;
    chi_eff = chi / (1 + chi*N_d);

    % ----- 3. Add up H0^2 along the length of the part -----
    % Each axis point stands for a slice of the axis from z - dz/2 to z + dz/2.
    dz = z_axis(2) - z_axis(1);
    part_bottom = part.z - part.length/2;
    part_top    = part.z + part.length/2;

    H0_squared_sum = 0;
    for j = 1:length(z_axis)
        slice_lo = max(z_axis(j) - dz/2, part_bottom);
        slice_hi = min(z_axis(j) + dz/2, part_top);
        if slice_hi > slice_lo                     % this slice is inside the part
            H0 = Bz_axis(j) / mu0;                 % field of the empty coil here (A/m)
            H0_squared_sum = H0_squared_sum + H0^2 * (slice_hi - slice_lo);
        end
    end

    % ----- 4. Rise in inductance -----
    part_area = pi * part.radius^2;                % cross-section of the part (m^2)
    dL = mu0 * chi_eff * part_area * H0_squared_sum / coil.I^2;
end
