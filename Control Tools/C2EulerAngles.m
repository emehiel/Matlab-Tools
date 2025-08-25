function E = C2EulerAngles(C)
% Return the roll-pitch-yaw angles (in radians) associated with the
% rotation matrix C
E = [0;0;0];

E(1,1) = atan2(C(2,3), C(3,3));
E(2,1) = -asin(C(1,3));
E(3,1) = atan2(C(1,2), C(1,1));