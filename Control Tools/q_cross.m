function M = q_cross(q)

eta = q(4,1);
epsilon = q(1:3,1);

M = [eta*eye(3) - vect2cross(epsilon) epsilon; -epsilon' eta];