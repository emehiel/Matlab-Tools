function [H, Hi, w, wi, b3, b3i, E, E_dot, q, t, E_0, E_dot_0] = calc_dynamics(J, M_0, w_0, tspan)

H_0 = J*w_0; %initial angular momentum in body frame

% Initial PRECESSION angle
psi_0 = atan2(w_0(2), w_0(1));

% Initial NUTATION angle
theta_0 = acos( H_0(3,1)/norm(H_0) );

% Initial SPIN angle
phi_0 = 0;

E_0 = [phi_0; theta_0; psi_0];

E_dot_0 = LBI(phi_0, theta_0, psi_0, 313)*w_0;

Q0 = R3(psi_0)*R1(theta_0)*R3(phi_0);
q_0(4,1) = sqrt(1+trace(Q0))/2;
q_0(1,1) = (Q0(3,2)-Q0(2,3))/4/q_0(4,1);
q_0(2,1) = (Q0(1,3)-Q0(3,1))/4/q_0(4,1);
q_0(3,1) = (Q0(2,1)-Q0(1,2))/4/q_0(4,1);


init_cond = [w_0; E_0; q_0];

opt = odeset('relTol', 1e-8, 'abstol', 1e-8);

[t, y] = ode45(@euler_fun, tspan, init_cond, opt, J, M_0);

w = y(:,1:3);
phi = y(:,4);
theta = y(:,5);
psi = y(:,6);

E = [phi, theta, psi];

q = y(:,7:10);

b1 = [1; 0; 0];
b2 = [0; 1; 0];
b3 = [0; 0; 1];

wi = zeros(3, length(y));
H = zeros(3, length(y));
Hi = zeros(3, length(y));
b1i = zeros(3, length(y));
b2i = zeros(3, length(y));
b3i = zeros(3, length(y));
E_dot = zeros(3, length(y));

for i = 1:size(t,1)
    CIB = (R3(psi(i))*R1(theta(i))*R3(phi(i)))';
    wi(:,i) = CIB*w(i,:)';
    H(:,i) = J*w(i,:)';
    Hi(:,i) = CIB*H(:,i);
    b1i(:,i) = CIB*b1;
    b2i(:,i) = CIB*b2;
    b3i(:,i) = CIB*b3;
    E_dot(:,i) = LBI(phi(i), theta(i), psi(i))*w(i,:)';
end