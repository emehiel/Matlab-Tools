function [coe, r,v, jd] = planet_elements_and_sv(planet_id, year, month, day, hour, minute, second, varargin)
% ˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜
%
% This function calculates the orbital elements and the state
% vector of a planet from the date (year, month, day)
% and universal time (hour, minute, second).
%
% mu    - gravitational parameter of the sun (kmˆ3/sˆ2)
% deg   - conversion factor between degrees and radians
% pi    - 3.1415926...
%
% coe   - vector of heliocentric orbital elements
%           [h e RA incl w TA a w_hat L M E],
%           where
%           h = angular momentum                            (kmˆ2/s)
%           e = eccentricity                                (none)
%           RA = right ascension                            (deg)
%           incl = inclination                              (deg)
%           w = argument of perihelion                      (deg)
%           TA = true anomaly                               (deg)
%           a = semimajor axis                              (km)
%           w_hat = longitude of perihelion ( = RA + w)     (deg)
%           L = mean longitude ( = w_hat + M)               (deg)
%           M = mean anomaly                                (deg)
%           E = eccentric anomaly                           (deg)
%
% planet_id - planet identifier:
% 1 = Mercury
% 2 = Venus
% 3 = Earth
% 4 = Mars
% 5 = Jupiter
% 6 = Saturn
% 7 = Uranus
% 8 = Neptune
% 9 = Pluto
%
% year - range: 1901 - 2099
% month - range: 1 - 12
% day - range: 1 - 31
% hour - range: 0 - 23
% minute - range: 0 - 60
% second - range: 0 - 60
%
% j0 - Julian day number of the date at 0 hr UT
% ut - universal time in fractions of a day
% jd - julian day number of the date and time
%
% J2000_coe - row vector of J2000 orbital elements from
% Table 8.1
% rates - row vector of Julian centennial rates from
% Table 8.1
% t0 - Julian centuries between J2000 and jd
% elements - orbital elements at jd
%
% r - heliocentric position vector
% v - heliocentric velocity vector
%
% User M-functions required: J0, kepler_E, coe2rv, month_planet_names
% User subfunctions required: planetary_elements
% ------------------------------------------------------------
%
% Algorithm 8.1 from Curtis
% Eric A. Mehiel, Fall 2006
%
% Other usage:
%
%   ...'varbose')
%
%  outputs solution to command window

mu_s = 1.327124e11;
deg = pi/180;

j_0 = J0(year, month, day);
ut = (hour + minute/60 + second/3600)/24;
jd = j_0 + ut;

[J2000_coe, rates] = planetary_elements(planet_id);

t0 = (jd - 2451545)/36525;

elements = J2000_coe + rates*t0;

a = elements(1);
e = elements(2);

h = sqrt(mu_s*a*(1-e^2));

incl = elements(3);
RA = mod(elements(4), 360);
w_hat = mod(elements(5), 360);
L = mod(elements(6), 360);
w = mod(w_hat - RA, 360);
M = mod(L - w_hat, 360);

E = kepler_E(M*deg, e, 1, 1e-6);

TA = mod(2*atan(sqrt((1+e)/(1-e))*tan(E/2))/deg, 360);

coe = [h e RA incl w TA a w_hat L M E/deg];
[r, v] = coe2rv([h e RA*deg incl*deg w*deg TA*deg], mu_s);

if (size(varargin) == 1)
    if (strcmp(varargin{1}, 'verbose'))

        %...Convert the planet_id and month numbers into names for output:
        [month_name, planet_name] = month_planet_names(month, planet_id);
        %...Echo the input data and output the solution to the command window:
        fprintf('---------------------------------------------------')
        fprintf('\n Verbose Output')
        fprintf('\n\n Input data:\n');
        fprintf('\n Planet: %s', planet_name)
        fprintf('\n Year : %g', year)
        fprintf('\n Month : %s', month_name)
        fprintf('\n Day : %g', day)
        fprintf('\n Hour : %g', hour)
        fprintf('\n Minute: %g', minute)
        fprintf('\n Second: %g', second)
        fprintf('\n\n Julian day: %11.3f', jd)
        fprintf('\n\n');
        fprintf(' Orbital elements:')
        fprintf('\n');
        fprintf('\n Angular momentum (kmˆ2/s) = %g', coe(1));
        fprintf('\n Eccentricity = %g', coe(2));
        fprintf('\n Right ascension of the ascending node')
        fprintf(' (deg) = %g', coe(3));
        fprintf('\n Inclination to the ecliptic (deg) = %g', coe(4));
        fprintf('\n Argument of perihelion (deg) = %g', coe(5));
        fprintf('\n True anomaly (deg) = %g', coe(6));
        fprintf('\n Semimajor axis (km) = %g', coe(7));
        fprintf('\n');
        fprintf('\n Longitude of perihelion (deg) = %g', coe(8));
        fprintf('\n Mean longitude (deg) = %g', coe(9));
        fprintf('\n Mean anomaly (deg) = %g', coe(10));
        fprintf('\n Eccentric anomaly (deg) = %g', coe(11));
        fprintf('\n\n');
        fprintf(' State vector:')
        fprintf('\n');
        fprintf('\n Position vector (km) = [%g %g %g]', r(1), r(2), r(3))
        fprintf('\n Magnitude = %g\n', norm(r))
        fprintf('\n Velocity (km/s) = [%g %g %g]', v(1), v(2), v(3))
        fprintf('\n Magnitude = %g', norm(v))
        fprintf('\n-----------------------------------------------\n')
    end
end

% ˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜˜