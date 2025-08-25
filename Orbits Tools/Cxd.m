function R = Cxd(theta)
% R1d  Find the rotation matrix about the number one axis for a rotation of
% theta degrees
%

theta = theta*pi/180;

R = [1 0          0;
     0 cos(theta) sin(theta);
     0 -sin(theta) cos(theta)];