function R = Czd(theta)
% R3d  Find the rotation matrix about the number three axis for a rotation of
% theta degrees
%

theta = theta*pi/180;

R = [cos(theta) sin(theta) 0;
     -sin(theta) cos(theta)  0;
     0          0           1];