function h = scale(h, scaleFactor)
% Scales an object by the 3-vector ScaleFactor [x y z]
%
% Eric A. Mehiel
% Cal Poly, SLO
% Aerospace Engineering Department

set(h, 'xdata', get(h, 'xdata')*scaleFactor(1));
set(h, 'ydata', get(h, 'ydata')*scaleFactor(2));
set(h, 'zdata', get(h, 'zdata')*scaleFactor(3));