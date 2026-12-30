function width = zone_width(z_list, rise_list, rise_threshold)
% ZONE_WIDTH  Width of the sensing zone of a ring sensor.
%
%   width = zone_width(z_list, rise_list, rise_threshold)
%
%   The sensing zone is the range of part positions over which the
%   inductance is raised by more than rise_threshold. This function walks
%   outward from the middle of the sweep until the rise drops below the
%   threshold, and uses a straight line between the two neighboring sweep
%   points to estimate exactly where the crossing is.
%
%   Inputs:
%       z_list          - part positions from the sweep (m), symmetric about 0
%       rise_list       - rise in inductance at each position, L - L_empty (H)
%       rise_threshold  - the rise that marks the edge of the zone (H)
%
%   Output:
%       width - full width of the sensing zone (m). NaN if the rise never
%               drops below the threshold inside the sweep (sweep farther).

    width = NaN;
    middle = find(z_list == 0);           % index of the z = 0 point

    for k = middle:length(z_list) - 1
        if rise_list(k) >= rise_threshold && rise_list(k+1) < rise_threshold
            % The edge is between point k and point k+1. Straight-line estimate:
            fraction = (rise_list(k) - rise_threshold) / (rise_list(k) - rise_list(k+1));
            z_edge = z_list(k) + fraction * (z_list(k+1) - z_list(k));
            width = 2 * z_edge;           % the zone is symmetric about z = 0
            return;
        end
    end
end
