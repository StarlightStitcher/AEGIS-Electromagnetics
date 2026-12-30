function [Bx, Bz] = my_sheet_B(X, Z, width, K)
% This is for the sheet 
%[Bx, Bz] = my_sheet_B(X, Z, width, K)
% X, Z - loaction of the sheet, m
% width - how wide it is in meters, m
% K - surface current density, A/m

    mu0 = 4*pi*1e-7;

    x1 = X + width/2;
    x2 = X - width/2;

    Bx = (mu0 * K / (2*pi)) * (atan2(x1, Z) - atan2(x2, Z));
    
    % this is the ingerral and the num is the numerrator of the faction
    % den is denomnator of the fraction
    num_sq = x1.^2 + Z.^2;
    den_sq = x2.^2 + Z.^2;
    Bz = -(mu0 * K / (4*pi)) * log(num_sq ./ den_sq);

    thickness = 0.1e-3;
    inside = (abs(Z) < thickness/2) & (abs(X) <= width/2);
    Bx(inside) = NaN;
    Bz(inside) = NaN;

end