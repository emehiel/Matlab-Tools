function [r, v] = coe2rv(COE, varargin)
% COE2RV   Solves for the position, r, and velocity, v, of an object in orbit around
% a central body; the two-body problem.
%
% [r v] = coe2rv(COE)
% Assumes the body is in central motion about the earth.  The input, COE,
% or, Classical Orbital Elements, is a COE object or vector with elements
% defined as:
%
%   COE = [h e \Omega i \omega \theta]
%
%   where h     = specific angular velocity, (km^2/s)
%         e     = ecentricity (none)
%         Omega = Right Accension of the Acending Node (radians)
%         i     = inclination (radians)
%         omega = argument of periapse (radians)
%         theta = true anomaly (radians)
%
% [r v] = coe3rv(COE, mu)
% This form of the function allows for different gravitational parameters
% and therefore is useful for finding the orbital elements around other
% gravitational bodies.  The first input is defined as above.
%
% Ref: Curtis
% Author: Eric A. Mehiel
% Date: December 19th, 2006
%

if (size(varargin) == 1)
    mu = varargin{1};
else
    mu = 398601;
end

h = COE(1);          %km^2/s
e = COE(2);         %no units
OMEGA = COE(3);     %rad
i = COE(4);         %rad
omega = COE(5);     %rad
th = COE(6);        %rad

r = h^2/mu/(1 + e*cos(th));

r_pqw = [r*cos(th) r*sin(th) 0]';
v_pqw = mu/h*[-sin(th) (e + cos(th)) 0]';

R = Cz(OMEGA)'*Cx(i)'*Cz(omega)';

r = R*r_pqw;
v = R*v_pqw;