function [ C ] = quat2C( q )

if size(q,2) == 4
    q = q';
end

eta = q(4,1);
epsilon = q(1:3,1);

epsilonCross = vect2cross(epsilon);

C = (2*eta^2-1)*eye(3) + 2*(epsilon)*epsilon' - 2*eta*epsilonCross;