function dy = euler_fun(t, y)%, J, T_c)

J = diag([20, 10, 15]);
T_c = [0;0;0];
dy = zeros(10,1);

w = y(1:3);
E = y(4:6);
phi = E(1);
theta = E(2);
psi = E(3);

q_vec = y(7:9);
q4 = y(10);

dy(1:3,1) = J\(T_c - cross(w, J*w));

L_B_I = 1/cos(theta)*[cos(theta) sin(phi)*sin(theta) cos(phi)*sin(theta);
        0 cos(phi)*cos(theta) -sin(phi)*cos(theta);
        0 sin(phi) cos(phi)];

dy(4:6,1) = L_B_I*w;

dy(7:9) = 1/2*(q4*w - cross(w, q_vec));
dy(10) = -1/2*(w'*q_vec);